# Reading the source

How the source of both games is arranged, what the names mean, and where to begin. It holds for Kick Off and for Extra
Time, and for the original and the enhanced version of each.

* [INDEX.md](INDEX.md) lists every routine and data item of Kick Off with what it does;
  [the same for Extra Time](../../../extra-time/original/INDEX.md).
* [SUBSYSTEMS.md](SUBSYSTEMS.md) shows the parts and how they connect, [ALGORITHMS.md](ALGORITHMS.md) how they calculate.
* [GAME.md](GAME.md), [PLAY.md](PLAY.md), [AI.md](AI.md), [CONTROLS.md](CONTROLS.md), [DISPLAY.md](DISPLAY.md),
  [AUDIO.md](AUDIO.md) and [IO.md](IO.md) explain how the parts work together, [DATA.md](DATA.md) the records.

## Where things are

| | |
|---|---|
| `src/main.s` | The whole program: it includes everything below, in the order of the original |
| `src/structs.i` | The fields of the records: player, team, joystick, league row, blit, and the block shared by menus and match |
| `src/hardware.i` | Hardware registers and library calls |
| `src/game/frontend/` | Menus, scoreboard, league |
| `src/game/engine/` | The match |
| `src/game/amiga/` | AmigaDOS, screens, keyboard, random numbers, floppy driver |
| `src/game/data/` | Tables, texts and variables |

## Names

| Looks like | Is |
|---|---|
| `player_tackle` | A routine or a data item. The comment above it says what it does, what it needs in which register, and what it returns |
| `loc_20474` | A step inside the routine above it. The number is its address in the original program |
| `pl_speed(a5)` | A field of a record: `pl_` player, `tm_` team, `js_` joystick, `gb_` shared block, `lr_` league row, `bl_` blit record, `st_` team strength |
| `bltsize(a2)`, `(custom+dmacon).l` | A hardware register |
| `_LVOOpen(a6)` | A library call |

At the end of each line stands the address of the instruction in the original program. After it can come what a number
means:

```
	move.w	#$c,pl_state(a5)                    	; 1ff02  state 12: player_tackle
	move.w	#$1e,match_phase                    	; 230ba  phase 30: phase_show_scorer
```

"Not used" at the start of a comment means that nothing calls the routine or reads the data. The author left several
behind: test routines, parts of the Atari ST version, older tables.

## Registers in the match

| Register | Holds |
|---|---|
| A5 | The player being updated |
| A0 | His team |
| A1 | The other team |
| A4 | Another player: an opponent, or the one who gets the pass |
| A6 | The list of eight directions, best first, while choosing where to pass or run |
| D0, D1 | x and y of a point, for `run_to`, `direction_to`, `distance_sq` and the drawing routines |
| D4 | A direction, from `direction_to` |

In the menus A6 is `game_block`, A2 the menu and A3 the joystick. In `floppy.s` and in the drawing routines A2 or A3 is
the base of the hardware registers.

## Where to begin

1. `game_init` and `main_menu` in `frontend/menus.s`: the start, and what each menu choice does.
2. `play_match` in `frontend/scoreboard.s`: toss, formations, two halves.
3. `match_run` and `match_frame` in `engine/match.s`: one frame of a match, a dozen calls. Everything else hangs from here.
4. `team_update` in `engine/teams.s`, then `state_table_other` and `state_table_controlled` in `engine/players.s`: one
   routine for each thing a player can be doing.
5. `rules_update` in `engine/rules.s` and its `rule_table`: one routine for each phase of the match.

## Changing it

* **Original**: names and comments are in `tools/annotations.txt`, one per line: `name 1fdd4 player_play`,
  `note 1fdd4 what it does`. Then run `generate.sh`, which writes `src/` and `INDEX.md`, and `build.sh`, which checks
  that the program is still byte-identical. Do not edit `src/` there.
* **Enhanced**: edit `src/` directly, `structs.i` and `hardware.i` too.
* `python3 kick-off/original/tools/index.py <directory>` reports routines and data without a comment. The checks on GitHub
  run it for all four versions.
