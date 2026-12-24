#!/bin/sh
# Regenerate src/ from tools/annotations.txt, with Kick Off's tools (needs: pip install capstone).
set -e
cd "$(dirname "$0")"
python3 ../../kick-off/original/tools/gen_main.py data/kick-off_unpacked.bin tools/annotations.txt src tools
