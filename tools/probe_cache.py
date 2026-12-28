"""用我们自编的 libvlc.dll 在 Windows 产物目录里重建插件缓存，并把 VLC 自己的
verbose 日志打出来，看清到底扫到了/加载失败了哪些插件。

用法（在含 libvlc.dll 的产物目录里跑）：
    python tools/probe_cache.py
不依赖任何官方已编译文件。
"""
import ctypes
import os
import sys

here = os.path.abspath(os.getcwd())
plugins = os.path.join(here, "plugins")
os.environ["VLC_PLUGIN_PATH"] = plugins
os.environ["VLC_VERBOSE"] = "2"
os.add_dll_directory(here)

n_dll = 0
for root, _dirs, files in os.walk(plugins):
    n_dll += sum(1 for f in files if f.lower().endswith(".dll"))
print("dll in plugins tree:", n_dll, flush=True)

lib = ctypes.WinDLL(os.path.join(here, "libvlc.dll"))
lib.libvlc_new.restype = ctypes.c_void_p
lib.libvlc_new.argtypes = [ctypes.c_int, ctypes.POINTER(ctypes.c_char_p)]
lib.libvlc_release.argtypes = [ctypes.c_void_p]

args = [b"--reset-plugins-cache", b"--verbose=2", b"--logfile=vlc-probe.log", b"--"]
argv = (ctypes.c_char_p * len(args))(*args)
inst = lib.libvlc_new(len(args) - 1, argv)
print("libvlc_new ->", inst, flush=True)
if inst:
    lib.libvlc_release(ctypes.c_void_p(inst))

log = os.path.join(here, "vlc-probe.log")
if os.path.exists(log):
    data = open(log, "rb").read().decode("utf-8", "replace")
    lines = [l for l in data.splitlines() if l.strip()]
    print("---- vlc log tail ----", flush=True)
    for l in lines[:40]:
        print(l, flush=True)
    print("...", flush=True)
    for l in lines[-25:]:
        print(l, flush=True)

p = os.path.join(plugins, "plugins.dat")
print("plugins.dat size:", os.path.getsize(p) if os.path.exists(p) else "MISSING", flush=True)
sys.exit(0 if inst else 1)
