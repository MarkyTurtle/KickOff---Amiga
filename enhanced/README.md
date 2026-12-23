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
| Uses the blitter without telling the system, and checks "busy" the moment a blit starts | Claims the blitter, and allows for the busy flag being late |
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

Everything stays loaded all the time: both kits, all sounds and the menu picture. The original could have used less,
but it had no reason to: the target was a 512K machine with nothing else running.

## Tested

FS-UAE with the AROS ROM: A500 (512K chip + 512K slow, and with fast memory), A500+, A600, A1200 (with and without
fast memory, and NTSC), A3000 and A4000/040. A match on each; long matches on the A500, A600, A1200, A3000 and
A4000; league save, disk swap and load on the A500 and A3000, save on the A1200.

Not tested: Commodore Kickstart ROMs, real hardware, and a 512K machine with no expansion. AROS leaves too little
memory free there (the original fails on it too), but this version needs less than the original did.

An NTSC machine with the original chipset is not supported: the game waits for a screen line that it does not have.

## League saves

Use a separate data disk. The game writes 512-byte slots straight to sectors 2-21, ignoring any file system, so do
not use a disk with files you want. It tells the game disk from a data disk by the checksum of sector 2, so
`build_disk.py` puts a signature there; without one, a blank data disk is taken for the game disk.
