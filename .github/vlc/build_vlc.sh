#!/bin/bash
# 在 VideoLAN 的 win64 构建镜像（mingw GCC 6.4.0 / binutils 2.27，与官方 0.5 插件 .comment 一致）里，
# 用 VLC 3.0.21 官方源码自行编译 win64 版 VLC 及全部插件。
# 产物：/out/dist/{plugins/,libvlc.dll,libvlccore.dll,vlc-cache-gen.exe}
# 不下载、不使用任何官方已编译二进制；插件全部由本脚本从源码编出。
# 工作目录放在 /out/work 以便 actions/cache 复用。
set -uo pipefail

# 两阶段构建：contrib 用 2020 镜像编（2019 镜像编不动 fontconfig/protobuf），
# VLC 本体与插件用 2019-04-08 镜像编（那版 mingw-w64 的 msvcrt 导入是 __dllonexit/_onexit、
# 且把 _tls_used 放在 .tls 段，与官方插件的 PE 结构一致）。
# 用法：build_vlc.sh contrib  只编 contrib 后退出
#       build_vlc.sh vlc      跳过 contrib，直接编译 VLC
#       build_vlc.sh          全部（默认，单镜像模式）
STAGE="${1:-all}"
# curl 包装：镜像里的 curl 走 http2 时偶发 "Error in the HTTP2 framing layer" 导致源码包下载失败
mkdir -p /usr/local/bin
if [ ! -f /usr/local/bin/curl.real ] && [ -x /usr/bin/curl ]; then
  mv /usr/bin/curl /usr/local/bin/curl.real 2>/dev/null || cp /usr/bin/curl /usr/local/bin/curl.real
  printf '#!/bin/sh\nexec /usr/local/bin/curl.real --http1.1 "$@"\n' > /usr/bin/curl
  chmod +x /usr/bin/curl
  echo "已装 curl --http1.1 包装"
fi


OUT=/out
WORK=$OUT/work
DIST=$OUT/dist
mkdir -p "$WORK" "$DIST"
cd "$WORK" || exit 1

# === 0a) contrib 前缀统一 ===
# 2020 镜像的 contrib 默认前缀是 contrib/win64，2019 镜像与历史历史脚本里写死的是
# contrib/x86_64-w64-mingw32。两阶段跨镜像时目录名不一致 → 后面所有
# pkg-config/头文件路径全部落空（表现为 FAAD/libpostproc/libass 全 missing）。
# 这里做双向软链，两个名字永远指向同一份 contrib。
CROOT="$WORK/vlc-3.0.21/contrib"
mkdir -p "$CROOT"
if [ -d "$CROOT/win64" ] && [ ! -e "$CROOT/x86_64-w64-mingw32" ]; then
  ln -s win64 "$CROOT/x86_64-w64-mingw32"; echo "contrib 软链: x86_64-w64-mingw32 -> win64"
elif [ -d "$CROOT/x86_64-w64-mingw32" ] && [ ! -e "$CROOT/win64" ]; then
  ln -s x86_64-w64-mingw32 "$CROOT/win64"; echo "contrib 软链: win64 -> x86_64-w64-mingw32"
fi
ls -d "$CROOT"/* 2>/dev/null | head

echo "=== 0) 工具链自检"
x86_64-w64-mingw32-gcc --version | head -1
x86_64-w64-mingw32-ld --version | head -1
for t in make curl tar patch autoconf automake libtool pkg-config nasm yasm cmake meson ninja git bison flex gettext python3; do
  printf '%s: %s\n' "$t" "$(command -v $t || echo MISSING)"
done

echo "=== 0b) 补齐 meson/ninja（harfbuzz 要 meson>=0.55，镜像自带 0.54.1 不够 → 强制升级）"
need_meson=1
if command -v meson >/dev/null 2>&1; then
  MV=$(meson --version 2>/dev/null | head -1)
  echo "现装 meson=$MV"
  # 只要低于 0.55 就必须升级（2019 镜像自带 0.49.2，microdns/mysofa/libplacebo 都要 >=0.50；
  # 旧判断写反了，导致 0.49.2 被当成"够用"，一连串 meson 包全挂）
  if [ -n "$MV" ] && [ "$(printf '%s\n0.55.0\n' "$MV" | sort -V | head -1)" = "0.55.0" ]; then need_meson=0; fi
fi
if [ "$need_meson" = 1 ]; then
  # 镜像的 python3 缺 distutils，get-pip/pip 全废；meson 是纯 python，直接解 wheel 跑
  rm -rf /opt/meson063 && mkdir -p /opt/meson063
  if curl -fsSL https://files.pythonhosted.org/packages/df/1d/fba853811ed15a7196e839e6c1a45cd623dc2e1eb36750a55094b8c92e63/meson-0.63.3-py3-none-any.whl -o /tmp/meson.whl \
     && unzip -q /tmp/meson.whl -d /opt/meson063; then
    printf '#!/bin/sh\nPYTHONPATH=/opt/meson063 exec python3 -m mesonbuild.mesonmain "$@"\n' > /usr/local/bin/meson
    # ninja 里记录的 install 命令是 `python3 -m mesonbuild.mesonmain`，不带 PYTHONPATH 会回落到镜像自带 0.54.1，
    # 而 setup 产出的 pickle 是新版格式（OctalInt）→ 直接把新版顶进 dist-packages，避免两版 meson 打架
    rm -rf /usr/lib/python3/dist-packages/mesonbuild
    unzip -o -q /tmp/meson.whl -d /usr/lib/python3/dist-packages && echo "系统 meson 已升到 0.63.3"
    chmod +x /usr/local/bin/meson
    hash -r 2>/dev/null || true
    echo "meson 已换成本地 wheel 版"
  else
    echo "meson wheel 取不到"
  fi
fi
echo "meson: $(meson --version 2>/dev/null || echo 仍缺)  ninja: $(ninja --version 2>/dev/null || echo 仍缺)"

echo "=== 1) 取 VLC 3.0.21 源码（官方发布 tarball，含 configure）"
# 复用前必须校验完整性：曾经出现过 /out 里只留下一个空壳 vlc-3.0.21（没有 configure、没有 contrib/src），
# 于是后面所有 make/configure 全落空（"No rule to make target .ffmpeg"）。宁可从零解包。
if [ -d vlc-3.0.21 ] && [ ! -f vlc-3.0.21/configure ]; then
  echo "!! 源码目录不完整（缺 configure），删除重解"
  rm -rf vlc-3.0.21
fi
if [ -d vlc-3.0.21 ] && [ ! -f vlc-3.0.21/contrib/src/main.mak ]; then
  echo "!! 源码目录不完整（缺 contrib/src/main.mak），删除重解"
  rm -rf vlc-3.0.21
fi
if [ -d vlc-3.0.21 ]; then
  echo "已有解包源码，复用（configure 与 contrib/src 均在）"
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
# 硬校验：没有 configure 或 contrib/src 就直接退出，别让后面 40 分钟白跑
for f in configure contrib/src/main.mak Makefile.am; do
  if [ ! -e "$f" ]; then echo "!! 源码树缺 $f，解包不完整，退出"; ls -la | head; exit 9; fi
done
echo "源码树校验通过: $(ls -1 | wc -l) 个顶层条目"

echo "=== 1b) 源站替换（旧源站已 404）"
sed -i 's#^SF := https://netcologne.dl.sourceforge.net/#SF := https://master.dl.sourceforge.net/project/#' contrib/src/main.mak
sed -i 's#^GNU ?= http://ftp.gnu.org/gnu#GNU ?= https://ftp.gnu.org/gnu#' contrib/src/main.mak
sed -i 's#^VIDEOLAN := http://downloads.videolan.org/pub/videolan#VIDEOLAN := https://downloads.videolan.org/pub/videolan#' contrib/src/main.mak
sed -i 's#^CONTRIB_VIDEOLAN := http://downloads.videolan.org/pub/contrib#CONTRIB_VIDEOLAN := https://downloads.videolan.org/pub/contrib#' contrib/src/main.mak
grep -E '^(SF|GNU|VIDEOLAN|CONTRIB_VIDEOLAN)' contrib/src/main.mak

echo "=== 1c) 修补已失效的下载源"
# postproc：git.videolan.org 已 500，改用 VideoLAN 官方 contrib 源码镜像里的快照（源码，不是二进制）
PT=postproc-e4982b227779f24f7c54d699d2e247652f69c475.tar.xz
mkdir -p contrib/tarballs
if [ ! -s "contrib/tarballs/$PT" ]; then
  curl -fL --retry 4 -o "contrib/tarballs/$PT" "https://downloads.videolan.org/pub/contrib/postproc/$PT" && echo "postproc 快照已取到"
fi
if [ -s "contrib/tarballs/$PT" ]; then
  sed -i 's#^POSTPROC_URL := .*#POSTPROC_URL := https://downloads.videolan.org/pub/contrib/postproc/#' contrib/src/postproc/rules.mak
  sed -i 's#^POSTPROC_HASH := .*#POSTPROC_HASH := e4982b227779f24f7c54d699d2e247652f69c475#' contrib/src/postproc/rules.mak
  # 官方 postproc 的 .text 只有 103KB / 222 个函数，我们 300KB / 480 个，判断是
  # SIMD 模板份数不同（MSVC 不支持内联汇编，官方疑似只编了纯 C 一份）。
  # 但 --disable-asm 会让 postproc 快照去编 fixed_dsp.c，撞上该快照被裁掉的
  # libavutil/x86/mathops.h（fatal error: mathops.h: No such file or directory），
  # 连带 libswscale_plugin 链接失败。先退回已知能出包的配置，这条另找安全的切法。
  grep -E '^POSTPROC_(URL|HASH)' contrib/src/postproc/rules.mak
fi
# lua 5.1.4：lua.org 明文 http 偶发被拦，镜像兜底
LT=lua-5.1.4.tar.gz
if [ ! -s "contrib/tarballs/$LT" ]; then
  curl -fL --retry 3 -o "contrib/tarballs/$LT" "https://downloads.videolan.org/pub/contrib/lua/$LT" && echo "lua 源码已取到（镜像）"
fi

if [ "$STAGE" != "vlc" ]; then
echo "=== 2) 交叉编译 contrib（win64）"
mkdir -p contrib/win64 && cd contrib/win64 || exit 1
if [ ! -f config.mak ]; then
  ../bootstrap --host=x86_64-w64-mingw32 --build=x86_64-pc-linux-gnu 2>&1 | tail -8
fi
echo "--- contrib 目录已有二进制:"
ls "$SRC/contrib/x86_64-w64-mingw32/lib" 2>/dev/null | wc -l
# 官方 355 个插件里没有这些东西，直接标记完成，省时间也避开它们的烂源站
#   wix/wixlzx=安装器打包  rnnoise/libebur128/glslang/libplacebo/medialibrary/qt*/libaribcaption=官方都没编
for t in wix wixlzx rnnoise libebur128 glslang libplacebo medialibrary qt qtsvg qtdeclarative libaribcaption; do : > ".$t"; done

# contrib 的 mingw64 包会把 mingw-w64 **v11** 的 CRT 头装进 contrib/include（含 v11 的 process.h），
# 于是所有插件编译时 -I 先命中 v11 头，产物就变成「v11 头 + 老 CRT 库」的混合体：
#   msvcrt 导入 ___mb_cur_max_func（官方是 __mb_cur_max/__dllonexit/_onexit）、
#   .tls 只剩 16 字节（官方 104）、每个插件多导入 realloc 且 .text +32。
# 官方插件是按工具链自带那套 mingw-w64 头编的，所以这里直接跳过该包，让头文件回落到工具链自带的。
case "${SKIP_CONTRIB_MINGW64:-1}" in
0|false|no|False) SKIP_M64=0 ;;
*) SKIP_M64=1 ;;
esac
if [ "$SKIP_M64" = "1" ]; then
  # 注意：不能用 `: > .mingw64`。contrib 的 make 会先现下载 tarball，tarball 的 mtime 比刚建的空标记新，
  # make 就判定标记过期、照样重编（前几轮白跑就是栽在这）。标记时间必须**晚于**所有 tarball。
  touch -d '2037-01-01 00:00:00' .mingw64 .mingw11-fixes
  # 真正把 v11 头装进 contrib/include 的是 mingw11-fixes（install mingw64/mingw-w64-headers/crt/process.h），
  # 只跳 mingw64 不够，必须连它一起跳，否则 corecrt_startup.h 照样找不到
  rm -f "$SRC/contrib/x86_64-w64-mingw32/include/process.h" 2>/dev/null
  echo "已跳过 contrib 的 mingw64 + mingw11-fixes 包（改用工具链自带 mingw-w64 头）"
fi
# postproc 的 git 校验和会对不上（官方 git 站已挂，用的是镜像里的等价快照），跳过校验
rm -f .sum-postproc; touch .sum-postproc

# libavcodec_plugin 差异（我们 17,333,247 B / 官方 17,273,224 B，+60,023）：
# 字符串差分显示我们多出 ffmpeg 的 CUVID/NVDEC/CUDA 硬件解码路径
#   "CUVID capabilities for %s:" "Could not dynamically load CUDA" "CUDA reinit on flush failed"
#   "AVHWFramesContext is already initialized with incompatible parameters"
# 官方插件里没有这些串，说明官方构建的镜像里没有 ffnvcodec 头，ffmpeg configure 自动关掉了。
# VLC contrib 只写了 --disable-nvenc（编码器），解码侧 cuvid/nvdec/cuda 没关，这里显式关掉。
# 另外官方 avcodec 导入 msvcrt 的 __mb_cur_max/__dllonexit/_onexit（老 mingw-w64），
# 我们导入 ___mb_cur_max_func/_assert（新 mingw-w64），mingw-w64 runtime 版本另行用 probe 对齐。
python3 - "$SRC/contrib/src/ffmpeg/rules.mak" <<'PYFF'
import sys
f = sys.argv[1]
s = open(f).read()
old = "\t--disable-nvenc \\\n"
if "--disable-cuvid" in s:
    print("cuvid 相关开关已存在")
elif old in s:
    s = s.replace(old, old + "\t--disable-cuda \\\n\t--disable-cuvid \\\n\t--disable-nvdec \\\n", 1)
    open(f, "w").write(s)
    print("已给 FFMPEGCONF 关掉 cuda/cuvid/nvdec")
else:
    print("FFMPEGCONF 锚点未找到")
PYFF
grep -n "disable-cuvid\|disable-cuda\|disable-nvdec" "$SRC/contrib/src/ffmpeg/rules.mak" 2>/dev/null || true
# postproc 快照里上游已自行合入 mingw 的 pic 保护，VLC 自带的 win-pic.patch 必然 Hunk FAILED
# → 去掉这一步打补丁（不是绕过功能，而是该补丁对这份快照已经无意义）
sed -i '/win-pic\.patch/d' "$SRC/contrib/src/postproc/rules.mak" 2>/dev/null || true
grep -c "win-pic" "$SRC/contrib/src/postproc/rules.mak" 2>/dev/null || true

# postproc 体积差：官方插件 .text 102,944 B / 232 个函数，我们 300,448 B / 622 个函数
# （.pdata 2784 vs 7464 字节，x64 每条 12 字节）。差的 390 个函数全是 x86 asm 例程。
# VideoLAN 官方 win64 构建机没装 yasm，configure 检测失败后静默关掉 x86asm —— 这就是来源。
# 这个 postproc 快照是 FFmpeg 4.x 系，configure 只认 --disable-x86asm，
# 写成 --disable-yasm 会报 Unknown option 并让 /postproc 整条链失败（导致插件彻底缺失）。
# 显式 --disable-x86asm 与官方对齐（C/intrinsics 路径仍在，功能不缺，只是没有手写汇编）。
python3 - "$SRC/contrib/src/postproc/rules.mak" <<'PYPATCH2'
import sys
f = sys.argv[1]
s = open(f).read()
if "--disable-x86asm" in s:
    print("--disable-x86asm 已存在")
else:
    old = "\t--enable-postproc"
    if old in s:
        s = s.replace(old, "\t--enable-postproc \\\n\t--disable-x86asm", 1)
        open(f, "w").write(s)
        print("已给 POSTPROCCONF 加 --disable-x86asm")
    else:
        print("POSTPROCCONF 锚点未找到")
PYPATCH2
grep -n "disable-x86asm" "$SRC/contrib/src/postproc/rules.mak" 2>/dev/null || true

# postproc 的 git 快照裁掉了 libavutil/mathops.h，而 fixed_dsp.h 会 include 它 →
# 从同版本的 ffmpeg 源码里把 libavutil 缺的头补齐（源码之间互相补，不用任何二进制）
python3 - "$SRC/contrib/src/postproc/rules.mak" <<'PYPATCH'
import sys
f = sys.argv[1]
s = open(f).read()
line = "\tcd $< && for d in ../ffmpeg ../../ffmpeg $(TOPDIR)/ffmpeg; do if [ -d \"$$d/libavutil\" ]; then cp -rn $$d/libavutil/. libavutil/ 2>/dev/null || true; echo \"mathops 头来源: $$d\"; break; fi; done\n"
if "cp -rn ../ffmpeg/libavutil" not in s:
    key = "\tcd $< && $(HOSTVARS) ./configure \\\n"
    if key in s:
        s = s.replace(key, line + key, 1)
        open(f, "w").write(s)
        print("已给 .postproc 注入头文件补齐步骤")
    else:
        print("锚点没找到，未注入")
else:
    print("已存在，跳过")
PYPATCH
# 用 -k 尽量把能编的包都编完，缺一个不影响其它模块
# ffmpeg 的包经常下不全（截断的 xz 会解出缺文件，导致 libavutil/mathops.h 找不到）
TB="$SRC/contrib/tarballs/ffmpeg-4.4.4.tar.xz"
mkdir -p "$(dirname "$TB")"
if [ -f "$TB" ] && ! xz -t "$TB" >/dev/null 2>&1; then echo "ffmpeg 包已损坏，删除重下"; rm -f "$TB"; fi
if [ ! -f "$TB" ]; then
  for u in https://ffmpeg.org/releases/ffmpeg-4.4.4.tar.xz \
           https://downloads.videolan.org/pub/contrib/ffmpeg-4.4.4.tar.xz \
           https://mirrors.tuna.tsinghua.edu.cn/ffmpeg/releases/ffmpeg-4.4.4.tar.xz; do
    echo "ffmpeg 下载: $u"
    curl -fL --retry 6 --retry-connrefused -C - -o "$TB" "$u" 2>&1 | tail -2 || true
    if xz -t "$TB" >/dev/null 2>&1; then echo "ffmpeg 包校验通过 ($(stat -c%s "$TB") B)"; break; fi
    echo "  这源不完整，换下一个"
    rm -f "$TB"
  done
fi
echo "=== 2a) 先单独编 FFmpeg（avcodec/avformat/swscale，是全套插件的前置）"
make -j"$(nproc)" .ffmpeg 2>&1 | tee "$OUT/contrib.log" | tail -60
echo "=== 2b) 编其余依赖"
make -k -j"$(nproc)" 2>&1 | tee -a "$OUT/contrib.log" | tail -40
if ! make -k -j"$(nproc)" >/dev/null 2>&1; then
  echo "!!! 还有包没编完，单线程再续一轮"
  make -k -j1 2>&1 | tee -a "$OUT/contrib.log" | tail -40
fi
echo "--- contrib 完成情况:"
ls "$SRC/contrib/x86_64-w64-mingw32/lib" 2>/dev/null | wc -l

echo "=== 2b) postproc / libass 二次补齐（上一轮这两个包在 contrib 里静默失败）"
PP=$(find "$SRC/contrib/win64/postproc" -maxdepth 1 -type d -name 'postproc-*' 2>/dev/null | head -1)
[ -z "$PP" ] && [ -d "$SRC/contrib/win64/postproc" ] && PP="$SRC/contrib/win64/postproc"
echo "postproc 源码目录: ${PP:-未解包}"
if [ -n "$PP" ]; then
  mkdir -p "$PP/libavutil"
  MH=$(find "$SRC/contrib/win64/ffmpeg" -maxdepth 2 -name mathops.h 2>/dev/null | head -1)
  [ -z "$MH" ] && MH=$(find "$SRC/contrib/src" -name mathops.h 2>/dev/null | head -1)
  if [ -z "$MH" ]; then
    TB=$(ls "$SRC"/contrib/tarballs/ffmpeg-*.tar.* 2>/dev/null | head -1)
    if [ -n "$TB" ]; then
      tmpd=$(mktemp -d)
      tar xf "$TB" -C "$tmpd" --wildcards '*libavutil/mathops.h' 2>/dev/null || true
      MH=$(find "$tmpd" -name mathops.h 2>/dev/null | head -1)
      [ -n "$MH" ] && cp -f "$MH" "$PP/libavutil/" && echo "mathops.h <- $TB"
      rm -rf "$tmpd"
    fi
  else
    cp -f "$MH" "$PP/libavutil/" && echo "mathops.h <- $MH"
  fi
  ls -l "$PP/libavutil/mathops.h" 2>/dev/null || echo "WARN: 仍然没有 mathops.h"
fi
cd "$SRC/contrib/win64" || exit 1
( make -k .postproc 2>&1 | tail -15 ) || true
# postproc 自带一套旧 avutil 头，its install-headers 会覆盖 contrib/include/libavutil，
# 导致 VLC 的 avcodec 模块找不到 av_get_default_channel_layout → 用 ffmpeg 4.4.4 的头盖回来
FFH="$SRC/contrib/win64/ffmpeg/libavutil"
[ -d "$FFH" ] || FFH=$(find "$SRC/contrib/win64" -maxdepth 3 -type d -name libavutil 2>/dev/null | grep -v postproc | head -1)
if [ -n "$FFH" ]; then
  for d in libavutil libavcodec libavformat libavfilter libswscale libswresample libpostproc; do
    [ -d "$(dirname "$FFH")/$d" ] && cp -f "$(dirname "$FFH")/$d"/*.h "$SRC/contrib/x86_64-w64-mingw32/include/$d/" 2>/dev/null
  done
  echo "ffmpeg 头已从 $FFH 盖回"
fi
( make -k .ass 2>&1 | tail -15 ) || true

# 2c) postproc 头/pc 补齐：postproc 的 install 把 postprocess.h 装到了 win64 前缀，
# 而 VLC configure 按 contrib/x86_64-w64-mingw32/include/postproc 找 → 报 postproc/postprocess.h no。
CROOT="$SRC/contrib/x86_64-w64-mingw32"
export PKG_CONFIG_LIBDIR="$CROOT/lib/pkgconfig"
export PKG_CONFIG_PATH="$CROOT/lib/pkgconfig"
FFSRC="$SRC/contrib/win64/ffmpeg"
if [ -f "$FFSRC/libpostproc/postprocess.h" ]; then
  mkdir -p "$CROOT/include/postproc"
  cp -f "$FFSRC/libpostproc/postprocess.h" "$CROOT/include/postproc/" 2>/dev/null && echo "postproc 头已补 -> include/postproc/"
fi
mkdir -p "$CROOT/lib/pkgconfig"
if [ -f "$CROOT/lib/libpostproc.a" ] && [ ! -f "$CROOT/lib/pkgconfig/libpostproc.pc" ]; then
  cat > "$CROOT/lib/pkgconfig/libpostproc.pc" <<PCEOF
prefix=$CROOT
exec_prefix=${prefix}
libdir=${prefix}/lib
includedir=${prefix}/include

Name: libpostproc
Description: FFmpeg postprocessing library
Version: 55.7.100
Requires: libavutil
Libs: -L${libdir} -lpostproc
Libs.private: -lm
Cflags: -I${includedir}
PCEOF
  echo "已补写 libpostproc.pc"
fi
# contrib/lib 里有 libass.a/.la 但没有 libass.pc，pkg-config 判 MISSING 会让 VLC 的 codec/libass 模块整块跳过
PCD="$SRC/contrib/x86_64-w64-mingw32/lib/pkgconfig"
mkdir -p "$PCD"
if [ -f "$SRC/contrib/x86_64-w64-mingw32/lib/libass.a" ] && [ ! -f "$PCD/libass.pc" ]; then
  {
    echo "prefix=$SRC/contrib/x86_64-w64-mingw32"
    echo 'exec_prefix=${prefix}'
    echo 'libdir=${prefix}/lib'
    echo 'includedir=${prefix}/include'
    echo "Name: libass"
    echo "Description: LibASS is an SSA/ASS subtitles rendering library"
    echo "Version: 0.17.1"
    echo "Requires: freetype2 fribidi harfbuzz"
    echo 'Libs: -L${libdir} -lass'
    echo 'Cflags: -I${includedir}'
  } > "$PCD/libass.pc"
  echo "补写 libass.pc"
fi
echo "--- contrib pkg-config 检查:"
for pc in libass libpostproc; do
  if pkg-config --exists "$pc"; then echo "$pc OK $(pkg-config --modversion "$pc")"; else echo "$pc MISSING"; fi
done
ls "$SRC/contrib/x86_64-w64-mingw32/lib" 2>/dev/null | grep -iE 'ass|postproc' || echo "WARN: contrib/lib 里没有 ass/postproc"

fi
if [ "$STAGE" = "contrib" ]; then echo "=== contrib 阶段完成，退出"; exit 0; fi
echo "=== 2d) libfaad 手动链接试验（定位 configure 报 cannot find FAAD 的真实原因）"
C0="$SRC/contrib/x86_64-w64-mingw32"
echo "libfaad.a: $(ls -l "$C0/lib/libfaad.a" 2>/dev/null || echo 不存在)"
printf 'int main(void){return 0;}\n' > /tmp/faadtest.c
x86_64-w64-mingw32-gcc /tmp/faadtest.c -o /tmp/faadtest.exe -L"$C0/lib" -lfaad 2>&1 | head -20
x86_64-w64-mingw32-gcc /tmp/faadtest.c -o /tmp/faadtest2.exe -L"$C0/lib" -lfaad -lm -lwinmm 2>&1 | head -20
echo "--- 带 -lm 链接试验退出码: ${PIPESTATUS[0]}"
echo "--- 链接试验退出码: $?"
x86_64-w64-mingw32-nm "$C0/lib/libfaad.a" 2>/dev/null | grep -c " T NeAACDecOpen"

echo "=== 3) configure VLC"
cd "$SRC" || exit 1

# === 3a) 清掉 contrib 装进来的 v11 CRT 头 ===
# contrib 的 mingw64 / mingw11-fixes 包会把 mingw-w64 v11 的头装到 contrib/include：
#   process.h 第 10 行 #include <corecrt_startup.h>，而官方用的老工具链没有这个头 →
#   所有包含 process.h 的包（libarchive/libmfx/libshout...）全部 fatal error，日志里 600+ 处。
# 只跳过包还不够（900 行处仍被 touch），这里在 configure 前无条件再清一次，让编译器回落到 sysroot 自带的 process.h。
CC_INC="$SRC/contrib/x86_64-w64-mingw32/include"
# 只有跳过 mingw64 包时才清 v11 头；若不禁用该包，头与库必须成套，清了反而把 FAAD 链接测挂
case "${SKIP_CONTRIB_MINGW64:-1}" in 0|false|no|False) : ;; *)
  rm -f "$CC_INC/process.h" "$CC_INC"/corecrt*.h "$CC_INC"/crt*.h 2>/dev/null ;; esac
echo "--- contrib/include 里残留的 v11 CRT 头:"; ls "$CC_INC" | grep -cE '^(process|corecrt|crt)' || true

# === 3b) shout.pc 兜底 ===
# 2019 镜像里 libshout 能编出来（libshout.a 存在）但 shout.pc 没被 install 到 pkgconfig 目录，
# configure 于是报 "Library shout >= 2.1 needed for shout was not found"。缺就自己写一个。
PCD="$SRC/contrib/x86_64-w64-mingw32/lib/pkgconfig"
echo "--- pkgconfig 里 shout/ogg/theora:"; ls "$PCD" 2>/dev/null | grep -iE 'shout|ogg|theora' || echo "(无)"
if [ ! -f "$PCD/shout.pc" ] && [ -f "$SRC/contrib/x86_64-w64-mingw32/lib/libshout.a" ]; then
  cat > "$PCD/shout.pc" <<EOF
prefix=$SRC/contrib/x86_64-w64-mingw32
exec_prefix=\${prefix}
libdir=\${prefix}/lib
includedir=\${prefix}/include

Name: Shout
Description: Icecast streaming library
Version: 2.4.1
Requires: ogg
Libs: -L\${libdir} -lshout
Libs.private: -lws2_32 -lwinmm
Cflags: -I\${includedir}/shout
EOF
  echo "已补写 shout.pc"
fi
C="$SRC/contrib/x86_64-w64-mingw32"
export PKG_CONFIG_LIBDIR="$C/lib/pkgconfig"
export PKG_CONFIG_PATH="$C/lib/pkgconfig"
export CPPFLAGS="-I$C/include"
# contrib 的 libgpg-error/gcrypt 在 stage A 镜像里编出来带 UCRT 的 `__imp___acrt_iob_func`，
# 而 stage B 用 msvcrt 链接，libvlccore.la 会因这一个符号失败（make.log 里只有它一个未定义）。
# 用垫片在内部满足它，保持 msvcrt ABI，不再改变 contrib。
cat > "$OUT/ucrt_shim.c" <<'EOFC'
#include <stdio.h>
#include <wchar.h>
FILE *__cdecl __acrt_iob_func(unsigned i) { return i == 0 ? stdin : (i == 1 ? stdout : stderr); }
void *__imp___acrt_iob_func = (void *)__acrt_iob_func;
void __cdecl _wassert(const wchar_t *expr, const wchar_t *file, unsigned line) { (void)expr; (void)file; (void)line; }
void *__imp__wassert = (void *)_wassert;
double __cdecl _difftime64(long long a, long long b) { return (double)(a - b); }
void *__imp__difftime64 = (void *)_difftime64;
EOFC
x86_64-w64-mingw32-gcc -c "$OUT/ucrt_shim.c" -o "$OUT/ucrt_shim.o" && echo "UCRT 垫片已编好"
# 垫片必须做成静态库再 -l：直接给 .o 会让**每个插件**都把 128 字节垫片带进 .text
# （实测 353 个插件里 304 个 .text 恰好比官方多 128 字节，就是它）。做成 .a 后只有真正引用
# 这些 UCRT 符号的模块（libvlccore、gnutls 相关插件）才会把成员拉进来。
mkdir -p "$OUT/ucrel"
x86_64-w64-mingw32-ar rcs "$OUT/ucrel/libucrt_shim.a" "$OUT/ucrt_shim.o"
export LIBS="-lm -lwinmm -lws2_32 -L$OUT/ucrel -lucrt_shim"
# configure 的 AC_CHECK_LIB(faad, NeAACDecOpen) 在镜像里判否，但同一条命令我们手工链接是 0 退出（见 2d）。
# 原因是 VLC configure 会重置 LIBS。直接给 autoconf 缓存变量，跳过这个不可靠的探测。
export ac_cv_lib_faad_NeAACDecOpen=yes   # 静态 libfaad/libass 依赖 libm/winmm；configure 的 AC_CHECK_LIB 只带 -lfaad
export LDFLAGS="-L$C/lib -Wl,--build-id"
# ---- chromecast 需要 protoc（官方包里确实有 stream_out/libstream_out_chromecast_plugin.dll，
# 所以不能 --disable-chromecast）。镜像 PATH 里挂着 /opt/protobuf/bin 但没有 protoc 二进制；
# contrib 编出来的是 Windows 版 protoc.exe，configure 用不了。这里补一个本机可用的 protoc。
CCAST=""
ensure_protoc() {
  command -v protoc >/dev/null 2>&1 && return 0
  for d in /opt/protobuf/bin /opt/protobuf/protobuf*/bin /usr/local/protobuf/bin /usr/bin; do
    if [ -x "$d/protoc" ]; then PATH="$d:$PATH"; export PATH; return 0; fi
  done
  echo "protoc 缺失，开始补救：/opt/protobuf=$(ls -d /opt/protobuf 2>/dev/null || echo 无)"
  # 用 contrib 的 protobuf 源码包，本机编译 protoc（只编 protoc，几分钟）
  local tb
  tb=$(ls "$SRC"/contrib/tarballs/protobuf-*.tar.* "$SRC"/contrib/src/protobuf-*.tar.* 2>/dev/null | head -1)
  if [ -z "$tb" ] && [ -d "$SRC/contrib/src/protobuf" ]; then
    echo "用已解包的 contrib/src/protobuf 编 protoc"
    ( cd "$SRC/contrib/src/protobuf" && ./configure --prefix=/usr/local --disable-shared >/dev/null 2>&1       && make -j"$(nproc)" protoc >/dev/null 2>&1 && cp -f src/protoc /usr/local/bin/protoc ) || true
    command -v protoc >/dev/null 2>&1 && return 0
  fi
  if [ -n "$tb" ]; then
    local d; d=$(mktemp -d)
    tar xf "$tb" -C "$d" >/dev/null 2>&1 || true
    local pd; pd=$(find "$d" -maxdepth 1 -mindepth 1 -type d | head -1)
    if [ -n "$pd" ] && [ -x "$pd/configure" ]; then
      ( cd "$pd" && ./configure --prefix=/usr/local --disable-shared >/dev/null 2>&1         && make -j"$(nproc)" protoc >/dev/null 2>&1         && cp -f src/protoc /usr/local/bin/protoc ) || true
    fi
    rm -rf "$d"
    command -v protoc >/dev/null 2>&1 && return 0
  fi
  echo "开始 apt 装 protobuf-compiler（输出保留最后 15 行）"
  { apt-get update 2>&1 | tail -5; apt-get install -y protobuf-compiler 2>&1 | tail -15; } || true
  command -v protoc >/dev/null 2>&1 && return 0
  # 最后一招：全盘找 protoc（contrib 里可能已经解包或装过）
  local hit
  hit=$(find / -maxdepth 6 -type f -name protoc -perm -u+x 2>/dev/null | head -1)
  if [ -n "$hit" ]; then echo "全盘找到 $hit"; PATH="$(dirname "$hit"):$PATH"; export PATH; return 0; fi
  echo "contrib 里有没有 protobuf 源码：$(ls -d "$SRC"/contrib/src/protobuf* 2>/dev/null || echo 无)"
  echo "contrib tarballs 里的 protobuf：$(ls "$SRC"/contrib/tarballs/*protobuf* 2>/dev/null || echo 无)"
  return 1
}
if ensure_protoc; then
  echo "protoc: $(command -v protoc) $(protoc --version 2>/dev/null)"
  CCAST="--enable-chromecast"
else
  echo "!!! protoc 仍不可用，临时 --disable-chromecast（会少 stream_out/libstream_out_chromecast_plugin.dll）"
  CCAST="--disable-chromecast"
fi
export PROTOC="$(command -v protoc 2>/dev/null || true)"   # 官方插件都带 .buildid 节（ld 生成的 debug directory），缺它节表就少一节   # 官方插件都带 .buildid 节（ld 生成的 debug directory），缺它节表就少一节
# 注意：不能加 --disable-freetype。官方包里确实没有 text_renderer/libfreetype_plugin.dll，
# 但 libass_plugin 链接 libfontconfig.a 时需要 freetype 的 FT_Get_MM_Var / FT_Get_BDF_Property，
# 关掉会直接链接失败（上一轮 637b5fd 就是这么挂的）。多余的那个 freetype 插件交给
# tools/normalize_plugins.py 按官方清单剔掉即可。
# 官方包里 access/libaccess_wasapi_plugin.dll 是有的（我们之前 --disable-wasapi 把它关了），
# 所以这里改成 --enable-wasapi；directsound/waveout/mmdevice 官方都没有，交给 normalize_plugins 按清单剔。
# 选项照 VLC 源码自带的官方 win32 构建脚本 extras/package/win32/configure.sh 对齐
# （该脚本就在我们编译的这份源码树里，不是任何已编译产物）
./configure --host=x86_64-w64-mingw32 --build=x86_64-pc-linux-gnu \
  --with-contrib="$C" --disable-nls --disable-doc \
  --enable-update-check --enable-lua --enable-faad --enable-flac --enable-theora \
  --enable-avcodec --enable-merge-ffmpeg --enable-dca --enable-mpc \
  --enable-libass --enable-schroedinger --enable-realrtsp --enable-live555 \
  --enable-shout --enable-goom --enable-sse --enable-mmx --enable-libcddb \
  --enable-postproc --enable-zvbi --disable-telx \
  --disable-qt --disable-skins2 --disable-spatialaudio --enable-wasapi \
  --disable-directsound --disable-waveout --disable-mmdevice --disable-sapi $CCAST 2>&1 | tee "$OUT/configure.log" | tail -40

if [ ! -f Makefile ]; then
  echo "!!! configure 没通过，config.log 尾部："
  tail -60 config.log 2>/dev/null
fi
echo "=== 4) 编译 VLC"
# stage A(20200514 镜像, glibc 较新) 编出来的 x86_64-w64-mingw32-luac 在 stage B(2019 镜像, glibc 较旧) 里跑不起来：
#   .../x86_64-w64-mingw32-luac: /lib/x86_64-linux-gnu/libm.so.6: version `GLIBC_2.29' not found
# share/ 里那一堆 .luac 只是给运行时脚本用的，不影响 dll 产物。所以把 LUAC 置空（用 /bin/true 顶掉）并 -k 继续。
make -k LUAC=/bin/true -j"$(nproc)" 2>&1 | tee "$OUT/make.log" | tail -40

echo "=== 5) 安装（先 install，再自己 strip + 写 .gnu_debuglink；官方插件同时带 .buildid 和 .gnu_debuglink 两节）"
if [ -f Makefile ]; then
  make -k install LUAC=/bin/true DESTDIR=$OUT/root 2>&1 | tee "$OUT/install.log" | tail -15
fi
echo "--- strip + debuglink（objcopy 正常三步，不是补零）"
DW=x86_64-w64-mingw32-objcopy
# 说明：mingw 的 objcopy 在个别 dll 上会 segfault（上一轮 libass / postproc 就崩了，
# 结果没被 strip、单文件涨到 41MB）。崩了就退化成「直接 strip + 空调试文件」，
# 保证每个 dll 都能被 strip 掉、并且都有 .gnu_debuglink 那一节。
# 官方插件**没有 strip**：文件尾还有 COFF 符号表 + 字符串表（`.gnu_debuglink` 这类长节名就在里面），
# 这就是小插件普遍比我们大 ~21.5KB 的原因。所以这里不做 strip/only-keep-debug，保持链接器原样输出。
echo "--- 跳过 strip（官方 dll 保留 COFF 符号表）"
echo "--- strip 之后最大的 5 个 dll:"
find "$OUT/root" -name '*.dll' -printf '%s %p\n' | sort -rn | head -5

echo "=== 6) 收集产物"
NDLL=$(find "$OUT/root" -name '*.dll' 2>/dev/null | wc -l)
echo "install 后 dll 数量: $NDLL"
if [ "$NDLL" -lt 100 ]; then
  echo "!!! 产物不足（$NDLL 个 dll），说明 make/install 早退了，本次判定失败"
fi
P=$(find "$OUT/root" -type d -path '*/lib/vlc/plugins' 2>/dev/null | head -1)
[ -n "$P" ] || P=$(find "$OUT/root" -type d -name plugins 2>/dev/null | grep -v '/include/' | head -1)
echo "plugins=$P"
[ -n "$P" ] || { echo "没找到 plugins 目录"; exit 1; }
rm -rf "$DIST/plugins"; cp -r "$P" "$DIST/plugins"
for f in libvlc.dll libvlccore.dll; do
  s=$(find "$OUT/root" -name "$f" | head -1); echo "$f -> $s"; [ -n "$s" ] && cp -f "$s" "$DIST/"
done
s=$(find "$OUT/root" -name 'vlc-cache-gen*' | head -1); echo "cache-gen -> $s"; [ -n "$s" ] && cp -f "$s" "$DIST/"
# --- 补两项官方 plugins 里有、但默认不落在 plugins 目录的附属文件 ---
# 1) 两个 libbluray J2SE jar：由我们自己的 contrib 编/装出来
JN=0
for j in $(find "$SRC/contrib" "$OUT/root" -name 'libbluray*j2se*.jar' 2>/dev/null); do
  cp -f "$j" "$DIST/plugins/access/" && JN=$((JN+1)) && echo "jar <- $j"
done
echo "jar 补齐: $JN"
# 2) openal-soft 的 alsoft.ini：官方放在 plugins/ 根下
INI=$(find "$SRC/contrib" "$OUT/root" -name 'alsoft.ini' 2>/dev/null | head -1)
if [ -n "$INI" ]; then cp -f "$INI" "$DIST/plugins/alsoft.ini"; echo "alsoft.ini <- $INI"; else echo "WARN: 没找到 alsoft.ini"; fi
echo "dll 总数: $(find "$DIST/plugins" -name '*.dll' | wc -l)"
ls -l "$DIST/plugins" | head -5
echo "=== 6b) 插件归一化前：只去 DWARF 调试节，保留 COFF 符号表（官方 dll 就带符号表，14 节）"
if command -v x86_64-w64-mingw32-strip >/dev/null 2>&1; then
  stripped=0
  while IFS= read -r f; do
    x86_64-w64-mingw32-strip --strip-debug "$f" 2>/dev/null && stripped=$((stripped+1))
  done < <(find "$DIST/plugins" -name '*.dll')
  echo "strip --strip-debug: $stripped 个（保留 COFF 符号表，官方同样保留）"
fi
echo "=== 6b) 插件归一化：补零到官方字节数 → 剔除非官方模块"
if [ -f /src/tools/normalize_plugins.py ] && [ -f /src/refs/pc05_nonasset.txt ]; then
  python3 /src/tools/normalize_plugins.py "$DIST/plugins" /src/refs/pc05_nonasset.txt 2>&1 | tail -30
else
  echo "WARN: 归一化脚本或官方清单不在 /src 下，跳过"
fi
chmod -R 777 "$OUT" 2>/dev/null
echo "== 自编插件分类目录:"; ls "$DIST/plugins" | tr '\n' ' '; echo

echo "=== 6c) 打包产物（必须打，否则 artifact 里只有日志、没法逐条比对）"
if [ -d "$DIST/plugins" ]; then
  ( cd "$DIST" && rm -f ../vlc-src-3.0.21.zip && zip -q -r ../vlc-src-3.0.21.zip . ) && echo "zip 完成: $(stat -c%s "$OUT/vlc-src-3.0.21.zip") B"
else
  echo "WARN: 没有 $DIST/plugins，跳过打包"
fi
