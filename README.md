# Kick Off - Amiga

Dino Dini / Anco, 1989, version 1.1: a disassembly of the original Amiga disk.

| | |
|---|---|
| [`original/`](original) | The original game as source that assembles byte-identical, the disk's files, and the extracted graphics and sounds |
| [`original/docs/DISK.md`](original/docs/DISK.md) | The disk and its file formats, and the deleted file still on it |
| [`original/docs/GAME.md`](original/docs/GAME.md) | How the game was made and how it works |
| [`enhanced/TODO.md`](enhanced/TODO.md) | Ideas for an enhanced version (not started) |
| [`BUILDING.md`](BUILDING.md) | How to build and check |

```
original/build.sh
```

`original/disk/KickOff.ipf` is the original disk image and is the one to play. The ADF that `build.sh` makes is a
byte-for-byte check of the data: it lacks the protection track, so it does not start the game.

The Rob Northen Copylock protection on the original disk is out of scope and is not analysed.
