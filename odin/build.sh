#!/bin/bash

# 用 odin 编译 Odin 版 bash_prompt、open、launch，产物输出到仓库根目录的 dist/。
# 脚本可在任意目录调用：内部先切到本文件所在目录。

set -ex

cd "$(dirname "$0")"
mkdir -p ../dist

# -o:speed 优先运行速度；-o:size 体积更小但启动更慢。运行时检查对 CLI 无用，一并关掉。
FLAGS=(-o:speed -disable-assert -no-bounds-check -no-type-assert)

echo Build bash_prompt
odin build bash_prompt.odin -file "${FLAGS[@]}" -out:../dist/bash_prompt.exe

echo Build open
odin build open.odin -file "${FLAGS[@]}" -out:../dist/open.exe

echo Build launch
odin build launch.odin -file "${FLAGS[@]}" -out:../dist/launch.exe
