# Algorithms

How the games calculate things: the methods, the numbers and why they work. What the parts are and how they connect is
in [SUBSYSTEMS.md](SUBSYSTEMS.md). Everything here is Kick Off unless it says Extra Time or enhanced.

Read from the code. Results given for flights, passes and random numbers were worked out by running the same
arithmetic outside the game.

| | |
|---|---|
| [Numbers](#numbers) | Fixed point, squared distances, square root, random numbers |
| [Directions](#directions) | Eight directions without trigonometry, choosing the best one |
| [The ball](#the-ball) | Flight, bounce, swerve, posts, boards, where it will cross the line |
| [Players](#players) | Moving, animation, cutting off the ball, meeting, tiring |
| [Kicks](#kicks) | Passes that arrive at the right speed, shots and their errors |
| [Goalkeeper](#goalkeeper) | Where to stand, when to dive, saving |
| [Referee](#referee) | Fouls and cards |
| [Drawing](#drawing) | Camera, scrolling, XOR, racing the beam, fading, unpacking |
| [League](#league) | Table, fixtures, matches nobody watches |
| [Sound and disk](#sound-and-disk) | Scripts, MFM |
| [Extra Time](#extra-time) | What it calculates differently |
| [Enhanced versions](#enhanced-versions) | What we calculate differently |

## Numbers

**16.16 fixed point.** Positions and ball speeds are longwords: whole pixels in the high word, 65,536ths in the low one.
Adding a speed to a position is one `ADD.L`, and code that only wants pixels reads the high word.

**Division by shifts.** Anything that fades does so by a power of two: `x -= x >> n`. Drag is n = 7, swerve 4, rolling
after a bounce 5, the camera 3.

**Squared distances.** `distance_sq` is dx² + dy², two `MULS`. Comparing squares gives the same answer as comparing
distances, so "within 60 pixels" is a compare with 3600. The real distance is needed only for passes and throws.

**Square root** (`isqrt`). Newton's method on integers, starting from 65,535:

```
repeat   next = (x + n / x) / 2
until    next differs from x by no more than 1
```

Each step is a `DIVU`, and the first steps only halve the guess, so a pass costs around ten divisions. That is
acceptable because it happens once a pass, not once a frame.

**Random numbers** (`random`, `rnd_seed`). A 48-bit shift register. Each call shifts it left one place and puts in one
new bit, bit 19 XOR bit 32. That is the polynomial x³³ + x²⁰ + 1, which is primitive, so the sequence repeats
only after 2³³ - 1 calls. A number from 0 to n - 1 is the first 16 bits modulo n.

* **One bit a call is a weakness.** The next number is twice the last one plus 0 or 1, modulo 65,536. So two numbers in a
  row are related: after a number below 20 out of 100, the next is below 20 30% of the time, not 20%.
* It always starts from the same seed. The scoreboard menus call it in a loop while they wait for the stick, so your
  timing decides what the match gets.

**Bell curves.** Where the author wanted "usually small, sometimes large" he added several random numbers. Wind
(`rnd_bell`) is five numbers from 0 to 399, minus 1000, times 100/65,536: up to 1.5 pixels a frame each way. Because the
numbers are related the spread is wider than five independent ones would give (317 instead of 258).

## Directions

**From a vector to one of eight directions** (`direction_to`), with no table and no arc tangent:

```
if 2 * |dx| < |dy|     up or down
else if 2 * |dy| < |dx|   left or right
else                       the diagonal
the signs of dx and dy choose which one
```

The borders are where one side is twice the other, 26.6 degrees from the axis instead of the exact 22.5, so diagonals
are a little narrower than the straight directions (37 degrees against 53).

**Sixteen half-directions** (`goal_direction_zone`). It also asks which eighth of the circle the point is in, cut along
the axes and the diagonals: the signs, and whether |dx| > |dy|. Direction and eighth together tell on which side of the direction the target lies.

* It gives `pl_half_heading`, which **stops flickering**: a player keeps his heading until the target has moved at least
  two half-directions. Otherwise he would swing between two directions on every frame when his target lies on a border.
* It indexes `direction_ranking`: for each of the 16, all eight directions from best to worst. "Best" is the direction
  itself, then the neighbour on the target's side, then the other neighbour, and so on, straight back last.

**Choosing a direction** (`rank_directions`, `scan_neighbours`, then `choose_pass`, `choose_dribble` and others). For each
of the eight directions the scan notes the nearest team mate and the nearest opponent. The choice then walks down the
ranking and takes the first direction that passes a test. So the computer weighs eight options with one pass over 22
players and a short loop, and always prefers progress towards the goal.

A pass needs a team mate that way who is nearer than any opponent that way, at the right distance:

| | Pixels |
|---|---|
| Pass in play | 70 or more |
| Throw-in, goalkeeper's throw | 40 to 300 |
| Kick-off | 20 to 200 |

A **dribble** needs a direction with no opponent within 400 pixels that does not lead off the pitch (`blocked_directions`).

## The ball

`ball_move`, once a frame. x is across the pitch, y along it, z up.

```
if swerving      vy += swerve;  swerve -= swerve / 16
gravity          vz -= 0.053
drag             v  += (air - v) / 128        air = wind above height 4, otherwise 0. Height: towards 0
move             z  += vz
below 0?         z and vz are turned round, vz *= 3/4, vx and vy lose 1/32, bounce sound by vz
                 x += vx, y += vy
```

* **Wind is moving air**, not a push: the ball's speed closes 1/128 of the gap to the wind's each frame. A still ball
  in the air is carried along, and a kick into the wind loses speed faster.
* **Drag gives a simple rule**: a ball loses 1 pixel a frame of speed for every 128 pixels it travels. Passes use this,
  below.

| Kick | Frames in the air | Highest | Lands after |
|---|---|---|---|
| Average shot | 58 | 21, under the bar at 28 | 357 pixels |
| Lob or clearance | 93 | 55 | 354 |

**Posts and bar** (`ball_hit_frame`, `ball_hit_bar`). `post_angles` has a sine and cosine for nine places across a round
post. Which one depends on the pixel where the ball meets it, so an off-centre hit goes off at another angle than a
square one. The two speeds are turned by that angle and halved. The second speed is worked out from the
first one's *new* value, so it is not quite a rotation.

**Boards and walls** (`ball_hit_boards`). A board takes half the speed and gives it to the height, so the ball hops, and
then pushes it back a little each frame. The side walls further out send it
back at a quarter of the speed; the end walls stop it.

**Out or not** (`ball_out_state`). Set when the ball crosses a line: 1 side, 2 end, 3 and 4 goals. Between the posts and
under the bar is a goal; after that only the net can stop it. If the sides have changed ends, 3 and 4 are swapped with
one `EOR` by 7.

**Where it will cross the goal line** (`ball_find_zone`). For the goalkeepers it notes three points: straight
ahead, and along both diagonals. A diagonal moves as far across as it does along, so each is one addition or
subtraction: x + distance to the line, x, x - distance.

**Zone** (`ball_zone`): column * 4 + row, from two divisions, 304 pixels a column and 348 a row. This one number moves both
teams, below.

## Players

**Moving.** `direction_vectors` holds x and y for each direction, 1000 long (707 for the diagonals). Position += vector *
speed. So a speed of 65.5 is one pixel a frame, and the good players at 225 run 3.4.

**Animation** (`pl_frame`, 8.8 fixed point). The counter goes up by twice the speed each frame, and `run_frames` turns its
high byte (0 to 37) into a picture. Faster men move their legs faster without any extra code. Counters for one-off
movements, such as a slide or a dive, stop at -1, which tells the state that it is over.

**Formation** (`run_to_formation_place`). Every outfield player has a place for each of the 12 zones the ball can be in, and
runs to the one for the present zone. That is the whole of the team's shape: ten table look-ups. The other team uses zone
11 - n and a table turned round (`tactic_mirror`).

**Cutting off the ball** (`run_at_ball`, `intercept_table`). A slow ball is chased straight. For a fast one the table takes
the direction to the ball (16 steps) and the ball's own direction (8) and gives the way to run: ahead of a ball that
crosses, straight at one that comes. No prediction is calculated, and a wrong guess is put right on the next frame.

**Two men, one ball** (`contest_ball`). When a player reaches an opponent who has the ball, two directions decide, both
relative to the opponent's heading: where the opponent is seen from the player, and which way the player runs. The 8 x
8 `contest_table` gives one of six outcomes. See [PLAY.md](PLAY.md#players-meeting).

**Tiring** (`team_update`). `teams_update` counts through 51 frames, and on his number a player loses speed / (80 *
stamina + 2000). One division a frame for the whole team. Speed lost to a knock comes back by 1 at the same moment.

**Which player you control** (`choose_controlled_player`): the rules are in
[CONTROLS.md](CONTROLS.md#which-player-you-control).

## Kicks

**A pass arrives at walking pace, however far it goes** (`pass_to_player`):

```
speed = 4 + distance / 131       pixels a frame, straight at the man
```

Drag costs 1 for every 128 pixels, so the ball gets there with about 4 left:

| Distance | Starts at | Arrives at | Frames |
|---|---|---|---|
| 100 | 4.8 | 4.0 | 23 |
| 200 | 5.5 | 3.9 | 43 |
| 400 | 7.1 | 3.9 | 75 |

There is no error in it. The receiver becomes the owner at once, for up to 100 frames, so that nobody else of his team
runs for the ball.

**A dribble** (`dribble`) is a small kick ahead at 9/8 of his speed + 30. The ball runs in front, slows down, and he
catches up with it. Nothing ties it to his feet, which is what makes Kick Off play as it does.

**A shot** (`shoot`) has a fixed speed, 7.6 pixels a frame, in one of the eight directions. The errors come from
accuracy:

```
sideways = (r1 - r2 + r3 - r4) * 4       r = 0 .. 109 - accuracy
height   = 108 + r1 - r2 + r3 - r4 + r5 - r6       r = 0 .. 100 - accuracy
```

| Accuracy | Usual angle error | Largest |
|---|---|---|
| 100 | 2 degrees | 7 |
| 60 | 11 | 28 |
| 20 | 17 | 44 |

Sums of random numbers make small errors common and large ones rare. The average height, 108, passes under the bar; a
poor player's shot can go over.

**A corner** (`corner_kick`) picks height and swerve from nine pairs in `corner_table`. For a corner from the other side the
kinds are swapped left and right, so the same stick position always bends the same way on the screen.

## Goalkeeper

`keeper_guard`, in [AI.md](AI.md#the-goalkeeper) with its effects. The calculations:

* **Standing**: of the three crossing points above he takes the one nearest the middle of the goal, limited to the
  posts.
* **Where a shot will cross**: x + (distance to the line) * vx / vy. It decides whether the ball is worth a dive at all. The
  same sum for *his* line gives how far he has to go, and that, up to 64 pixels, sets the speed of the dive.
* **High or low**: z + 16 * vz, the height in 16 frames without gravity. Above 18 he dives high.
* **Saving** (`keeper_save_roll`): two rolls against his accuracy. Beaten, the ball keeps going
  at half its speed; parried, it comes back at a quarter. Either way it gets a random change of direction, in proportion to
  its speed.

## Referee

`foul_check`: a slide that touches the ball first is never a foul. Otherwise he gives it with the referee's own chance.

`phase_judge_foul` keeps a **running total** for each player:

```
total += 1
if random(0 .. limit - 1) < total      a card, and total += "after a card"
else                                   a talking-to, and total += "after a let-off"
second card = sent off
```

So every foul makes the next one more dangerous, and one table row of four numbers gives a referee his character.

## Drawing

**Camera** (`camera_update`): the view moves 1/8 of the way to its target each frame, at most 16 pixels. That is fast
when far away and gentle when near. The limit is one tile, so at most one new row and one new column have to be drawn.

**A small buffer for a big pitch** (`scroll_sync`). The pitch layer is only 16 pixels larger than the window each way. Moving
sideways shifts the start address; up and down the buffer wraps round, and the copper switches to the top again on the
line where it does. New tiles always fall on the part that has just left the screen. Details:
[DISPLAY.md](DISPLAY.md#scrolling).

**XOR drawing** (`xor_blit`). A XOR B XOR B = A, so the second blit of the same picture removes it. No mask, no saved
background, half the memory. The price is wrong colours where two players overlap.

**Racing the beam** (`player_draw_xor`). There is only one buffer. Before he erases and redraws a player the routine waits
while the beam is within the 24 lines above him, so that it cannot catch him half drawn.

**Showing only what has changed** (`panel_update`). The panel keeps a copy of what it shows. If the real value differs, it
draws the old one again (XOR: it disappears) and then the new one.

**Taking turns** (`radar_player`): one dot in seven moves each frame. Nobody notices on a radar, and it costs a seventh.

**Fading** (`fade_to`): each of the red, green and blue parts of 16 colours moves one step towards its target, until all have
arrived. All colours need up to 15 steps, so a fade takes the time of the largest difference.

**Menus by colour**: a menu is printed in the background's own colour, then faded in by changing colour registers. No
drawing is ever seen.

**Unpacking pictures** (`iff_unpack`): ByteRun1. A length byte n from 0 to 127 means n + 1 bytes to copy; a negative one
means the next byte 1 - n times.

## League

**The table** (`league_sort`) is not sorted but counted: a team's place is the number of teams better than it. 56 compares
for eight teams, no swapping, and the rows stay where they are, so a team's row number never changes. Compared in
turn: points, played, won, lost, starting order. The last is always different, so there are no ties. Three points for a
win.

**Fixtures** (`fixtures`): a fixed list of 56 pairs, everybody at home to everybody. The pairs are starting orders, and
those are shuffled at the start of a league.

**Matches nobody watches** (`match_simulate`):

```
strength = sums over the ten outfield players; goalkeeper = 11 * his speed
some dozens of steps, each:
    two rolls of random(speed + stamina) for each side
    one side wins both?     21% chance of a shot; goal if random(speed) >= random(their goalkeeper)
    otherwise the same with aggression: 2% chance of a red card, which costs a tenth of the speed
```

Needing two wins in a row makes the better team's advantage larger than a single roll would. The number of steps has
a bug: see [PLAY.md](PLAY.md#original-bugs-found-here).

## Sound and disk

**Sound scripts** (`script_step_ch0`): a small language of numbers, read by the interrupt that Paula raises when it starts a
sample. Everything is prepared one sample ahead, so samples follow without a gap. See [AUDIO.md](AUDIO.md).

**The original's floppy driver** reads a whole track at any starting point, so the data can be out of step by 0 to 15 bits.
`mfm_find_sync` compares with the sync mark shifted all 16 ways (`sync_shifted_even`, `sync_shifted_odd`), and the blitter then
shifts the track into place. MFM itself, odd bits then even bits with clock bits between, is also done by the
blitter (`disk_mfm_decode_blit`). See [IO.md](IO.md#the-originals-floppy-driver).

## Extra Time

Only what differs. The effect on play, with numbers, is in [EXPANSIONS.md](EXPANSIONS.md).

| | Kick Off | Extra Time |
|---|---|---|
| Bounce and rolling | Fixed fractions | Shifts from `surface_ball`, by the pitch type. Shifts and not factors, so each kind costs the same time |
| Shot strength | Always 500 | `shot_power_table`, by how long after the touch FIRE was pressed |
| After touch | None | While `pl_no_touch` runs after the shot, the stick adds a little to the ball's speed each frame: sideways to bend it, up or down to lift it or keep it low (`player_shot_follow`, `after_touch_table`) |
| Passes | No error | An error from the new ball control skill (`pass_error`) |
| Tiring | Every 51 frames, by a division | Speed * (65,335 + 2 * stamina) / 65,536, each player once in 64, 128 or 256 frames (`tiring_mask`), longer for longer matches. Only while the clock runs, and never below 60 |
| Save | Two rolls against accuracy | Accuracy to reach it, ball control to hold it |
| Goalkeeper out of his goal | On his line, or running to the ball | Also stands on the line between ball and goal, and comes out from 160 pixels instead of 80 |
| Zones for the formation | 12, in files with room for 16 places | The same 12, in files with room for 20 |

## Enhanced versions

Why each was changed is in [ENHANCEMENTS.md](../../../ENHANCEMENTS.md).

**Changing player** (`control_shown`). Control passes on by the stick only when your man runs away from the ball:

```
turn = (direction to the ball - his heading) modulo 8
away = turn is 3, 4 or 5
```

The original leaves out the ball's position, so `turn` means nothing there. The switch is `feature_player_change`.

**Pitch colours** (`pitch_colours_set`, Extra Time). Three words for each surface from `grass_colours`, written over colours 4,
6 and 7 of the copper list at the start of each half.

**Memory.** Graphics and sound go into one block (`chip_heap`) with a pointer that only moves up, as in the original. The
small start-up files come as one pack (`START.DAT`), which waits at the end of the block, the part the game fills last. By
the time it is overwritten it has been used.

**Finding a file** (`load_file` in `files.s`): first in the packs in memory, by name, then on the disk. A read that
fails is tried again until the disk is there.
