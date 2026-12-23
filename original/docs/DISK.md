# The disk

| Item | Finding |
|---|---|
| Format | Standard AmigaDOS OFS, 80 cylinders, 2 sides, 11 x 512-byte sectors |
| Volume | `Copylock Amiga Key Disk`, files dated 4 June 1989 |
| Protection | Track 0 side 1 only (blocks 11-21). No game data there; not examined |
| Root block | 880 |
| Integrity | Every used block outside that track is readable, and all file-system and data block checksums are correct |
| Boot | Standard DOS boot block, then `s/startup-sequence`: echo, `wait 2`, `kload` |

### Files

| File | Size | Contents |
|---|---|---|
| `kload` | 380 | Loader. `AllocAbs` of 400,000 bytes at `$1B000`, stack at `$7CA80`, reads `kick-off` there and jumps to it |
| `kick-off` | 76,056 | The game: raw binary inside a Copylock wrapper. 68,328 bytes once unpacked |
| `pitch.dat` | 7,684 | Width 80, height 96 (words), then one tile number per byte, 1-based |
| `fbgraph4.iff` | 20,144 | 16x16 pitch tiles, 3 planes |
| `FBGRAPH.new`, `FBGRAPH2.new` | 22,406 / 23,616 | Players, keepers and ball, 16x16, 3 planes |
| `FONTS.BL3` | 8,062 | Fonts, 1 plane |
| `panel.iff`, `scoreboa.iff`, `title` | | Score panel (4 planes), menu scoreboard (4), title picture (5) |
| `CORNSEL1/2.IFF` | 2,364 / 2,360 | Corner-kick selector |
| `mainleague`, `topleague.*`, `LMenu1-3.*` | | League screen and its translated strips. There is no `topleague.eng`; the English heading is already in `mainleague` |
| `TACT424/433/442/532.DAT` | 700 each | Formations, see below |
| `sounds` | 65,140 | 17 samples, see below |
| `backup.pic` | 20,144 | Alternate pitch tile sheet. The game never names it |
| `c/echo`, `c/wait` | | Workbench commands |

**TACTxxx.DAT**: 10 outfield players x 64 bytes, each 16 (x,y) word pairs. Slots 0-11 are where the player
should stand for each of 12 ball zones (3 columns x 4 rows, `column*4+row`); 12-15 are set-piece positions.
The last 60 bytes are never read. The second team uses the same file mirrored. See `gfx/tactics_*.png`.

**sounds**: long offset to a table (`$FE2E`). Table: word count, then long offsets. Each sample: period word,
length long, signed 8-bit data.

**Pitch**: 1280 x 1536 pixels. The playing area is 912 x 1392; pitch coordinate (0,0) is its top-left corner.

## The deleted copy of the game

149 blocks belong to no file. They all come from one deleted file, an earlier `kick-off` saved before the
Copylock wrapper was added. Only its first block (488 bytes) has been overwritten.

* The program in it is the same as the unpacked game: all 67,840 surviving bytes match.
* It is a complete Atari ST GEMDOS file, so the **relocation table** follows the program: 3,901 addresses. That is the
  author's own list of every address in the game, and `build.sh` checks our source against it.

Files in `data/disk/`: `layout.json` (blocks of each file), `slack.bin` (unused end of each file's last block),
`other_blocks.bin` (everything else), and the recovered copy with its table.

## League saves

These are not AmigaDOS files. The game has its own floppy driver (`src/game/amiga/floppy.s`), which encodes
and decodes MFM with the blitter and writes raw sectors to a data disk: up to 20 leagues, one per sector from sector 2.
Each is the longword `$FADEBADE`, a 16-byte name and 258 bytes of league data.

The game tells its own disk from a data disk by the checksum of sector 2, which on the original holds `RNC` filler.

## The rebuilt disk image does not start the game

`build/KickOff.adf` matches the original data, but an ADF cannot hold the protection track. Booted in FS-UAE it
gets as far as `kload` and `kick-off`; the Copylock wrapper then unpacks to garbage and the machine crashes on a
blank screen. To play the original, use `disk/KickOff.ipf`, which includes that track.
