# Data structures

The records and tables the game keeps in memory. File formats are in [DISK.md](DISK.md); what the players and the
referee do with the data is in [PLAY.md](PLAY.md). Names are the labels in `src/`, listed in [INDEX.md](INDEX.md).
The fields have names too, in `src/structs.i`: `pl_` for a player, `tm_` for a team, `gb_` for the shared block.

How far to trust this: the layouts come from reading every instruction that uses them. The match-time fields were then
checked by running real matches in a 68000 simulator and logging each access to the player and team records.

## Conventions

* **Fixed point.** Positions and ball speeds are 16.16: the upper word is whole pixels. Code that needs only pixels reads
  the upper word directly.
* **Directions** are 0-7, clockwise from up: 0 up, 2 right, 4 down, 6 left. -1 = none.
* **Squared distances** are used everywhere instead of distances, so 3600 means 60 pixels.
* **Random numbers** are always `rnd_seed` (16 bits) modulo the range wanted.
* **Time** is in frames, 50 a second.
* **Registers in the match code:** A5 = the player, A0 = his team, A1 = the other team, A4 = another player.

## The pitch

912 x 1392 pixels, origin at the top left corner of the field of play.

| | Value |
|---|---|
| Centre | 456, 696 |
| Goal, between the posts | x 404 to 508, bar at height 28 |
| Penalty area | x 192 to 720, y below 216 or above 1176 |
| Penalty spots | 456, 140 and 456, 1252 |
| Zones (`ball_zone`) | 3 columns of 304 by 4 rows of 348: zone = column * 4 + row |

## Player, 370 bytes ($172)

22 in a row at `team_a.players`: team A's goalkeeper and ten outfield players, then team B's.

| Offset | Name | Size | Contents |
|---|---|---|---|
| `$00` | `pl_x` | long | x, 16.16 |
| `$04` | `pl_y` | long | y, 16.16 |
| `$08` | `pl_heading` | word | Direction he faces |
| `$0A` | `pl_speed` | word | Speed now. 0 = standing. Pixels a frame = speed / 65.5 |
| `$0C` | `pl_state` | word | State, see PLAY.md. 0 = not on the pitch |
| `$0E` | `pl_unused_0e` | word | Cleared at the start, never read |
| `$10` | `pl_frame` | word | Animation counter, 8.8. -1 = the animation has finished |
| `$12` | `pl_half_heading` | word | Direction to his target in 16 steps, kept to stop him flickering between two. -1 = none |
| `$14` | `pl_number` | word | Number, 0-10. 0 = goalkeeper. The panel shows this plus 1 |
| `$16` | `pl_ball_distance` | long | Distance to the ball, squared. Updated every frame |
| `$1C` | `pl_no_touch` | word | Frames before he may touch the ball again |
| `$1E` | `pl_hold` | word | Frames he stays the owner without touching the ball |
| `$20` | `pl_radar_x` | 2 words | His dot on the radar, x and y |
| `$24` | `pl_skill_speed` | long | **Speed** skill, 16.16. Falls as he tires or is hurt |
| `$28` | `pl_skill_accuracy` | word | **Accuracy** skill |
| `$2A` | `pl_skill_stamina` | word | **Stamina** skill |
| `$2C` | `pl_skill_aggression` | word | **Aggression** skill |
| `$30` | `pl_speed_lost` | word | Speed lost to a knock, given back 1 at a time |
| `$32` | `pl_times_tired` | word | Counts the times he has tired. Never read |
| `$34` | `pl_unused_34` | word | Cleared, never read |
| `$36` | `pl_name` | 16 bytes | Name, always `PLAYER n` |
| `$46` | `pl_place_x` | 12 x 2 words | Formation: where to stand for each ball zone |
| `$76` | `pl_our_kick_off_x` | 2 words | Formation: our kick-off |
| `$7A` | `pl_their_kick_off_x` | 2 words | Formation: their kick-off |
| `$7E` | `pl_our_goal_kick_x` | 2 words | Formation: our goal kick |
| `$82` | `pl_their_goal_kick_x` | 2 words | Formation: their goal kick |
| `$86` | `pl_line_up_x` | 2 words | Place in the line-up |
| `$8A` | `pl_target_x` | word | Depends on the state: x of a place to go to, a countdown, or 1 = this tackle has touched the ball |
| `$90` | `pl_target_y` | word | y of that place |
| `$94` | `pl_fouls` | word | Running total with the referee |
| `$96` | `pl_cards` | word | Cards: 1 = booked, 2 = sent off |
| `$98` | `pl_timer` | long or word | Depends on the state: how long he lies on the ground, or how far to keep from a free kick |
| `$9C` | `pl_action` | word | Goalkeeper's action. While it is not 0 it replaces the state |
| `$9E` | `pl_blit` | long | Last blit: where in the players layer. 0 = not drawn |
| `$A2` | `pl_blit_source` | long | Last blit: which image |
| `$A6` | `pl_blit_shift` | word | Last blit: shift |
| `$A8` |  | 202 bytes | **Never used** |

Offsets not listed are not used. The unused tail adds up to 4,444 bytes over 22 players. The ball, its shadow and the
two cursors have the same oversized blit records (200-210 bytes). A likely reason is that they once held the background
behind each sprite, on the Atari ST; the Amiga version draws with XOR and does not save it.

## Team, 56 bytes

`team_a` and `team_b`.

| Offset | Name | Size | Contents |
|---|---|---|---|
| `$00` | `tm_players` | long | First player |
| `$04` | `tm_owner` | long | Player who has the ball, or 0 |
| `$08` | `tm_end` | word | 0 = defends the top goal, 1 = defends the bottom one |
| `$0A` | `tm_nearest` | long | Outfield player nearest the ball |
| `$0E` | `tm_second_nearest` | long | Second nearest |
| `$12` | `tm_joystick` | long | Joystick, or 0 = the computer plays |
| `$16` | `tm_controlled` | long | Player under the joystick |
| `$1A` | `tm_bar` | long | Bar under that player: where it is drawn, or 0 |
| `$1E` | `tm_bar_left` | long | Bar: its 32 pixels |
| `$22` |  | word | Not used |
| `$24` | `tm_formation` | word | Formation that is loaded, -1 = none |
| `$26` | `tm_name` | 16 bytes | Name |
| `$36` | `tm_unused_36` | word | Cleared every frame, never read |

A joystick is two words: direction (-1 = centred), then fire (0, or -1 while pressed).

## Shared block

`game_block`, always in A6 in the front end. It is how the menus and the match engine talk to each other.

| Offset | Name | Contents |
|---|---|---|
| `$00` | | `engine_load`, `match_run`, `fatal_exit` |
| `$0C` | `frame_hook` | Called every frame with the match phase |
| `$10` | `players_layer` | Bitmap being drawn into |
| `$14` | `practice_mode` | 1 = one team, no whistle, no clock on the panel |
| `$16` | `team_a` | 56 bytes |
| `$4E` | `team_b` | 56 bytes |
| `$86` | `score_a`, `score_b` | |
| `$8A` | `joystick_a`, `joystick_b` | Longs, 0 = computer |
| `$92` | `formation_a`, `formation_b` | 0 = 4-2-4, 1 = 4-3-3, 2 = 4-4-2, 3 = 5-3-2 |
| `$96` | `colour_a`, `colour_b` | Shirts |
| `$9A` | `ends_swapped` | 0: team A attacks the top goal |
| `$9C` | `kick_off_team` | 0 = A, 1 = B |
| `$9E` | `match_clock` | Frames played, over both halves |
| `$A2` | `match_end_time` | The half ends here |
| `$A6` | `injury_time` | Added once, when the half would end |
| `$AA` | `clock_running` | |
| `$AC` | `match_over` | 1 leaves the match loop |
| `$AE` | `last_team`, `other_team` | Team that touched the ball last, and the other |
| `$B6` | `last_player` | Player who touched it last |
| `$BA` | `foul_flag` | A foul is being dealt with |
| `$BC` | `foul_x`, `foul_y` | |
| `$C0` | `fouled_team`, `fouling_team` | |
| `$C8` | `fouled_player`, `fouling_player` | |
| `$D0` | `player_palette` | 8 colours, 16 words reserved |
| `$F0` | `wind_x`, `wind_y` | 16.16, up to about 1.5 pixels a frame |
| `$F8` | `last_kicker` | The scorer, if it goes in |
| `$FC` | `practice_penalties` | |

## Ball

| Name | Contents |
|---|---|
| `ball_x`, `ball_y`, `ball_z` | 16.16. z = height |
| `ball_vx`, `ball_vy`, `ball_vz` | Pixels a frame, 16.16 |
| `ball_swerve` | Added to `ball_vy` every frame, fading by 1/16 |
| `ball_out_state` | 0 in play, 1 over a side line, 2 over a goal line, 3 goal for team A, 4 goal for team B |
| `ball_out_x`, `ball_out_y` | Where it went out |
| `ball_zone` | Zone 0-11 |
| `ball_direction`, `ball_speed_sq` | Worked out after each move |
| `ball_line_x1` to `ball_line_x3` | Where it would cross the nearer goal line on each diagonal and straight on, for the goalkeeper |

## Neighbours

`scan_neighbours` fills two pairs of tables around the player on the ball, one entry per direction: `near_team_distance`
and `near_team_player` for his own side, `near_other_distance` and the 8 longs after it for the opponents. An empty
direction has distance `$7FFFFFFF`. The passing decisions use nothing else.

## Referees

`referee_table`: 16 pointers. One is picked at random for each match.

| Name | Limit | After a card | After a let-off | Gives the foul |
|---|---|---|---|---|
| R.J. FERNANDEZ | 15 | +6 | +4 | 80% |
| F. ZAPPA | 20 | +20 | +10 | 85% |
| J. DANIELS | 5 | +3 | +0 | 30% |
| S. SCREECH | 1 | +0 | +0 | 40% |
| T. BLACKMAN | 20 | +10 | +0 | 90% |
| C. WINCHESTER | 5 | +3 | +3 | 10% |
| D. MORGAN | 10 | +5 | +2 | 70% |
| T. BOYLAN | 20 | +2 | +2 | 30% |
| N. RAJAH | 15 | +4 | +4 | 60% |
| A. ELSDON | 10 | +3 | +2 | 80% |
| J. MARTYN | 30 | +10 | +5 | 100% |
| M. TAYLOR | 17 | +2 | +1 | 75% |
| R. HARPER | 20 | +20 | +7 | 60% |
| E. BOYLAN | 1 | +0 | +0 | 100% |
| S. BAKER | 20 | +6 | +3 | 80% |
| A. DENT | 25 | +7 | +7 | 90% |

Each foul adds 1 to the player's total. It is a card if a random number below the limit is less than the total. So a low
limit is strict: S. Screech and E. Boylan book every foul they give.

## Team classes

`team_class_table`: 14 pointers to 11 players x 4 words: speed, accuracy, stamina, aggression. The averages of the ten
outfield players:

| Row | Class | Speed | Accuracy | Stamina | Aggression |
|---|---|---|---|---|---|
| 0 | practice | 130 | 100 | 100 | 0 |
| 1 | Sunday League | 124 | 20 | 17 | 25 |
| 2 | Youth League | 142 | 33 | 31 | 74 |
| 3 | Reserve League | 175 | 47 | 50 | 62 |
| 4 | National League | 190 | 66 | 74 | 33 |
| 5 | International | 223 | 86 | 69 | 28 |
| 6 | France | 186 | 41 | 52 | 21 |
| 7 | England | 194 | 56 | 61 | 23 |
| 8 | Italy | 194 | 60 | 70 | 25 |
| 9 | Argentina | 192 | 59 | 56 | 25 |
| 10 | West Germany | 202 | 51 | 41 | 88 |
| 11 | Holland | 193 | 86 | 70 | 2 |
| 12 | USSR | 243 | 50 | 24 | 4 |
| 13 | Brazil | 194 | 92 | 88 | 28 |

`team_make_stats` takes the row minus 6 in D0, and moves each number by up to 10 either way. All but speed are kept
within 0-100.

## League

`league_table`, 258 bytes, is exactly what a saved league holds.

| Offset | Contents |
|---|---|
| 0 | 8 rows of 16 bytes, one per country, always in the same order |
| 128 | 8 names of 16 bytes |
| 256 | Matches played, 0-56 |

A row, all words: 0 who plays (0 = computer, 3 = a person; 1 or 2 = joystick, for the match being played), 2 played,
4 won, 6 drawn, 8 lost, 10 points (3 for a win), 12 position, 14 starting order.

The starting order is shuffled when a league starts. It decides the fixtures, and the table when points, played, won and
lost are all equal. `fixtures` is 56 pairs of starting orders, home and away: 14 rounds of 4, each pair of teams twice.

## Menus

A menu, as `menu_select` reads it:

```
dc.w  number of headings - 1
  dc.w  column, row, style, text        for each heading. Column -1 = centred
dc.b  number of the last choice
  dc.b  column, row, text               for each choice
```

Columns are 12 pixels and rows 16. Texts are numbers in the current language, see below. The league screens use a list
of buttons instead (`button_select`): direction (0 = side by side, 1 = one above the other), number of the last, then x,
y, width, height and colour for each.

## Text

`text_tables`: five pointers (English, Dutch, French, German, Italian), each to 65 pointers to text. `get_text` turns a
number in A4 into the text in the chosen language.

`print_style` picks how it looks: the high byte is the size (0 = 6 pixels wide, drawn with XOR; 1 = 12 pixels; 2 = 12 by
32; 3 = Atari ST printer; 4 = into memory at A3), the low byte is shadow colour and colour.

## Sound scripts

See [AUDIO.md](AUDIO.md).
