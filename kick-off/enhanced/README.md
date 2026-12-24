# Kick Off: the enhanced version

`build.sh` makes `build/KickOff_enhanced.adf`, a bootable AmigaDOS (OFS) disk for WinUAE or a real floppy. The source
in `src/` is edited by hand; the names are the same as in `../original/src/`, and labels such as `loc_1ba90` keep the address from there.

The game plays as it did in 1989. What has changed is where it runs, how it loads and how leagues are saved.

* [ENHANCEMENTS.md](ENHANCEMENTS.md): what has changed, and why
* [TODO.md](TODO.md): what is next, what is not tested, known limits and ideas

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

With the AROS ROM in FS-UAE: a match on each of A500 (512K chip + 512K slow), A600, A1200, A3000 and A4000/040. Leagues on
the A500 and A1200: save, disk swap and load, on a disk with other files, on the game disk, with unformatted and FFS
disks, and with the league pictures not in memory. The disks' block checksums and free-block maps were checked too.

AROS does not behave like a Commodore ROM everywhere, so a change is only finished when it works in WinUAE with a real
Kickstart. TODO.md lists what is waiting for that.

## Files and disks

The game reads from DF0: only, so it cannot be run from a hard disk. Disks must be plain AmigaDOS (OFS), which is what
Kickstart 1.3 formats; DOSIO cannot use FFS disks, so the game
refuses them for leagues.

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
