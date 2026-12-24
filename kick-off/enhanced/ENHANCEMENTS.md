# Enhancements

What the enhanced version changes, and why, newest first. What is still to do is in [TODO.md](TODO.md).

Status: **Waiting** = on a branch, for Mark to test in WinUAE. **Done** = tested by Mark and merged to `main`.

| # | Enhancement | Status | Branch or merge |
|---|---|---|---|
| 6 | Extra Time on one disk ([`extra-time/`](../../extra-time)) | Waiting | `extra-time` |
| 5 | Leagues saved as AmigaDOS files | Done 24 Dec 2026 | `4b15e22` |
| 4 | Rob Northen's loader, system switched off | Done 24 Dec 2026 | `4b15e22` |
| 3 | Black screen while loading | Done 23 Dec 2026 | `92417fc` |
| 2 | Runs on any Amiga with enough memory | Done 23 Dec 2026 | `92417fc` |
| 1 | Playable AmigaDOS disk | Done 23 Dec 2026 | `c1b00b2` |

The game plays as it did in 1989: nothing here changes the match.

## 5. Leagues saved as AmigaDOS files

| | Original | Now |
|---|---|---|
| Format | Raw sectors 2-21 of a data disk, ignoring any file system | A 278-byte file, `NAME.LGE`, with the same contents |
| Disk | One used for nothing else | Any OFS disk, other files are safe. The game's own disk works too (drawer `LEAGUES`) |
| Errors | "Save failed" | Also says why: no disk, write protected, full, not AmigaDOS, or FFS |
| Asks for the game disk back | Always | Only when short of memory |

* The name was the author's idea: an unused string in the game reads `A:\*.LGE`, left from a version that saved files.
* **Cost:** leagues saved to raw sectors by the original cannot be read.
* DOSIO reports success on an FFS disk but writes a file AmigaDOS cannot read, so the game looks at the disk first.
* Code: `src/game/frontend/league.s` from `league_disk_init`; `check_disk` in `src/game/amiga/files.s`.

## 4. Rob Northen's loader, system switched off

| | Original | Now |
|---|---|---|
| Loading | AmigaDOS, alive underneath the game | DOSIO, straight from the hardware |
| Operating system | Interrupts and tasks still there in the menus | Only starts the program, then switched off for good |
| Keyboard | Answered by the system | Own interrupt (`keyboard_irq` in `startup.s`) |
| Formations | Loaded at kick-off | Read at start-up and kept (3K) |
| League pictures | Loaded when a league is opened | Read at start-up and kept if there is room (70K) |
| A file that cannot be read | Usually not checked | Tries again |

* **Why:** no Kickstart code runs during the game, so differences between Kickstarts can no longer hang it.
* **Cost:** start-up takes about 30 seconds on an emulated A1200 (22 with AmigaDOS), and the game cannot run from a hard
  disk.
* DOSIO takes about a second to find a file, so the small files are packed together (`tools/pack_files.py`).
* The loader is changed in one place: it leaves the motor running, and the game stops it.
* Code: `src/game/amiga/startup.s`, `src/game/amiga/files.s`, `src/rnc/`.

## 3. Black screen while loading

Workbench's background colour stayed on the screen from the start of the program until the loading picture appeared. A
three-instruction copper list now keeps it black (`black_copper` in `startup.s`).

## 2. Runs on any Amiga with enough memory

| Original | Now |
|---|---|
| Needs 400,000 bytes at exactly `$1B000`, all chip memory. An A1200 does not have that address free | A normal relocatable program, wherever there is room. Only graphics, sound and the disk buffer need chip memory |
| Audio interrupt vector written to `$70` | Goes through the vector base register, which can move on a 68010 or better |
| Assumes the old chipset and a PAL screen | Sets the AGA and ECS registers back, and asks ECS and AGA machines for PAL |
| Checks "busy" the moment a blit starts | Allows for the busy flag being late |
| Disk driver timed by CPU loops, too short on a fast processor | Replaced: see 4 |
| Writes to address `$1E` when a player takes a loose ball | Fixed (`win_loose_ball` in `animate.s`). Harmless on a 68000, fatal where low memory is protected |

Two hangs that Mark found in WinUAE, and that testing with the AROS ROM had not shown:

* **A500, blue screen before the title.** An early version kept the blitter to itself. Kickstart 1.3 decodes disk tracks
  with the blitter, so the first file never arrived. AROS uses the processor.
* **A1200, black pitch at kick-off.** It stopped around the loading of the formation. The exact call was never found; the
  formations were moved to start-up, and that cured it.

## 1. Playable AmigaDOS disk

The original disk needs its protection track to start, so a disk rebuilt from its files does not. The enhanced version
is a standard bootable AmigaDOS disk, built from source by `build.sh`.
