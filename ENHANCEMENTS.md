# Enhancements

What the enhanced versions of Kick Off and Extra Time do that the originals do not. What is still to do is in
[TODO.md](TODO.md). Kept up to date with every change: see [the rules](BUILDING.md#keeping-the-documents-up-to-date).

## Both games

**You can switch it** in the ENHANCEMENTS menu, the last choice of the main menu:

* **New player change**: the stick hands you another player only when yours runs away from the ball. In 1989 it
  happened at odd moments, decided by a left-over number

**Always there:**

* Runs on any Amiga with enough memory, A500 to A4000, not only where one fixed address is free
* One bootable AmigaDOS disk
* Loads with Rob Northen's hardware loader; the operating system is switched off
* Leagues are saved as ordinary files, on the game's disk or any other AmigaDOS (OFS) disk
* A failed save says why
* Black screen while loading, instead of Workbench's colour
* Formations stay in memory: no disk access at kick-off
* The ENHANCEMENTS menu, in all five languages
* Fixed: a write into low memory when a player takes a loose ball

## Extra Time only

* **Pitch colours** (switch): artificial is bluish green, hard dry yellow, wet dark green, soggy muddy. In 1989 all
  looked like the normal one
* No disk swapping: the files it needs from the Kick Off disk are on its own

The switches are on when the game starts, and are forgotten when the Amiga is reset. With all of them off the match plays
as in 1989.

## All changes

Status: **Waiting** = on a branch, for Mark to test in WinUAE. **Done** = tested by Mark and merged to `main`.

| # | Enhancement | Status | Branch or merge |
|---|---|---|---|
| 9 | ENHANCEMENTS menu: features on or off | Waiting | `enhanced/features` |
| 8 | Extra Time: a colour for each kind of pitch | Waiting | `enhanced/features` |
| 7 | Changing player looks at the ball | Waiting | `enhanced/features` |
| 6 | Extra Time on one disk ([`extra-time/`](extra-time)) | Done 27 Dec 2026 | `284493b` |
| 5 | Leagues saved as AmigaDOS files | Done 24 Dec 2026 | `4b15e22` |
| 4 | Rob Northen's loader, system switched off | Done 24 Dec 2026 | `4b15e22` |
| 3 | Black screen while loading | Done 23 Dec 2026 | `92417fc` |
| 2 | Runs on any Amiga with enough memory | Done 23 Dec 2026 | `92417fc` |
| 1 | Playable AmigaDOS disk | Done 23 Dec 2026 | `c1b00b2` |

Only number 7 changes the match, and the menu can turn it off.

## 9. ENHANCEMENTS menu

A sixth choice in the main menu of both games. FIRE on a feature switches it and shows the menu again; EXIT goes back.

* Texts are in all five languages of each game.
* **To add a feature:** a word in `feature_flags`, one more in `FEATURES` and two texts (off, on), all in
  `src/game/data/features_data.s`, the texts' numbers in the tables of `text.s`, and a `tst.w feature_...` in the code.
* Code: `kick-off/enhanced/src/game/frontend/features.s`, shared by both games. `features_data.s` is each game's own.

## 8. A colour for each kind of pitch (Extra Time)

The original looks the same on all five surfaces. Three of the eight pitch colours are the grass; they now depend on the
surface. Lines, boards and shadows keep theirs. It works in single games, practice, and leagues, where the surface is
random.

* Code: `pitch_colours_set` and the table `grass_colours` at the end of `extra-time/enhanced/src/game/engine/scroll.s`.

## 7. Changing player looks at the ball

| Original | Now |
|---|---|
| Asks "is your player running away from the ball?" but never loads the ball's position. It compares with the pattern of the bar under the player, so the answer has nothing to do with the ball | Loads the ball's position first |
| Tests half of an address to see whether a player is on the screen. Right at the original's fixed address, wrong if the enhanced version's screen is in the first 64K of memory | Tests all of it. Not switchable |

Measured in a 68000 simulator, about two minutes of a match for each line, with a joystick that always pushes towards
the ball and never fires:

| | Not running away, but the test said change | Running away, but the test said keep | Changes made for the wrong reason |
|---|---|---|---|
| Kick Off, off | 199 of 1,209 frames | 60 of 66 | 11 |
| Kick Off, on | 0 of 1,497 | 0 of 29 | 0 |
| Extra Time, off | 303 of 857 | 39 of 43 | 23 |
| Extra Time, on | 0 of 1,406 | 0 of 91 | 0 |

The other rules are as they were: FIRE, or your player within 24 pixels of the ball, gives you the nearest one. So with
several of your players crowded round a loose ball it still changes quickly between them.

* Code: `control_shown` in `src/game/engine/kicks.s`, in both games.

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
* Code: `kick-off/enhanced/src/game/frontend/league.s` from `league_disk_init`; `check_disk` in `src/game/amiga/files.s`.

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
* DOSIO takes about a second to find a file, so the small files are packed together (`kick-off/enhanced/tools/pack_files.py`).
* The loader is changed in one place: it leaves the motor running, and the game stops it.
* Code: `kick-off/enhanced/src/game/amiga/startup.s`, `src/game/amiga/files.s`, `src/rnc/`.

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
