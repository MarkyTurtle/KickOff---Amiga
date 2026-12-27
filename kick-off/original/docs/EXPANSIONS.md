# Expansion disks

| Disk | For |
|---|---|
| **Extra Time** (1989) | **This game**. Needs the original Kick Off disk |
| World Cup 90, Giants of Europe, Final Whistle, Return to Europe, Winning Tactics | Kick Off 2. Nothing to do with this game |

This document describes Extra Time, version 2.2 of 20 November 1989, from Mark's disk. Its program was compared with
Kick Off 1.1 routine by routine. What it changes is read from the code; it has not been played here.

## How it works

It is not a data disk that the game loads. **It is a new version of the whole game that borrows files from the old
disk.**

1. Start the computer from the Extra Time disk. It loads its own program (76,124 bytes; Kick Off is 68,328).
2. The title picture says INSERT KICK-OFF AND PRESS ANY KEY.
3. With the Kick Off disk in, it reads the pitch, players, panel, fonts and corner pictures, and checks the disk.
4. INSERT EXTRA TIME AND PRESS ANY KEY. Everything else comes from the Extra Time disk.

Kick Off itself knows nothing about Extra Time: it has no menu, file name or text for it.

**There is now a version on one disk that needs no swapping: [`extra-time/`](../../../extra-time).**

## Does it work with the enhanced Kick Off?

| | |
|---|---|
| Extra Time with the **original** Kick Off disk | Not affected by anything we changed |
| Extra Time with the **enhanced** disk in step 3 | **No.** It looks for `PITCH.DAT`, `PANEL.IFF`, `FONTS.BL3` and `CORNSEL1/2.IFF`, which are now inside `START.DAT`, and the enhanced disk does not have what it checks for |
| The enhanced version loading Extra Time | No, and neither could the original |

Extra Time also has the original's limits: 400,000 bytes at `$1B000`, so not an A1200, and raw league disks.

## What is new

### Options menu

| | Choices | Default |
|---|---|---|
| Match length | As before | 2 x 5 |
| Wind | Off, light, medium, strong, crazy (0, 200, 300, 500, 1200; Kick Off uses 100). A league always uses 200 | Off |
| Pitch type | Normal, artificial, hard, wet, soggy, random | Normal |
| League level | International, National, Reserve: speed of all players in a league match +40, 0, -40 | International |
| Ball control | Normal, shot power, after touch, both | **Normal** |

Conditions are shown on the scoreboard before a match. In a league the surface is random for each match.

### Surfaces

Two numbers for the ball and two for the players:

| | Bounce keeps | Rolling ball loses, each frame | Speed | Stamina |
|---|---|---|---|---|
| Normal (as Kick Off) | 3/4 | 1/32 | | |
| Artificial | 63/64 | 1/256 | | -5 |
| Hard | 15/16 | 1/128 | +10 | |
| Wet | 3/4 | 1/64 | -10 | |
| Soggy | 1/2 | 1/4 | -10 | -5 |

**The pitch looks the same on every surface.** The surface is only read for these four numbers. The pitch colours come
from `FBGRAPH4.IFF`, once, at start-up, and nothing changes them for the match.

### Shot power

The strength of a shot depends on how soon after touching the ball you press FIRE: 600 at once, falling through 440
after 0.1 seconds to 50 at the end of the 0.3 seconds. Kick Off always uses 500. Chips work much the same way. The bar
under your player shows what is left.

### After touch

After a shot, for as long as the 0.3 seconds last, the stick bends the ball. It counts from the direction of the shot:

| Stick | |
|---|---|
| Sideways | Bends that way |
| The way the ball goes | Keeps it down |
| Back | Lifts it |
| Diagonal | Both |

The amounts are two small tables. The player is in a new state (44) meanwhile.

### Other controls

* **FIRE has to be let go** before the next trap, slide or header. In Kick Off holding it repeats them.
* **Goalkeeper:** FIRE makes him kick or throw at once, and the stick then steers the goal kick or long kick.
* A shot needs the ball within 16 pixels. In Kick Off you can shoot a ball that has run further away.

### Formations and referees

* Four more formations: **Blitz, Lockout, Falcon and Criscros**. Every formation has 20 positions for each player
  instead of 16. Falcon's file is called `WINGPLAY.TAC`. The four new files and
  4-3-3 end with a line of advice that the game never shows, such as "To be used with caution" for Blitz.
* 32 referees instead of 16. A. N. Indi and V. Jones **send off for the first booking**.
* A side that is already five men short gets no more red cards.

### Computer players and goalkeepers

* A new skill, ball control. **Passes can now go wrong**: Kick Off's are always perfect.
* The classes were set again. Most are faster and closer together.
* Goalkeepers reach 12 pixels instead of 8, come out for a ball at 160 instead of 80, and react to a ball right in
  front of them whatever its direction. They parry and are beaten differently.
* A goalkeeper throws only to a team mate with no opponent within 120 pixels. After collecting the ball three times in
  a row he has to get rid of it.
* The rest of how the computer decides ([AI.md](AI.md)) is the same.

### Languages

Spanish replaces Dutch, and Spain replaces Holland in the league.

## Bugs of the original in Extra Time

| | |
|---|---|
| Write to address `$1E` when taking a loose ball | **Fixed**: it was the wrong register. It should have written to the player who takes the ball. The enhanced version skips the write when nobody had the ball |
| Changing player: the direction test uses left-over values | **Still there** |
| Simulated league matches: wrong random number | Still there |

## What the enhanced version could use

The exact numbers and code are now known, so these no longer have to be invented:

| | Effort | |
|---|---|---|
| Surfaces | Low | Three numbers replaced by a table |
| Wind options | Low | One number |
| FIRE must be let go | Low | |
| After touch and shot power | Low-medium | One new state, three tables, the bar |
| Options menu and conditions screen | Low-medium | |
| Goal kick and goalkeeper control | Low-medium | |
| More formations and referees | Medium | The records grow by 8 bytes a player, so every offset after them moves |
| Passing errors and the new classes | Medium | A new skill. Changes the balance most |

All as options, so that Kick Off still plays as it did.

## Where this comes from

The program on the disk is packed. As on the Kick Off disk, a deleted copy that is not packed was still there, with
the author's table of addresses; only its first 488 bytes had been overwritten. Those were taken from the running
game, which is otherwise the same as the copy.
