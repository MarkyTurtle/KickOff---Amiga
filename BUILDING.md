# Building

You need Python 3, a C compiler and vasm (68000, Motorola syntax):

```
git clone https://github.com/MarkyTurtle/vasm-mirror.git vasm
cd vasm
make CPU=m68k SYNTAX=mot
sudo cp vasmm68k_mot /usr/local/bin/
```

`original/build.sh` then assembles the game and `kload`, rebuilds the disk image, and checks:

| Check | Meaning |
|---|---|
| game, kload | Same bytes as the original files |
| relocation | Built at `$1C000`, only addresses change |
| author's table | Our 3,901 addresses are exactly the 3,901 in the relocation table the author's assembler wrote |
| disk image | Same as the disk decoded from the IPF (the protection track is blank in both) |

## Changing names and comments

`original/src/main.s` and `original/src/game/` are generated. Edit `original/tools/annotations.txt`, then:

```
pip install capstone
original/generate.sh
original/build.sh
```

`src/kload.s` is written by hand.

`python3 original/tools/extract_assets.py original/data/files original/assets` rebuilds the pitch map, tactics
pictures and sounds; `original/tools/ilbm2png.py original/data/files original/assets/gfx` rebuilds the other pictures (both need Pillow).

## The playable disk

`enhanced/build.sh` also needs amitools (`pip install amitools`). It makes `enhanced/build/KickOff_enhanced.adf`.
