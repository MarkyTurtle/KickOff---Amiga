#!/bin/sh
# Build a playable AmigaDOS disk: enhanced/build/KickOff_enhanced.adf
# Needs vasmm68k_mot, python3 and amitools (pip install amitools) on the PATH.
#
# Until the first change to the game, the source is original/src, so names and comments
# added there appear here too. After that, enhanced/ gets its own hand-edited copy.
set -e
cd "$(dirname "$0")"
SRC=../original/src
FILES=../original/data/files
mkdir -p build
vasmm68k_mot -quiet -Fbin -no-opt -L build/main.lst -o build/kick-off "$SRC/main.s"
vasmm68k_mot -quiet -Fhunkexe -kick1hunks -nosym -no-opt -o build/kload "$SRC/kload.s"
python3 tools/build_disk.py "$FILES" build build/KickOff_enhanced.adf
python3 tools/check_disk.py build/KickOff_enhanced.adf "$FILES" build
