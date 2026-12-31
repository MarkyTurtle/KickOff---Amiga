# Extra Time

The 1989 expansion for Kick Off: a new version of the whole game that borrows files from the Kick Off disk. What it
adds is in [EXPANSIONS.md](../kick-off/original/docs/EXPANSIONS.md).

| | |
|---|---|
| [`original/`](original) | Extra Time 2.2 as source that assembles byte-identical, and the files from its disk |
| [`enhanced/`](enhanced) | **On one disk**, no swapping. For the A500 up to the A4000 |

```
extra-time/original/build.sh    # check against the original
extra-time/enhanced/build.sh    # -> extra-time/enhanced/build/ExtraTime_enhanced.adf, bootable
```

## The source

`original/src/` is generated from `original/tools/annotations.txt` by Kick Off's tools (`../kick-off/original/tools`), as Kick
Off's is. The names were carried over by comparing the two programs; a routine with the same name does the same job in
both. Every routine, table and variable has a name and a comment: [INDEX.md](original/INDEX.md) lists them,
[SOURCE.md](../kick-off/original/docs/SOURCE.md) says how to read them. The records have a few more fields than Kick Off's
and some offsets moved: compare the two `src/structs.i`. The 4,240 addresses in the
source are exactly the author's own list.
The two disk checks are left as plain bytes and were not examined.

To see what the author changed, compare a file here with the same file in `../kick-off/original/src/game/`.

## The enhanced version

The changes made to Kick Off (see `../kick-off/enhanced/ENHANCEMENTS.md`) were merged into Extra Time's source:

* **One disk.** The six files that came from the Kick Off disk are on it: pitch map and tiles, panel, both player
  sheets, fonts. The prompts to change disks and the disk checks are gone, and so is the text INSERT KICK-OFF in the
  title picture.
* **Rob Northen's loader**, with the system switched off, and small files in packs.
* **Any Amiga with enough memory**, including AGA, instead of 400,000 bytes at one address.
* **Leagues are AmigaDOS files**, `NAME.LGX`, on the game's own disk or any OFS disk. They are 4 bytes longer than
  Kick Off's (`.LGE`), because the league level and ball control are saved too, so the two games cannot read each
  other's.

* **Switchable features**, in the ENHANCEMENTS menu: changing player looks at the ball, and each kind of pitch has its own
  colours. See [Features at a glance](../kick-off/enhanced/ENHANCEMENTS.md#features-at-a-glance).

Everything else is Extra Time as it was, its bugs included.

The start-up, file and disk code are not copied: `enhanced/build.sh` takes them from `../kick-off/enhanced/src` and
`../kick-off/enhanced/tools`. A change there changes both games.

## Tested

With the AROS ROM in FS-UAE: an A1200 (menus, options, a match, a league saved, and loaded after a restart) and an A500
with 512K chip and 512K slow memory (menus, a match, a league save). In a 68000 simulator: half a match on each of the
five pitches with shot power and after touch on. The game uses 292,310 bytes for graphics and sound, the same as Kick
Off.

Mark tested it in WinUAE on 27 December 2026: it works.
