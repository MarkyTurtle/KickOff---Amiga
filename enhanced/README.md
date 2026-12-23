# Kick Off: the enhanced version

`build.sh` makes `build/KickOff_enhanced.adf`, a bootable AmigaDOS (OFS) disk for WinUAE or a real floppy. The source
in `src/` is edited by hand; labels such as `sub_1b8a6` keep the address the routine has in the original.

The game plays as it did in 1989. What has changed is where it will run.

## Any Amiga with enough memory

| Original | Now |
|---|---|
| `kload` reserves 400,000 bytes at exactly `$1B000`, all chip memory | A normal relocatable program. AmigaDOS puts it wherever there is room |
| Code, graphics and sound in one block | Only graphics, sound and the disk buffer need chip memory (315K). Code and the rest (76K) go in fast memory if there is some |
| Audio interrupt vector written to `$70` | Goes through the vector base register, which can move on a 68010 or better |
| Assumes the old chipset and a PAL screen | Sets the AGA and ECS registers back, and asks ECS and AGA machines for PAL |
| AmigaDOS stays alive underneath and does the loading | AmigaDOS only starts the program, which then switches the system off for good (`amiga/startup.s`). Files are loaded by Rob Northen's DOSIO, from the hardware (`amiga/files.s`, `rnc/`) |
| Relies on the system to answer the keyboard | Has its own keyboard interrupt |
| Checks "busy" the moment a blit starts | Allows for the busy flag being late |
| Loads the formation at kick-off, and the league pictures when a league is opened | Read once at start-up and kept in memory (3K, and 70K if there is room, of any memory) |
| Leaves Workbench's background colour on the screen until the loading picture appears | Black |
| Loads files without checking for errors | Tries again until the file is read |
| Leagues saved to raw sectors, with a disk driver timed by CPU loops | Leagues saved as AmigaDOS files, timed by a CIA timer |
| Writes to address `$1E` when a player takes a loose ball | Fixed (`animate.s`, `loc_24dfa`). Harmless on a 68000, fatal where low memory is protected |

## Where the memory goes

| | Bytes |
|---|---|
| Program: code, text in five languages, tables | 68,328 |
| Sound samples | 65,140 |
| Player and ball sheets (two, 320 x 256 x 3 planes) | 61,440 |
| Match screen: players layer, plus 10,000 spare after it | 42,256 |
| Menu scoreboard picture | 32,032 |
| Match screen: scrolling pitch layer | 31,264 |
| Pitch tiles | 23,040 |
| Teams, fonts, corner selector, pitch map, panel, table | 37,134 |
| **Total used** | **360,634** |
| Reserved by the original | 400,000 |

The enhanced version adds a disk buffer (19,712, chip), stack and formations (8,020), and 69,542 for the league
pictures. If there is no room for those they load from disk when they are shown, as in the original.

Everything stays loaded all the time: both kits, all sounds and the menu picture. The original could have used less,
but it had no reason to: the target was a 512K machine with nothing else running.

## Tested

FS-UAE with the AROS ROM: a match on each of A500 (512K chip + 512K slow), A600, A1200, A3000 and A4000/040. Leagues on the
A500 and A1200: save, disk swap and load, a disk with other files on it, the game disk, unformatted and FFS disks, and with
the league pictures not in memory; the disks'
block checksums and free-block maps were checked afterwards.

Not tested yet: this loader on Commodore Kickstart ROMs (the version before it, which still used AmigaDOS, works in
WinUAE as an A500 and an A1200), real hardware, and a 512K machine with no expansion.

Two lessons from the versions that used AmigaDOS: Kickstart 1.3 decodes disk tracks with the blitter, so a program that
owns the blitter during a DOS call hangs; and AROS does not, so testing on AROS alone does not show it.

An NTSC machine with the original chipset is not supported: the game waits for a screen line that it does not have.

## Files and disks

The game reads from DF0: only, so it cannot be run from a hard disk. Disks must be plain AmigaDOS (OFS), which is what
Kickstart 1.3 formats; DOSIO cannot use FFS disks, so the game refuses
them for leagues.

DOSIO takes about a second to find a file, so `tools/pack_files.py` puts the small start-up files in `START.DAT` and the
league pictures in `LEAGUE.DAT`. The separate league pictures are on the disk too, for machines short of memory.
Start-up takes about 30 seconds on an A1200 (AmigaDOS: 22).

`src/rnc/dosio.s` and `diskio.s` are Copyright (c) 1988-92 Rob Northen Computing, taken from Mark's Batman project. One
change: `dosio` leaves the motor running when it returns, and the game stops it.

## League saves

A league is a 278-byte file, `NAME.LGE`, and any AmigaDOS (OFS) disk will do, including one with other files on it.
They go in the root, or in the drawer `LEAGUES` on the game's own disk, so a second disk is not needed. The game knows
its own disk by a signature that `build_disk.py` puts in block 2. The first 20 leagues on a disk are listed.

The contents are what the original wrote to raw sectors 2-21 of a data disk. Leagues saved that way cannot be read.
