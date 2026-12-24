#!/bin/sh
# Assemble Extra Time and check it against the original. Needs vasmm68k_mot and python3 on the PATH.
set -e
cd "$(dirname "$0")"
T=../../kick-off/original/tools
mkdir -p build
vasmm68k_mot -quiet -Fbin -no-opt -L build/main.lst -o build/main.bin src/main.s
vasmm68k_mot -quiet -Fbin -no-opt -DLOAD_ADDRESS='$1c000' -o build/main_1c000.bin src/main.s
cmp data/kick-off_unpacked.bin build/main.bin && echo "game       : identical"
python3 $T/check_reloc.py build/main.bin build/main_1c000.bin 0x1000
python3 $T/check_author_relocs.py build/main.bin build/main_1c000.bin data/disk/deleted_kick-off_relocs.bin
