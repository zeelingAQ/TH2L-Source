#!/bin/bash
# 在 VideoLAN 的 win64 构建镜像里，用 VLC 3.0.21 官方源码自行编译 win64 版 VLC（含全部插件）。
# 产物：/out/dist/{plugins/,libvlc.dll,libvlccore.dll,vlc-cache-gen.exe}
# 不使用任何官方已编译二进制；插件全部由本脚本从源码编出。
set -uo pipefail

mkdir -p /out
cd /tmp || exit 1
rm -rf vlcbuild && mkdir vlcbuild && cd vlcbuild || exit 1

echo "=== 0) 工具链"
x86_64-w64-mingw32-gcc --version | head -1
echo "PATH=$PATH"

echo "=== 1) 取 VLC 3.0.21 源码（官方发布 tarball，含 configure）"
ok=0
for u in \
  https://free.nchc.org.tw/vlc/vlc/3.0.21/vlc-3.0.21.tar.xz \
  https://mirror.kku.ac.th/vlc/vlc/3.0.21/vlc-3.0.21.tar.xz \
  https://github.com/videolan/vlc/archive/refs/tags/3.0.21.tar.gz ; do
  echo "download: $u"
  if curl -fL --retry 4 --retry-delay 3 -o vlc.src "$u"; then ok=1; break; fi
done
if [ "$ok" != 1 ]; then echo "源码下载全败"; exit 1; fi
if file vlc.src | grep -qi xz; then tar xf vlc.src; else tar xzf vlc.src; fi
SRC=$(find . -maxdepth 1 -type d -name 'vlc-*' | head -1)
echo "SRC=$SRC"
cd "$SRC" || exit 1
if [ ! -x ./configure ]; then echo "tarball 无 configure，执行 bootstrap"; ./bootstrap; fi

echo "=== 2) 交叉编译 contrib（win64）"
mkdir -p contrib/win64 && cd contrib/win64 || exit 1
../bootstrap --host=x86_64-w64-mingw32 --build=x86_64-pc-linux-gnu 2>&1 | tail -5
make fetch -j4 2>&1 | tail -20
make -j"$(nproc)" 2>&1 | tee /out/contrib.log | tail -30

echo "=== 3) configure VLC"
cd "$SRC" || exit 1
C="$SRC/contrib/x86_64-w64-mingw32"
export PKG_CONFIG_LIBDIR="$C/lib/pkgconfig"
export PKG_CONFIG_PATH="$C/lib/pkgconfig"
export CPPFLAGS="-I$C/include"
export LDFLAGS="-L$C/lib"
./configure --host=x86_64-w64-mingw32 --build=x86_64-pc-linux-gnu \
  --with-contrib="$C" --disable-nls --disable-doc 2>&1 | tee /out/configure.log | tail -40

echo "=== 4) 编译 VLC"
make -j"$(nproc)" 2>&1 | tee /out/make.log | tail -40

echo "=== 5) 安装到 /out/root"
make install DESTDIR=/out/root 2>&1 | tee /out/install.log | tail -20

echo "=== 6) 收集产物"
mkdir -p /out/dist
find /out/root -type d -name plugins | head -20
P=$(find /out/root -type d -name plugins | head -1)
echo "plugins=$P"
[ -n "$P" ] || { echo "没找到 plugins 目录"; exit 1; }
cp -r "$P" /out/dist/plugins
for f in libvlc.dll libvlccore.dll; do
  s=$(find /out/root -name "$f" | head -1)
  echo "$f -> $s"; [ -n "$s" ] && cp -f "$s" /out/dist/
done
s=$(find /out/root -name 'vlc-cache-gen*' | head -1); echo "cache-gen -> $s"; [ -n "$s" ] && cp -f "$s" /out/dist/
ls /out/dist
echo "dll 总数: $(find /out/dist/plugins -name '*.dll' | wc -l)"
