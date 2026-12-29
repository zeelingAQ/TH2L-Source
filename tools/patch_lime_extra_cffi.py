#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""给 lime 8.1.2 的 native 层补三个 CFFI 入口，让 ndll 的导出表和官方一致。

背景（有据可查）：
  官方 lime.ndll 导出 4651 个，我们 8.1.2 只有 4639 个，缺的 12 个正好是三个函数
  在 cpp/hl 两条链上的四种符号形态（lime_x__N / lime_x__prime / lime_hl_x / hlp_hl_x）：
    lime_gamepad_rumble(id, low, high, duration)
    lime_orientation_event_manager_register(callback, eventObject)
    lime_system_get_device_orientation()
  但官方同时保留了 8.1.2 的 trackballs、又没有 8.3.0 才有的 strikethrough/hxstring，
  说明官方就是 8.1.2 + 这三个补丁，不是任何官方 tag（trackballs 2023-05 删除、
  rumble 2025-09 才加入，原版历史里这个组合不存在）。

这里只动 C++ 侧：hxcpp 的 DEFINE_PRIME4v/DEFINE_PRIME0/DEFINE_PRIME2v 会生成
lime_x__N 与 lime_x__prime，DEFINE_HL_PRIM 生成 lime_hl_x / hlp_hl_x，
Haxe 侧不需要任何改动（不影响 DCE，也不改 NativeCFFI.hx）。

用法: python3 tools/patch_lime_extra_cffi.py <lime_src 目录>
"""
import io
import os
import sys

GAMEPAD_H = "project/include/ui/Gamepad.h"
SDL_GAMEPAD_CPP = "project/src/backend/sdl/SDLGamepad.cpp"
SYSTEM_H = "project/include/system/System.h"
SDL_SYSTEM_CPP = "project/src/backend/sdl/SDLSystem.cpp"
EXT = "project/src/ExternalInterface.cpp"

GAMEPAD_H_ANCHOR = "\t\t\tstatic const char* GetDeviceName (int id);"
GAMEPAD_H_ADD = "\n\t\t\tstatic void Rumble (int id, double lowFrequencyRumble, double highFrequencyRumble, int duration);"

SDL_GAMEPAD_ANCHOR = "\tstd::map<int, int> gameControllerIDs = std::map<int, int> ();"
SDL_GAMEPAD_ADD = """

	void Gamepad::Rumble (int id, double lowFrequencyRumble, double highFrequencyRumble, int duration) {

		std::map<int, SDL_GameController*>::iterator it = gameControllers.find (id);
		if (it == gameControllers.end ()) return;

		if (lowFrequencyRumble < 0.0) lowFrequencyRumble = 0.0;
		else if (lowFrequencyRumble > 1.0) lowFrequencyRumble = 1.0;

		if (highFrequencyRumble < 0.0) highFrequencyRumble = 0.0;
		else if (highFrequencyRumble > 1.0) highFrequencyRumble = 1.0;

		#if SDL_VERSION_ATLEAST(2, 0, 9)
		SDL_GameControllerRumble (it->second, (Uint16)(lowFrequencyRumble * 0xFFFF), (Uint16)(highFrequencyRumble * 0xFFFF), (Uint32)duration);
		#endif

	}"""

SYSTEM_H_ANCHOR = "\t\t\tstatic bool GetAllowScreenTimeout ();"
SYSTEM_H_ADD = "\n\t\t\tstatic int GetDeviceOrientation ();"

SDL_SYSTEM_CPP_ANCHOR = "namespace lime {"
SDL_SYSTEM_CPP_ADD = """

	int System::GetDeviceOrientation () {

		// Windows 桌面没有设备方向传感器，与官方 Windows 构建一致返回 0（UNKNOWN）
		return 0;

	}"""

EXT_ANCHOR = "\tvalue lime_gamepad_get_device_name (int id) {"
EXT_ADD = """	void lime_gamepad_rumble (int id, double lowFrequencyRumble, double highFrequencyRumble, int duration) {

		Gamepad::Rumble (id, lowFrequencyRumble, highFrequencyRumble, duration);

	}


	HL_PRIM void HL_NAME(hl_gamepad_rumble) (int id, double lowFrequencyRumble, double highFrequencyRumble, int duration) {

		Gamepad::Rumble (id, lowFrequencyRumble, highFrequencyRumble, duration);

	}


	int lime_system_get_device_orientation () {

		return System::GetDeviceOrientation ();

	}


	HL_PRIM int HL_NAME(hl_system_get_device_orientation) () {

		return System::GetDeviceOrientation ();

	}


	void lime_orientation_event_manager_register (value callback, value eventObject) {

		// 桌面 Windows 不派发设备方向事件，保留注册入口只为与官方导出表一致
		(void)callback;
		(void)eventObject;

	}


	HL_PRIM void HL_NAME(hl_orientation_event_manager_register) (void* callback, void* eventObject) {

		(void)callback;
		(void)eventObject;

	}


"""

EXT_PRIM_ANCHOR = "\tDEFINE_PRIME1 (lime_gamepad_get_device_name);"
EXT_PRIM_ADD = """
	DEFINE_PRIME4v (lime_gamepad_rumble);
	DEFINE_PRIME0 (lime_system_get_device_orientation);
	DEFINE_PRIME2v (lime_orientation_event_manager_register);"""

EXT_HL_ANCHOR = "\tDEFINE_HL_PRIM (_TBYTES, hl_zlib_decompress, _TBYTES _TBYTES);"
EXT_HL_ADD = """
	DEFINE_HL_PRIM (_VOID, hl_gamepad_rumble, _I32 _F64 _F64 _I32);
	DEFINE_HL_PRIM (_I32, hl_system_get_device_orientation, _NO_ARG);
	DEFINE_HL_PRIM (_VOID, hl_orientation_event_manager_register, _TBYTES _TBYTES);"""


def patch(root, rel, anchor, add, before=True, once=True, tag=""):
    path = os.path.join(root, rel)
    if not os.path.exists(path):
        print("MISS %s" % rel)
        return False
    raw = io.open(path, "rb").read()
    had_bom = raw.startswith(b"\xef\xbb\xbf")
    s = raw.decode("utf-8-sig", "surrogateescape")
    marker = add.strip().split("\n")[0]
    if marker and marker in s:
        print("SKIP %s (already)" % rel)
        return True
    if anchor not in s:
        print("MISS %s anchor" % rel)
        return False
    if before:
        s = s.replace(anchor, add + anchor, 1)
    else:
        s = s.replace(anchor, anchor + add, 1)
    if had_bom:
        s = "\ufeff" + s
    io.open(path, "wb").write(s.encode("utf-8", "surrogateescape"))
    print("PATCH %s" % rel)
    return True


def main():
    if len(sys.argv) < 2:
        print("usage: patch_lime_extra_cffi.py <lime_src>")
        return 1
    root = sys.argv[1]
    results = [
        patch(root, GAMEPAD_H, GAMEPAD_H_ANCHOR, GAMEPAD_H_ADD, before=False),
        patch(root, SDL_GAMEPAD_CPP, SDL_GAMEPAD_ANCHOR, SDL_GAMEPAD_ADD, before=False),
        patch(root, SYSTEM_H, SYSTEM_H_ANCHOR, SYSTEM_H_ADD, before=False),
        patch(root, SDL_SYSTEM_CPP, SDL_SYSTEM_CPP_ANCHOR, SDL_SYSTEM_CPP_ADD, before=False),
        patch(root, EXT, EXT_ANCHOR, EXT_ADD, before=True),
        patch(root, EXT, EXT_PRIM_ANCHOR, EXT_PRIM_ADD, before=False),
        patch(root, EXT, EXT_HL_ANCHOR, EXT_HL_ADD, before=False),
    ]
    print("done: %d/%d ok" % (sum(1 for r in results if r), len(results)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
