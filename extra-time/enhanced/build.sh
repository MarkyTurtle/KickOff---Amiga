#!/bin/sh
# Build Extra Time on one disk: extra-time/enhanced/build/ExtraTime_enhanced.adf
# Needs vasmm68k_mot, python3 and amitools (pip install amitools) on the PATH.
set -e
cd "$(dirname "$0")"
KO=../../kick-off/enhanced                       # the enhanced Kick Off: its start-up, loader and disk tools are used here too
export DISK_PROFILE="$PWD/tools/profile.py"
mkdir -p build
python3 tools/collect_files.py ../../kick-off/original/data/files ../original/data/files build/files
python3 $KO/tools/pack_files.py build/files build
vasmm68k_mot -quiet -Fhunkexe -kick1hunks -nosym -no-opt -nowarn=3019 -Ibuild -Isrc -I$KO/src -I$KO/src/rnc -L build/main.lst -o build/kick-off src/main.s
python3 $KO/tools/build_disk.py build/files build build/ExtraTime_enhanced.adf
python3 $KO/tools/check_disk.py build/ExtraTime_enhanced.adf build/files build
