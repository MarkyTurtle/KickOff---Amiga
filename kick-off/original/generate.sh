#!/bin/sh
# Regenerate src/main.s and src/game/ from tools/annotations.txt (needs: pip install capstone).
# Add names and comments there, run this, then build.sh.
set -e
cd "$(dirname "$0")"
python3 -I tools/gen_main.py data/kick-off_unpacked.bin tools/annotations.txt src
python3 -I tools/index.py . docs/INDEX.md "Kick Off: index of the source"
