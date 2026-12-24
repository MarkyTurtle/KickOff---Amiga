# Kick Off - Amiga

Two disassembled Amiga games by Dino Dini / Anco, 1989, and enhanced versions of both.

| | |
|---|---|
| [`kick-off/`](kick-off) | **Kick Off** 1.1 |
| [`extra-time/`](extra-time) | **Extra Time** 2.2, its expansion |
| [`BUILDING.md`](BUILDING.md) | How to build and check |

Each has two folders:

* `original/`: the game as source that assembles byte-identical
* `enhanced/`: a version that starts from a normal AmigaDOS disk and runs on the A500 up to the A4000

**Start with [how to play](kick-off/original/docs/CONTROLS.md), [how the game works](kick-off/original/docs/GAME.md) or
[what Extra Time adds](kick-off/original/docs/EXPANSIONS.md).** What is next is in the
[todo list](kick-off/enhanced/TODO.md).

```
kick-off/original/build.sh       # check against the original
kick-off/enhanced/build.sh       # -> KickOff_enhanced.adf
extra-time/original/build.sh
extra-time/enhanced/build.sh     # -> ExtraTime_enhanced.adf
```

Extra Time uses Kick Off's tools, start-up code and disk loader, so it needs the `kick-off` folder beside it.

The copy protection on the original disks is out of scope and is not analysed.
