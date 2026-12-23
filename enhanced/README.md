# Kick Off: the playable disk

`build.sh` makes `build/KickOff_enhanced.adf`, a standard bootable AmigaDOS (OFS) disk for WinUAE or a real floppy.

* The original start-up is kept: boot, `s/startup-sequence`, `kload`, `kick-off`.
* `kload` and `kick-off` are assembled from `original/src`. No Copylock wrapper, so no protection track is needed.
* The game is unchanged: `kick-off` is byte-identical to the unpacked original.
* `backup.pic` is left out, because the game never loads it.

Until the first change to the game, the source is shared with `original/`. After that, `enhanced/` gets its own copy.

Tested in FS-UAE (A500, 512K chip + 512K slow, AROS ROM): boot, menus, a match with goals, half time and full time,
play again, and the league table and team editor. Not tested: saving or loading a league, Commodore Kickstart ROMs,
other machines, real hardware.

**League saves write raw sectors.** Use a blank disk, never this one: they ignore the file system.
