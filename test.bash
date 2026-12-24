#!/bin/bash
# SPDX-FileCopyrightText: 2026 Haruki Korai
# SPDX-License-Identifier: BSD-3-Clause

set -e

out=$(printf "Hello World" | ./textst)
[ "$out" = "1 2 11" ] || {
    echo "NG: Hello World"
    exit 1
}

out=$(printf "こんにちは 世界" | ./textst)
[ "$out" = "1 2 8" ] || {
    echo "NG: Japanese"
    exit 1
}

out=$(printf "Hello\nWorld\nPython\n" | ./textst)
[ "$out" = "3 3 19" ] || {
    echo "NG: Multiple lines"
    exit 1
}

out=$(printf "" | ./textst)
[ "$out" = "0 0 0" ] || {
    echo "NG: Empty input"
    exit 1
}

out=$(printf "   \t  \n" | ./textst)
[ "$out" = "1 0 7" ] || {
    echo "NG: Whitespace only"
    exit 1
}
echo "OK"
