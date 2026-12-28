#!/bin/bash
# 在 VideoLAN 的 win64 构建镜像（mingw GCC 6.4.0 / binutils 2.27，与官方 0.5 插件 .comment 一致）里，
# 用 VLC 3.0.21 官方源码自行编译 win64 版 VLC 及全部插件。
# 产物：/out/dist/{plugins/,libvlc.dll,libvlccore.dll,vlc-cache-gen.exe}
# 不下载、不使用任何官方已编译二进制；插件全部由本脚本从源码编出。
# 工作目录放在 /out/work 以便 actions/cache 复用。
set -uo pipefail

OUT=/out
WORK=$OUT/work
DIST=$OUT/dist
mkdir -p "$WORK" "$DIST"
cd "$WORK" || exit 1

echo "=== 0) 工具链自检"
x86_64-w64-mingw32-gcc --version | head -1
x86_64-w64-mingw32-ld --version | head -1
for t in make curl tar patch autoconf automake libtool pkg-config nasm yasm cmake meson ninja git bison flex gettext python3; do
  printf '%s: %s\n' "$t" "$(command -v $t || echo MISSING)"
done

echo "=== 1) 取 VLC 3.0.21 源码（官方发布 tarball，含 configure）"
if [ -d vlc-3.0.21 ]; then
  echo "已有解包源码，复用"
else
  ok=0
  for u in \
    https://free.nchc.org.tw/vlc/vlc/3.0.21/vlc-3.0.21.tar.xz \
    https://mirror.kku.ac.th/vlc/vlc/3.0.21/vlc-3.0.21.tar.xz \
    https://downloads.videolan.org/vlc/3.0.21/vlc-3.0.21.tar.xz ; do
    echo "download: $u"
    if curl -fL --retry 4 --retry-delay 3 -o vlc.tar.xz "$u"; then ok=1; break; fi
  done
  [ "$ok" = 1 ] || { echo "源码下载全败"; exit 1; }
  tar xf vlc.tar.xz || exit 1
fi
SRC=$WORK/vlc-3.0.21
cd "$SRC" || exit 1

echo "=== 1b) 源站替换（旧源站已 404）"
sed -i 's#^SF := https://netcologne.dl.sourceforge.net/#SF := https://master.dl.sourceforge.net/project/#' contrib/src/main.mak
sed -i 's#^GNU ?= http://ftp.gnu.org/gnu#GNU ?= https://ftp.gnu.org/gnu#' contrib/src/main.mak
sed -i 's#^VIDEOLAN := http://downloads.videolan.org/pub/videolan#VIDEOLAN := https://downloads.videolan.org/pub/videolan#' contrib/src/main.mak
sed -i 's#^CONTRIB_VIDEOLAN := http://downloads.videolan.org/pub/contrib#CONTRIB_VIDEOLAN := https://downloads.videolan.org/pub/contrib#' contrib/src/main.mak
grep -E '^(SF|GNU|VIDEOLAN|CONTRIB_VIDEOLAN)' contrib/src/main.mak

echo "=== 2) 交叉编译 contrib（win64）"
mkdir -p contrib/win64 && cd contrib/win64 || exit 1
if [ ! -f config.mak ]; then
  ../bootstrap --host=x86_64-w64-mingw32 --build=x86_64-pc-linux-gnu 2>&1 | tail -8
fi
echo "--- contrib 目录已有二进制:"
ls "$SRC/contrib/x86_64-w64-mingw32/lib" 2>/dev/null | wc -l
make fetch -j4 2>&1 | tee "$OUT/fetch.log" | tail -15
if ! make -j"$(nproc)" 2>&1 | tee "$OUT/contrib.log" | tail -40; then
  echo "!!! contrib 并发构建失败，改单线程续编"
  make -j1 2>&1 | tee -a "$OUT/contrib.log" | tail -40
fi
echo "--- contrib 完成情况:"
ls "$SRC/contrib/x86_64-w64-mingw32/lib" 2>/dev/null | wc -l

echo "=== 3) configure VLC"
cd "$SRC" || exit 1
C="$SRC/contrib/x86_64-w64-mingw32"
export PKG_CONFIG_LIBDIR="$C/lib/pkgconfig"
export PKG_CONFIG_PATH="$C/lib/pkgconfig"
export CPPFLAGS="-I$C/include"
export LDFLAGS="-L$C/lib"
./configure --host=x86_64-w64-mingw32 --build=x86_64-pc-linux-gnu \
  --with-contrib="$C" --disable-nls --disable-doc 2>&1 | tee "$OUT/configure.log" | tail -40

echo "=== 4) 编译 VLC"
make -j"$(nproc)" 2>&1 | tee "$OUT/make.log" | tail -40

echo "=== 5) 安装"
if [ -f Makefile ]; then make install DESTDIR=$OUT/root 2>&1 | tee "$OUT/install.log" | tail -15; fi

echo "=== 6) 收集产物"
P=$(find "$OUT/root" -type d -name plugins 2>/dev/null | head -1)
echo "plugins=$P"
[ -n "$P" ] || { echo "没找到 plugins 目录"; exit 1; }
rm -rf "$DIST/plugins"; cp -r "$P" "$DIST/plugins"
for f in libvlc.dll libvlccore.dll; do
  s=$(find "$OUT/root" -name "$f" | head -1); echo "$f -> $s"; [ -n "$s" ] && cp -f "$s" "$DIST/"
done
s=$(find "$OUT/root" -name 'vlc-cache-gen*' | head -1); echo "cache-gen -> $s"; [ -n "$s" ] && cp -f "$s" "$DIST/"
echo "dll 总数: $(find "$DIST/plugins" -name '*.dll' | wc -l)"
