# Kick Off

Dino Dini / Anco, 1989, version 1.1.

| | |
|---|---|
| [`original/`](original) | The original game as source that assembles byte-identical, the disk's files, and the extracted graphics and sounds |
| [`original/docs/DISK.md`](original/docs/DISK.md) | The disk and its file formats, and the deleted file still on it |
| [`original/docs/GAME.md`](original/docs/GAME.md) | How the game was made and how it works |
| [`original/docs/SUBSYSTEMS.md`](original/docs/SUBSYSTEMS.md) | **The parts of the game** and how they connect |
| [`original/docs/ALGORITHMS.md`](original/docs/ALGORITHMS.md) | **How it calculates things**: ball, directions, passes, shots, goalkeepers, scrolling, league |
| [`original/docs/SOURCE.md`](original/docs/SOURCE.md) | **How to read the source**, and the [index](original/docs/INDEX.md) of every routine and data item |
| [`original/docs/CONTROLS.md`](original/docs/CONTROLS.md) | **How to play it**: joystick, FIRE, set pieces, keys and menus, and the code behind them |
| [`original/docs/PLAY.md`](original/docs/PLAY.md) | How a match is played: phases, player and goalkeeper states |
| [`original/docs/AI.md`](original/docs/AI.md) | How the computer plays: every decision, how often it is taken, and the weak points |
| [`original/docs/EXPANSIONS.md`](original/docs/EXPANSIONS.md) | Extra Time and the other expansion disks, and whether they work |
| [`original/docs/DISPLAY.md`](original/docs/DISPLAY.md) | Scrolling, players, panel, radar, text and menus |
| [`original/docs/AUDIO.md`](original/docs/AUDIO.md) | Samples, the sound scripts, and which event plays what |
| [`original/docs/IO.md`](original/docs/IO.md) | Joystick and keyboard hardware, files, floppy driver, interrupts |
| [`original/docs/DATA.md`](original/docs/DATA.md) | The records and tables: players, teams, ball, referees, team classes, league, menus |
| [`enhanced/`](enhanced) | The game started from a normal AmigaDOS disk, with leagues saved as files, for the A500 up to the A4000; [what has changed](../ENHANCEMENTS.md), [what is next](../TODO.md) |

```
kick-off/original/build.sh    # check everything against the original
kick-off/enhanced/build.sh    # -> kick-off/enhanced/build/KickOff_enhanced.adf, bootable
```

`original/disk/KickOff.ipf` is the original disk image and is the one to play. The ADF that `build.sh` makes is a
byte-for-byte check of the data: it lacks the protection track, so it does not start the game.

The Rob Northen Copylock protection on the original disk is out of scope and is not analysed.
