# How the computer plays

Read from the code, then measured in 24 five-minute halves of computer against computer in a 68000 simulator. Player
states are in [PLAY.md](PLAY.md), skills and formations in [DATA.md](DATA.md).

## In short

* **There is no manager.** No code looks at the team as a whole. Each player decides for himself, 50 times a second,
  from where everyone is at that moment. Nothing is planned and nothing is remembered.
* **Team play comes from the formation tables.** Whoever is not needed at the ball runs to a fixed place that depends
  only on where the ball is.
* **It does not cheat, and it has no difficulty setting.** All teams run the same code. A better class only has better
  speed, accuracy, stamina and aggression.
* **Your own team is run by it too**, except for the one man under your joystick. So are your throw-ins, free kicks
  and kick-offs.

## Every player, every frame

`player_play`, for each outfield player who is not under a joystick:

```
Has he got the ball? --yes--> can he reach it (8 pixels, height 12)? --yes--> DECIDE WHAT TO DO WITH IT
  |                                                                  --no---> run after it
  no
  |
Is the ball above 16 and within 30 pixels? --> 2% chance: jump for a HEADER
  |
Is he one of these?                             --no--> run to his FORMATION PLACE
  - nearest to the ball in his team
  - second nearest, unless the nearest is within 30 pixels of him
  - within 50 pixels of the ball (100 if it is in the middle zone in front of either goal)
  |
  yes
  |
Has an opponent got the ball, within 60 pixels? --> chance to TACKLE
  |
GO FOR THE BALL
```

So normally two men a side are playing the ball and eight are standing in formation.

### Going for the ball

`chase_ball` and `run_at_ball`:

* If the ball is slow he runs straight at it. If it is moving, a table (`intercept_table`: his direction to it,
  against its own direction) turns him a step or two so that he **cuts it off** instead of following it.
* If a team mate has it, he comes no closer than 50 pixels.
* If nobody has it, the second man stops within 100 pixels of the first, to leave it to him.
* If he reaches an opponent (10 pixels), who comes away with the ball depends on the angles: "Players meeting" in
  PLAY.md.

### Tackling

`computer_try_tackle`. The chance each frame is **aggression / 2500**, if the opponent is within 60 pixels. One time
in four he slides at once. Otherwise he only does it if he faces the opponent and the ball is nearer to him than the
man.

This is the only thing aggression is used for in a match you play.

| Aggression | Like | Chance to try, for each second near an opponent |
|---|---|---|
| 2 | Holland | 4% |
| 25 | Sunday League, Italy, Argentina | 39% |
| 62 | Reserve League | 71% |
| 88 | West Germany | 83% |

These are before the check for direction, so real slides are fewer.

### The formation place

`run_to_formation_place`. The pitch is 3 x 4 zones. Each player has one position for each zone the ball can be in, so
the whole team moves up, back and across with the ball. The other team uses the same table turned round. That is all
there is to attacking, defending and marking: nobody marks a man, and nobody runs into space.

The four formations are four files of 10 players x 16 positions. The computer picks one **at random** before each
half, and keeps the one it has if it is winning. It never changes during a half, and never according to the opponent.

## With the ball

`computer_on_ball`, each time he touches it. The first line that fits is what he does:

| | If | He | Measured |
|---|---|---|---|
| 1 | Within 270 pixels of the goal, or within 456 and a 31% chance | **Shoots** | 10% |
| 2 | In the 150 pixels at either end of the pitch | **Kicks it high** towards the middle of the goal: a clearance, or a cross | 3% |
| 3 | A team mate in one of the 3 best directions | **Passes** | 36% |
| 4 | One of the 3 best directions is clear | **Runs with it** | 38% |
| 5 | A pass in the 4th or 5th direction, a run in the 4th or 5th, a pass in the 6th or 7th | Takes the first of those | 12% |
| 6 | Nothing fits | **Long kick** | 1% |

Measured over 3,735 decisions, about 78 a half for each team. Runs in the 4th or 5th direction are counted in line 4.

**The best directions.** `rank_directions` finds the direction to the goal, in 16 steps, and `direction_ranking` lists
all eight directions from best to worst: straight at the goal first, then alternately either side, straight back last.

**Can he pass that way?** (`choose_pass_open_play`) `scan_neighbours` first finds the nearest team mate and the
nearest opponent in each of the eight directions, up to 400 pixels away. He can if the team mate is at least 70 pixels
away and no opponent that way is nearer. He takes the best direction that works, not the best placed man.

**Is it clear?** (`choose_dribble`) No opponent at all in that eighth of the circle within 400 pixels, and it does not
lead off the pitch. That is strict, which is why he so often passes instead.

### How well he does it

| | Skill used | Error |
|---|---|---|
| Shot (`shoot`) | Accuracy | Sideways: four random numbers up to 110 - accuracy, two added and two subtracted. Height: six up to 101 - accuracy |
| Penalty | Accuracy | Sideways: one random number up to 400 - accuracy. So accuracy matters little |
| Pass | **None** | Always to the man. Only the height varies |
| Dribble | Speed | None |

He aims at the middle of the goal, or rather along the nearest of the eight directions to it. **He never looks at the
goalkeeper**, and never aims for a corner of the goal.

## The goalkeeper

`keeper_guard`, every frame:

1. **Where to stand.** On his line, where the ball would cross it. He works that out three ways, for a ball going
   straight and on each diagonal, and takes the one **nearest the middle of the goal**, never beyond the posts.
2. **When to dive.** All of these must be true:
   * the ball is within 120 pixels and not above 56;
   * it moves at 5 pixels a frame or more;
   * its direction, in eighths, points **exactly at him**;
   * it will cross the line between 8 pixels outside each post.

   He then works out where it will pass him, and its height 16 frames later. Up to 18 he dives low, above it high. If
   it comes straight at him he crouches or jumps.
3. **When to come out.** The ball is within 80 pixels and in his penalty area: he runs to it, and picks it up within
   8.

**Making the save** (`keeper_save_roll`) is two rolls against his accuracy: rnd(110) to reach it, then rnd(150) to
hold it.

| Accuracy | Beaten | Parries | Holds |
|---|---|---|---|
| 100 | 8% | 30% | 62% |
| 60 (Sunday League) | 44% | 33% | 23% |

**With the ball in his hands** he walks out to one of three places, chosen at random. He throws to a team mate 40 to
300 pixels away by the same rules as a pass, but only if **no opponent is within 200 pixels**. Otherwise he kicks it
upfield.

**Time wasting** (`keeper_time_wasting`), the only place where the computer looks at the score during a half. When
level he walks 60 slower, and 8 more for each goal his side is ahead. Behind, he is 30 slower, 8 less for each goal,
and at full speed in the last minute of the half.

**At penalties** he guesses: rnd(6) picks crouch, straight up, high right, low right, low left or high left.

## Set pieces

| | |
|---|---|
| Throw-in, kick-off, free kick | The best ranked direction with a free team mate: 40 to 300 pixels for a throw, 20 to 200 for a kick |
| Corner | One of the nine kinds at random |
| Penalty | Straight at goal with the random error above |
| Goal kick | Long kick |

## What the classes are worth

Goals and events for each five-minute half, both teams together, 8 halves of each:

| | International v International | Sunday v Sunday | International v Sunday |
|---|---|---|---|
| Goals, all 8 halves | 3 - 3 | 8 - 5 | **39 - 1** |
| Touches with a decision | 168 | 145 | 154 |
| Shots | 18.5 | 10.8 | 19.4 |
| Slides | 21 | 21 | 16 |
| Jumps for a header | 52 | 19 | 30 |

So with equal decisions, skill makes the whole difference, and speed most of all (International 200-225, Sunday League
110-125): the faster man gets to nearly every loose ball. Two good teams score little because both goalkeepers are
good.

## How to beat it

What the code says about its weak points. Worked out from the rules above, not tried out in play:

* **Shoot across the goalkeeper.** He only dives when the ball's direction, in eighths, is exactly from the ball to
  him. A diagonal shot from close to one side often is not.
* **Win the ball with one man.** Its passes go to the best *direction*, whoever is there, and never allow for an
  opponent who is about to arrive.
* **Stand near its goalkeeper** when he has the ball. Within 200 pixels he never throws, always kicks.
* **You are faster.** Your man runs at his speed + 20. Theirs do not get that.
* **It never adapts.** What works once works all match.

## If you want to change it

| | Where | Effect |
|---|---|---|
| Shooting distance: 270, 456, 31% | `computer_on_ball` | More or fewer long shots |
| Header chance: 2% a frame | `player_play` | |
| Tackle chance: 1 in 2500 | `computer_try_tackle` | |
| How many of the best directions count (3) | `computer_pass_or_dribble` | Bolder or safer play |
| "Clear" means 400 pixels | `scan_team` | Smaller = more dribbling |
| Formation picked at random | `choose_formations` | Could depend on the score |
| Aim at the middle of the goal | `computer_shoot` | Could aim away from the goalkeeper |
| Keeper must be pointed at exactly | `keeper_guard` | Allowing one step either side would make him much better |

The player stage already takes about half of each frame on an A500, so there is room for small additions but not for
anything that searches ahead for 22 players.

## Matches nobody watches

A league match between two computer teams does not use any of this. It is rolled from the skills: see PLAY.md.
