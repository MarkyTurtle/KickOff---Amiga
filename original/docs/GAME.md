# How the game was made and how it works

Addresses are run-time addresses; the game loads at `$1B000`. Timings are from FS-UAE (cycle-exact A500, 512K chip +
512K slow, AROS ROM), not real hardware.

## How it was developed

* **Built with Atari ST tools.** The unpacked program starts with `$601A`, the header of an ST GEMDOS
  executable (text 68,300, data 0, BSS 174,080). `$601A` is also the 68000 instruction `BRA.S +$1A`, which
  jumps over the 28-byte header, so the file runs as it is when loaded at its assembled address.
* **It started on the ST.** Never-called debug routines still use the ST's operating system: `TRAP #1` (GEMDOS console and
  printer output) at `$1DFCE`, `$250CA` and `$25104`, and `TRAP #14` (XBIOS Vsync) at `$250E0`.
* **Hand-written assembler**, one flat absolute program.
* **Front end and match engine are separate modules.** They share a block at `$28D38` (register A6) that starts
  with pointers to the engine's load, run and exit routines. The Amiga layer (DOS calls, screen, keyboard) is a small
  group at `$26DF8-$27114`.
* **AmigaDOS stays alive.** The game calls `Forbid()` and uses `dos.library` for files. The system still
  acknowledges the keyboard while the game reads the raw key from the CIA.
* Left-over code includes an unreferenced test block that prints `HELLO THERE!!!` (`$1DB32`).

## The match loop (`$1D736`)

One pass per 50 Hz frame: scroll, ball, radar ball, joysticks, 22 players, clock and rules, name panel, keyboard.

| Stage | Average lines of 312 (two 30 s runs) |
|---|---|
| **22 players: AI, movement, drawing** | **158-171** |
| Ball physics and drawing | 11-14 |
| Scroll (after the wait) | 5 |
| Radar ball | 4 |
| Clock, rules, text | 3 |
| Everything else | 2-3 |

About 60-65% of each frame is used. 1-2% of frames overran and were shown twice. Practice mode, with 11 players,
needs 76 lines for the player stage: about 7 lines a player either way.

## Display

* Dual playfield, 3+3 planes (`BPLCON0 = $6600`), split by copper from the 4-plane panel.
* Pitch: 16x16 tiles, interleaved, hardware-scrolled in a wrapping buffer. Only the new row or column is drawn.
  The camera closes 1/8 of the gap to its target each frame, up to 16 pixels.
* Players and ball: **XOR blits into a single buffer**. Drawing the same image again erases it, so there are no
  masks and no saved background. `$1D864` waits until the beam is clear of a player before redrawing.
* The CPU waits for every blit to finish.

## Ball physics (`$1EF0A`)

16.16 fixed point: position, velocity and height. Each frame:

* gravity `$D84`; bounce keeps 3/4 of the vertical speed;
* drag moves the ball's speed 1/128 of the way towards the **wind** in the air, or towards zero on the ground;
* swerve is added sideways and fades by 1/16. It is set only by the corner-kick routine, which has five types;
* posts and bar reflect the ball by its angle of contact.

Wind is rolled per match (`$1B9BE`): five random numbers added for a bell curve, up to about 1.5 pixels a frame.

## Players

* 370 (`$172`) bytes each, with 44 states and two dispatch tables: controlled player and everyone else.
* Four skills, varied by +/-10 at random: **speed, accuracy, stamina, aggression**. Eight class rows at `$273D2`.
* Players tire: speed falls every 51 frames, more slowly with high stamina.
* The ball is not attached to a player's feet. A player who reaches it knocks it ahead in the direction of travel.
* A computer player on the ball finds the nearest player of each team in all 8 directions, then picks a pass,
  shot or dribble. Shots get four random errors, scaled by accuracy.
* 16 referees, each with four numbers: leniency, two increments for later fouls, and a percentage chance of
  giving a foul (table at `$2793A`).

Keys in a match: Q sound, P pause, X radar size, D radar on/off, C second effects channel at match events on/off (probably the crowd), Esc ends the half.

## Original bugs and oddities

(Two more, in the match code, are at the end of PLAY.md.)

* `kload` reads `$000DFF88` where `$DFF088` (`COPJMP1`) was clearly meant, so the blank screen starts a frame late at most.
* When a player takes a loose ball there is no previous owner, but `$24DFE` still writes to that player's record: address
  `$1E`, half of the TRAPV vector. The game never uses TRAPV, so a 68000 does not notice.
* The disk driver's delays (`$286E0`) are CPU loops, so they are too short on a faster processor.
* Closing a file writes straight to the drive-control register behind trackdisk.device (`$26E52`).

## Status

* Every address is confirmed (see DISK.md). About 700 routines, tables and variables are named; the rest are `sub_`,
  `loc_` or `dat_` plus the address, mostly steps inside a named routine.
* The records are described in [DATA.md](DATA.md), the match phases, player states and computer play in [PLAY.md](PLAY.md).
* Built at `$1C000`, the game was run in FS-UAE through the menus and into a match.
* Least explored: the text drawing details and the league screens' drawing.
