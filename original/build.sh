#!/bin/sh
# Assemble the game and its loader, rebuild the disk, and check everything against the original.
# Needs vasmm68k_mot and python3 on the PATH.
set -e
cd "$(dirname "$0")"
mkdir -p build
vasmm68k_mot -quiet -Fbin -no-opt -L build/main.lst -o build/main.bin src/main.s
vasmm68k_mot -quiet -Fbin -no-opt -DLOAD_ADDRESS='$1c000' -o build/main_1c000.bin src/main.s
vasmm68k_mot -quiet -Fhunkexe -kick1hunks -nosym -no-opt -o build/kload src/kload.s
cmp data/kick-off_unpacked.bin build/main.bin && echo "game       : identical"
cmp data/files/kload build/kload && echo "kload      : identical"
python3 -I tools/check_reloc.py build/main.bin build/main_1c000.bin 0x1000
python3 -I tools/check_author_relocs.py build/main.bin build/main_1c000.bin data/disk/deleted_kick-off_relocs.bin
python3 -I tools/build_adf.py data/files data/disk build/KickOff.adf kload=build/kload
echo "2be01e0b20828d9c3988adf1258271039cc1151f464a671f7f258c4389193d86  build/KickOff.adf" | sha256sum -c - >/dev/null && echo "disk image : identical to the decoded original"
