# Building

You need Python 3, a C compiler and vasm (68000, Motorola syntax):

```
git clone https://github.com/MarkyTurtle/vasm-mirror.git vasm
cd vasm
make CPU=m68k SYNTAX=mot
sudo cp vasmm68k_mot /usr/local/bin/
```

`kick-off/original/build.sh` then assembles the game and `kload`, rebuilds the disk image, and checks:

| Check | Meaning |
|---|---|
| game, kload | Same bytes as the original files |
| relocation | Built at `$1C000`, only addresses change |
| author's table | Our 3,901 addresses are exactly the 3,901 in the relocation table the author's assembler wrote |
| disk image | Same as the disk decoded from the IPF (the protection track is blank in both) |

## Changing names and comments

`kick-off/original/src/main.s` and `kick-off/original/src/game/` are generated. Edit `kick-off/original/tools/annotations.txt`, then:

```
pip install capstone
kick-off/original/generate.sh
kick-off/original/build.sh
```

`src/kload.s` is written by hand.

`python3 kick-off/original/tools/extract_assets.py kick-off/original/data/files kick-off/original/assets` rebuilds the pitch map, tactics
pictures and sounds; `kick-off/original/tools/ilbm2png.py kick-off/original/data/files kick-off/original/assets/gfx` rebuilds the other pictures (both need Pillow).

## The playable disk

`kick-off/enhanced/build.sh` also needs amitools (`pip install amitools`). It makes `kick-off/enhanced/build/KickOff_enhanced.adf`.

## Extra Time

The same again: `extra-time/original/build.sh` checks the source, `extra-time/original/generate.sh` regenerates it from its own
`tools/annotations.txt`, and `extra-time/enhanced/build.sh` makes `extra-time/enhanced/build/ExtraTime_enhanced.adf`. They use
tools and source from `kick-off/`.
