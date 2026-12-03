#!/bin/bash
# 使い方: sh sh/build.sh abc123/A.cpp [debug]
src="${1:-main.cpp}"
CXX="g++"
flags="-std=gnu++20 -O2 -Wall -Wextra -I./include"

# ソースに atcoder の文字があれば、ACL を使えるようにする
if grep -q "atcoder" "$src"; then
  flags="$flags -I./ac-library"
fi

# debug 指定のとき: 範囲外アクセスなどを検出
if [ "$2" = "debug" ]; then
  flags="$flags -g -fsanitize=address,undefined"
fi

$CXX $flags -o a.out "$src"