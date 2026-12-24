#!/bin/sh
# Build the enhanced game and its disk: kick-off/enhanced/build/KickOff_enhanced.adf
# Needs vasmm68k_mot, python3 and amitools (pip install amitools) on the PATH.
set -e
cd "$(dirname "$0")"
mkdir -p build
# vasm warns that Kickstart 1.x does not clear a BSS section over 256K. The game does not need it
# cleared: the original used the memory as it found it.
python3 tools/pack_files.py ../original/data/files build
vasmm68k_mot -quiet -Fhunkexe -kick1hunks -nosym -no-opt -nowarn=3019 -Ibuild -Isrc -Isrc/rnc -L build/main.lst -o build/kick-off src/main.s
python3 tools/build_disk.py ../original/data/files build build/KickOff_enhanced.adf
python3 tools/check_disk.py build/KickOff_enhanced.adf ../original/data/files build
