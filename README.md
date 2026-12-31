# Kick Off - Amiga

Two disassembled Amiga games by Dino Dini / Anco, 1989, and enhanced versions of both.

| | |
|---|---|
| [`kick-off/`](kick-off) | **Kick Off** 1.1 |
| [`extra-time/`](extra-time) | **Extra Time** 2.2, its expansion |
| [`ENHANCEMENTS.md`](ENHANCEMENTS.md) | **What the enhanced versions add**, and [what is next](TODO.md) |
| [`BUILDING.md`](BUILDING.md) | How to build and check |

Each has two folders:

* `original/`: the game as source that assembles byte-identical
* `enhanced/`: a version that starts from a normal AmigaDOS disk and runs on the A500 up to the A4000

## Where to start

* [How to play](kick-off/original/docs/CONTROLS.md)
* [The parts of the game](kick-off/original/docs/SUBSYSTEMS.md) and how they connect
* [How it calculates things](kick-off/original/docs/ALGORITHMS.md): ball, passes, shots, goalkeepers, scrolling
* [What Extra Time adds](kick-off/original/docs/EXPANSIONS.md)
* [How to read the source](kick-off/original/docs/SOURCE.md)

## Building

```
kick-off/original/build.sh       # check against the original
kick-off/enhanced/build.sh       # -> KickOff_enhanced.adf
extra-time/original/build.sh
extra-time/enhanced/build.sh     # -> ExtraTime_enhanced.adf
```

Extra Time uses Kick Off's tools, start-up code and disk loader, so it needs the `kick-off` folder beside it.

The copy protection on the original disks is out of scope and is not analysed.
