#!/usr/bin/env bash
# 与 .github/workflows/build.yml 等价的本地构建：跑断言 → 打包 dist/
set -euo pipefail
cd "$(dirname "$0")"
HAXE="${HAXE:-haxe}"
: "${HAXE_STD_PATH:=}"
if [ -x "haxe-4.3.6/haxe" ]; then HAXE="$(pwd)/haxe-4.3.6/haxe"; export HAXE_STD_PATH="$(pwd)/haxe-4.3.6/std"; fi
"$HAXE" tests.hxml 2>&1 | tee test.log
grep -q "全部通过" test.log
echo "OK: $(grep -c '\[OK\]' test.log) assertions"
mkdir -p dist
zip -qr dist/TH2L-Core-Rewrite.zip src tests data flixel-adapter refs 0.5-lua README.md LAYOUT.md tests.hxml run.sh
cp test.log dist/test.log
ls -lh dist
