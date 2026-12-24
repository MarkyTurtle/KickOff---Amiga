# How a match is played

The three state machines behind a match, and how the computer decides. The records are in [DATA.md](DATA.md); the ball,
the display and the timing are in [GAME.md](GAME.md).

Read from the code, then checked by logging every change of state in simulated matches. All of them took place as
described except those marked *not seen*.

## One frame

1. The camera moves, then the ball.
2. Each player runs his state: it decides where to go or what to do, and draws him. Team A first.
3. The clock and the match phase. The phase changes the states of all the players at once when play stops or starts.

So a player's state says what he is doing, and the match phase says what everybody is waiting for.

## Match phases

`match_phase` indexes `rule_table`, 36 entries.

| | Phase | What happens |
|---|---|---|
| 0 | `phase_play` | Ball in play. Looks for a foul, a goal or the ball going out |
| 1 | `phase_wait_still` | Until everyone has stopped |
| 2 | `phase_kick_off` | 15 frames later the nearest player takes the kick-off |
| 3 | `phase_throw_in` | Until the ball is in play again |
| 4 | `phase_corner` | Until the corner is taken |
| 5 | `phase_goal_kick` | Until the ball moves |
| 6 | `phase_foul` | Foul without a card: a pause, then the ball is put down |
| 7 | `phase_free_kick_ready` | Until the fouled player is up. In the penalty area it becomes a penalty |
| 8 | `phase_free_kick` | Until it is taken. The time since the foul is added to injury time |
| 9 | `phase_goal_scored` | A pause, ball to the centre |
| 10 | `phase_walk_on` | The teams come out, the camera follows |
| 11 | `phase_line_up` | Goes to the kick-off positions |
| 12, 13, 14 | `phase_final_whistle`, `phase_walk_off`, `phase_end` | End of the half |
| 15, 19, 17 | `phase_red_card`, `phase_sent_off_wait`, `phase_sent_off` | Red card, then he walks off |
| 16, 18 | `phase_yellow_card`, `phase_booked` | Yellow card |
| 20 | `phase_judge_foul` | Foul given: chooses 6, 15 or 16 |
| 21 | `phase_give_throw_in` | Gives everyone his part, then 3 |
| 22, 23 | `phase_goal_a`, `phase_goal_b` | Scores, then 30 |
| 24, 25 | `phase_give_goal_kick`, `phase_give_corner` | Then 5 or 4 |
| 26-29 | | Not used |
| 30 | `phase_show_scorer` | Then 9 |
| 33, 31, 34 | `phase_give_penalty`, `phase_penalty_wait`, `phase_penalty_kick` | Penalty in a match (*not seen*) |
| 32, 34, 35 | `phase_penalty_ready`, `phase_penalty_kick`, `phase_penalty_result` | Penalty practice, five times |

Phases 20 to 25 last no time: they set things up and move on in the same frame.

```
free kick   0 -> 20 -> 6 -> 7 -> 8 -> 0
yellow      0 -> 20 -> 16 -> 18 -> 7 -> 8 -> 0
red         0 -> 20 -> 15 -> 19 -> 17 -> 7 -> 8 -> 0
goal        0 -> 23 -> 30 -> 9 -> 1 -> 2 -> 0
half        10 -> 11 -> 1 -> 2 -> 0 ... 12 -> 13 -> 14
```

## Outfield players

`state_table_other` for the computer, `state_table_controlled` for the player under the joystick. They differ in states
1, 10, 11, 12, 13 and 25.

| | State | |
|---|---|---|
| 0 | `player_absent` | Sent off, or practice |
| 1 | `player_play`, `joystick_play` | Open play |
| 2, 3 | `player_our_kick_off`, `player_their_kick_off` | To his place |
| 4 | `player_walk_off` | Towards the tunnel |
| 5, 6 | `player_our_throw_far`, `player_their_throw_far` | Throw-in, away from the ball: formation place |
| 7, 8 | `player_our_throw_near`, `player_their_throw_near` | Throw-in, near the ball: ours 84-96 away, theirs 120-144 |
| 9, 10 | `player_fetch_throw_in`, `throw_in_state` | The thrower |
| 11 | `player_to_play`, `joystick_trap` | Ball trapped, FIRE held |
| 12 | `player_tackle` | Sliding |
| 13 | `player_header` | Jumping |
| 14, 15 | `player_fall`, `player_get_up` | |
| 16, 17 | `player_our_goal_kick`, `player_their_goal_kick` | Also while the goalkeeper holds the ball |
| 18-20, 37-39 | | Not used. Stops the program |
| 21, 22 | `player_our_corner`, `player_their_corner` | |
| 23 | `player_corner_run` | The corner taker |
| 24, 25 | `player_corner_kick`, `player_corner_aim` | Computer, joystick |
| 26, 27 | `player_our_free_kick`, `player_their_free_kick` | Ours 60-72 from the ball, theirs 120-144 |
| 28 | `player_free_kick_run` | The taker |
| 29, 30 | `player_threw`, `player_kicked` | Until someone else touches it, or for 15 frames |
| 31, 32 | `player_kick_off`, `player_wait_touch` | Kick-off and free kick |
| 33 | `player_line_up` | Coming out of the tunnel |
| 34 | `player_booked` | Flashing |
| 35, 36 | `player_celebrate_jump`, `player_celebrate_run` | The scorer |
| 40 | `player_return_to_pitch` | Was off the pitch when a free kick was given |
| 41, 42 | `player_penalty_wait`, `player_penalty_run` | The penalty taker |
| 43 | `player_leave_area` | Penalty: everybody else (*not seen*) |

## Goalkeepers

`keeper_state_table`. The action in `$9C`, if there is one, replaces the state. States 2-6, 16, 21, 22, 26, 27 and 33 are
the outfield ones, 17 is standing still.

| | | |
|---|---|---|
| 1 | `keeper_guard` | Watching the ball |
| 16, 53, 18 | `keeper_goal_kick`, `keeper_place_ball`, `keeper_goal_kick_run` | Goal kick |
| 44, 20, 19 | `keeper_hold_ball`, `keeper_carry_ball`, `keeper_thrown` | Holds it, brings it out, throws or kicks |
| 37, 38, 39 | `keeper_jump`, `keeper_land`, `keeper_land_ball` | Straight up |
| 45, 47 | `keeper_dive_low`, `keeper_dive_low_ball` | |
| 48, 49 | `keeper_dive_high`, `keeper_dive_high_ball` | |
| 46, 50 | `keeper_lie`, `keeper_lie_ball` | On the ground |
| 51 | `keeper_crouch` | Low and straight |
| 43, 52 | `keeper_penalty_line`, `keeper_penalty_guess` | Penalty |

**Guarding.** He stands where the ball would cross his line, taking the middle of three guesses: straight and on both
diagonals. If the ball is within 120 pixels, lower than 56 and coming at him, he works out the point exactly and whether
it will be low or high, and dives, jumps or crouches. For a ball within 80 pixels in his own area he comes out.

**Saving** (`keeper_save_roll`). Two rolls against his accuracy. If rnd(110) is more than his accuracy the ball gets past
him, knocked off its line. If not, and rnd(150) is more, he parries it back out. Otherwise he holds it. With accuracy 100
that is a 92% chance to get to it, and 62% to hold it.

**Time wasting** (`keeper_time_wasting`). With the ball in his hands or at a goal kick he walks 60 slower, and 8 more for
each goal his side is ahead. If it is behind he hurries: 30 slower, 8 less for each goal, and at full speed in the last
minute of the half.

## The computer's outfield players

Each frame, in this order (`player_play`):

1. **On the ball?** See below.
2. A ball above 16 and within 30 pixels: 2% chance to **jump for a header**.
3. Nearest or second nearest to the ball, or within 50 pixels (100 when the ball is in the middle of either goal area
   zone): **go for the ball**. The second nearest holds back when the nearest is within 30 pixels of him.
4. An opponent has the ball within 60 pixels: chance of aggression in 2500, each frame, to **tackle**. Three times in four
   he also has to be facing the opponent, with the ball nearer than the man.
5. Otherwise he runs to his **formation place** for the zone the ball is in.

**With the ball** (`loc_1ff82`):

1. Within 270 pixels of goal, **shoot**. Within 456, shoot 31% of the time.
2. In the first or last 150 pixels of the pitch, **clear it** or cross it, high.
3. Otherwise rank the eight directions by how well they lead to goal. If one of the best three has a team mate at least 70
   pixels away with no opponent nearer in that direction, **pass**.
4. If the way is clear in one of the best three directions, **dribble**.
5. Failing that, a worse pass, a sideways dribble, or a long kick.

He never plans ahead or remembers anything: every choice uses only the present positions.

**Shooting** (`shoot`). The sideways error is four random numbers up to 110 minus accuracy, added and subtracted, so it is
usually small. The height gets six up to 101 minus accuracy. At a penalty the sideways error is one number, up to 400
minus accuracy.

**Passing** (`pass_to_player`). Speed follows the distance. The receiver counts as the owner while the ball is on its way.

## The joystick

Only one player per side is controlled. With FIRE pressed it is the one nearest the ball. Otherwise he may
change to a player in the direction of the stick, seen from the ball (`choose_controlled_player`, but see the bugs below).

| FIRE when | Does |
|---|---|
| Just after touching the ball | Shot in the direction he faces |
| *No FIRE:* pulling back, 3 or more steps from the way he faces, just after touching the ball | Chip, in the direction he faces |
| At the ball | Trap: hold it still while FIRE is down |
| Letting go with a direction | Pass to a team mate 50-900 pixels that way (or one step to either side), else shoot |
| Not at the ball, ball low | Slide, if an opponent has it |
| Not at the ball, ball above 16 | Jump for a header |

## Players meeting

`contest_ball` looks at two things, both seen from the player with the ball: which way his opponent is, and which way the
opponent runs. `contest_table` turns that into one of six outcomes: nothing, the ball is lost, the nearer one wins, the
opponent is checked, or he is turned left or right. Coming from the front quarter usually wins it.

A slide that touches the ball first is never a foul. Otherwise the referee gives it with his own percentage (DATA.md).
The victim lies for 3 to 6 seconds, loses up to a quarter of his speed and gets it back slowly. When the foul is given
there is a 21% chance that up to 9 of it is gone for good.

## Matches nobody watches

In a league, a match between two computer teams is not played (`match_simulate`). The skills of the ten outfield players
are added up, then a number of steps follow. In each, one side has to win two rolls of speed plus stamina, then has a 21%
chance to shoot, and scores if a roll of its speed beats one of the goalkeeper's speed times 11. If midfield is even,
aggression can win a clash, with a 2% chance of a red card that costs a tenth of the side's speed.

Accuracy is added up but never used, so a fast team does better in the league than it would on the pitch.

## Original bugs found here

* **The number of steps in a simulated match** (`$25206`). Two random numbers up to 50 are made, but the first is thrown
  away: the `ADD.W` uses D1, which holds something left over, instead of D0.
* **Changing player** (`$2236E`). The game means to keep the player you have while he runs towards the ball, and calls
  `direction_to` to find out. But nothing loads D0 and D1 first. They still hold the pattern of the bar drawn under him,
  so he is compared with a meaningless point, and whether you change player depends partly on which way he faces.
* **`CLR.W` on a pointer** (`$20C06`, `$20C0A`, `$20CC6`, `$20CCA`). After a penalty only half of the owner pointer is
  cleared. It does no harm, because both owners are already 0 by then.
