"""在 Windows 产物目录里试着加载我们自编的 VLC 插件 dll，打印真实加载错误。
不依赖任何官方文件：只加载我们自己从源码编出来的 dll。
"""
import ctypes
import os

os.add_dll_directory(os.getcwd())
tests = [
    "plugins/access/libfilesystem_plugin.dll",
    "plugins/codec/libavcodec_plugin.dll",
    "plugins/audio_output/libdirectsound_plugin.dll",
    "plugins/video_output/libdirect3d11_plugin.dll",
]
for p in tests:
    if not os.path.exists(p):
        print("MISS", p)
        continue
    try:
        ctypes.WinDLL(p)
        print("LOAD-OK", p)
    except OSError as e:
        print("LOAD-FAIL", p, "|", e)
