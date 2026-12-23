# Kick Off: the enhanced version

`build.sh` makes `build/KickOff_enhanced.adf`, a bootable AmigaDOS (OFS) disk for WinUAE or a real floppy. The source
in `src/` is edited by hand; labels such as `sub_1b8a6` keep the address the routine has in the original.

The game plays as it did in 1989. What has changed is where it will run.

## Any Amiga with enough memory

| Original | Now |
|---|---|
| `kload` reserves 400,000 bytes at exactly `$1B000`, all chip memory | A normal relocatable program. AmigaDOS puts it wherever there is room |
| Code, graphics and sound in one block | Only graphics and sound need chip memory (295K). Code (67K) and stack (8K) go in fast memory if there is some |
| Audio interrupt vector written to `$70` | Goes through the vector base register, which can move on a 68010 or better |
| Assumes the old chipset and a PAL screen | Sets the AGA and ECS registers back, and asks ECS and AGA machines for PAL |
| Writes to the drive port to stop the motor | Asks `trackdisk.device`, so the system knows |
| Uses the blitter without telling the system, and checks "busy" the moment a blit starts | Waits for the system's blits to finish after each DOS call, and allows for the busy flag being late |
| Loads the formation at kick-off, and the league pictures when a league is opened | Read once at start-up from `RESIDENT.DAT` and kept in memory (72K, any memory; `amiga/files.s`) |
| Leaves Workbench's background colour on the screen until the loading picture appears | Black |
| Reads from a file that failed to open, which hangs AmigaDOS | The read fails instead |
| Floppy delays for league saves are CPU loops | Timed by the screen beam, the same on every CPU |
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

The enhanced version adds 72K for `RESIDENT.DAT`. If there is not that much to spare it keeps only the formations
(3K) and loads the league pictures from disk, as the original does.

Everything stays loaded all the time: both kits, all sounds and the menu picture. The original could have used less,
but it had no reason to: the target was a 512K machine with nothing else running.

## Tested

FS-UAE with the AROS ROM: A500 (512K chip + 512K slow), A600, A1200, A3000 and A4000/040, a match on each; league
save, disk swap and load on the A500. An earlier build also ran on the A500+, with fast memory, and on an NTSC A1200.

A build before `files.s` hung on Commodore Kickstart ROMs in WinUAE though it passed all of the above:

- **A500, before the title.** The game kept the blitter to itself, and Kickstart 1.3 decodes disk tracks with the
  blitter, so the first file never arrived. AROS uses the processor. Rule: never own the blitter during a DOS call.
- **A1200, at kick-off.** It stopped around the loading of the formation. The exact call was not found; the game no
  longer calls AmigaDOS after start-up at all.

The version with `files.s` works in WinUAE as an A500 and an A1200 (tested by Mark).

Not tested: real hardware, and a 512K machine with no expansion. AROS leaves too little
memory free there (the original fails on it too), but this version should need no more than the original did.

An NTSC machine with the original chipset is not supported: the game waits for a screen line that it does not have.

## League saves

Use a separate data disk. The game writes 512-byte slots straight to sectors 2-21, ignoring any file system, so do
not use a disk with files you want. It tells the game disk from a data disk by the checksum of sector 2, so
`build_disk.py` puts a signature there; without one, a blank data disk is taken for the game disk.
