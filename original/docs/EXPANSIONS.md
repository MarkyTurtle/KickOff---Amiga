# Expansion disks

## Which there are

| Disk | For | |
|---|---|---|
| **Extra Time** (1989) | **This game** | Needs the original Kick Off |
| World Cup 90, Giants of Europe, Final Whistle, Return to Europe, Winning Tactics | Kick Off 2 | Nothing to do with this game |

Extra Time is said to add four playing surfaces, more formations and referees, after-touch, a shot power meter and
control over goal kicks. That is from reviews and articles; we have not seen the disk.

## How this game uses them: it does not

**There is nothing in version 1.1 that loads an expansion.** Checked in the original source:

* Every file name in the program is a file on its own disk.
* No menu offers it, and no text in the five languages mentions it. `INSERT DATA DISK` is about saving leagues.
* The only other disk it reads is the league disk, and that holds only league tables.

So Extra Time cannot be something you load from the menus, as later data disks were in Kick Off 2. New behaviour such
as after-touch also needs new program code, not just data. The likely design is that you **start the computer with the
Extra Time disk**, it runs its own changed version of the game, and asks for the original disk to prove you own it.
That is a conclusion, not something we have tested.

## Does the enhanced version change anything?

| | Original disk | Enhanced disk |
|---|---|---|
| Playing Extra Time | As always | **Do not expect it to work as the "original disk".** It is a different disk, without the original's layout and protection track |
| Loading Extra Time into the game | Not possible | Not possible either. The new loader took nothing away |
| League data disks | Raw sectors | Not readable. Leagues are now AmigaDOS files |
| Changed formation files (`TACTxxx.DAT`) copied to the game disk | Would be loaded at kick-off | Not seen. They are inside `START.DAT`; rebuild with `build.sh` |

**To play Extra Time, use the original disk.** Extra Time runs without any of our changes, and the enhanced version
runs without any of Extra Time's.

## Finding out more

An image of the Extra Time disk, best as an IPF, would settle how it starts and what it changes. Comparing its program
with this one would show each change.

Much of what it added could also be built into the enhanced version directly:

| | How | Effort |
|---|---|---|
| Playing surfaces | Gravity, bounce and drag are three numbers in `ball_move`. Another look needs other tiles | Low |
| Formations | More 640-byte tables | Low |
| Referees | More lines in `referee_table` | Low |
| After-touch | `ball_swerve` is there; only corners use it | Low |
| Shot power | `shoot` uses a fixed 500 | Low-medium: needs a way to show and control it |
| Goal kicks | Like the corner selector | Medium |
