#!/usr/bin/env bash
# 需要 Haxe 4.3+；本脚本用官方 linux64 包解压后的可执行文件
HAXE_HOME="${HAXE_HOME:-$(dirname "$0")/haxe-4.3.6}"
export HAXE_STD_PATH="$HAXE_HOME/std"
"$HAXE_HOME/haxe" tests.hxml
