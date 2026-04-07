#!/usr/bin/env bash
set -euo pipefail

echo "Testing gutentag-world-assembly..."

nasm -f elf64 gutentag.asm -o gutentag.o && ld gutentag.o -o gutentag && ./gutentag 2>&1 | grep -q "Gutentag, World!"

echo "PASS"
