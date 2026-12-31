# Controls

How to play it first, then how the code does it. What the player states mean is in [PLAY.md](PLAY.md).

Checked in a 68000 simulator: tackles, headers, traps, passes and shots from random joystick movement in 11-a-side
matches, dribbling and trapping, and penalties with chosen timing. The rest is read from the code.

## The idea

* **One joystick, one button.** You control one outfield player, the one with a bar under him. The goalkeeper plays by
  himself, except at penalties.
* **The button depends on where the ball is.** The same press can be a shot, a trap, a tackle or a header.
* **The game has no memory for the button.** It looks 50 times a second at whether FIRE is down *now*. There is no
  double click or tap, and holding FIRE down works like pressing it again every frame. The only things timed are
  trapping (until you let go) and penalties.
* **The ball is not stuck to your foot.** Running with it means kicking it a little ahead, again and again.

## Joysticks

| | Port | Used for |
|---|---|---|
| Joystick 1 | 2, the usual joystick port | Player 1 and nearly every menu |
| Joystick 2 | 1, the mouse port | Player 2, and his own team class, toss and formation |

A mouse left in port 1 counts as joystick 2: its left button works on "press fire" screens.

## In open play

| Where the ball is | Stick only | FIRE |
|---|---|---|
| **At your feet** (within 8 pixels, height up to 12) | Run with it. Centred: stand still on it | **Trap it**: it stops dead. See below |
| **Just kicked ahead** (the 15 frames, 0.3 seconds, after each touch) | Run after it. **Pull back**: chip. Centred: you stop, the ball rolls on | **Shoot** the way you face |
| **An opponent has it, low** | Run. Within 12 pixels of him you jostle for it | **Slide**, the way you face |
| **In the air above 16, not at your feet** | Run | **Jump for a header** |
| **Loose and low, not at your feet** | Run onto it and you have it | Only changes player |
| **A goalkeeper has it** | Run | Nothing |

### Shoot

Touch the ball, then press FIRE within 0.3 seconds. The ball goes the way you **face**, not where the stick points. It
is a fixed hard kick with a random error that depends on the player's accuracy.

### Chip

While running with the ball, without FIRE, pull the stick back: 135 or 180 degrees from the way you face, within 0.3
seconds of a touch. The ball goes up and *forwards*, the way you were facing.

### Trap and pass

1. Press and **hold** FIRE with the ball at your feet. It stops, and so do you.
2. Still holding, use the stick to turn.
3. **Let go of FIRE with the stick still pushed**: he passes to a team mate in that direction, 50 to 900 pixels away.
   If nobody is there he tries 45 degrees to either side and takes the nearer man. If there is nobody at all, he
   shoots.
4. Let go with the stick **centred** and nothing is kicked: he plays on.

This is the only way to pass on purpose.

**From a run it is all timing.** He touches the ball every 0.3 to 0.7 seconds. FIRE in the first 0.3 seconds after a
touch shoots. After that, press and hold it, keep running, and he traps the ball when he reaches it. When a pass is on
its way to your man, hold FIRE as it arrives.

### Slide

He slides at twice his speed and slows down. He gets up only when he has almost stopped **and FIRE is released**, so
holding FIRE keeps him on the ground. Touching the ball first is never a foul. Reaching the man first may be one.

### Header

Push the stick while he is in the air to choose where the ball goes; centred, it goes the way he faces. He has to be
within 6 pixels with the ball no higher than 24. Here too, letting go of FIRE lets him get up.

## Which player you control

You never choose a player directly. The game looks every frame and may change him:

| Situation | You get |
|---|---|
| You press FIRE | The outfield player **nearest the ball**. If FIRE is still down on the next frame, he tackles or heads |
| Your player is within 24 pixels of the ball | The nearest one |
| Your player is off the screen, the nearest is on it | The nearest one |
| Otherwise, stick pushed | Sometimes the player who is that way **from the ball** (or 45 degrees either side) |
| Otherwise, stick centred | Sometimes the nearest one |

"Sometimes" is a bug in the original, and one reason changing player feels erratic: the game means to check whether
you are running towards the ball, but compares with a left-over number (see the end of PLAY.md). The enhanced version
fixes this, and a menu can switch the fix off.

It never gives you the goalkeeper.

**After a pass** you do not get the receiver at once. The game counts him as having the ball while it is still on its
way, and leaves him to run onto it by himself. He becomes yours when he reaches it.

**In practice:** tap FIRE to get the nearest man. Do not hold it unless you want him to slide or jump at once.

## Set pieces

| | You control |
|---|---|
| Kick-off, throw-in, free kick, goal kick | **Nothing.** The computer takes them for you, choosing the receiver |
| Corner | Height and bend |
| Penalty, taking | Aim and height |
| Penalty, in goal | The dive |

### Corners

When your man is ready, a picture with nine spots appears and the match waits, as long as you like. The stick moves
the ball to a spot, FIRE takes the corner.

| Stick | Kick |
|---|---|
| Up | Low |
| Centred, left or right | Medium |
| Down | High |
| Left or right | It bends to the left or right, as the taker sees it |
| Diagonal | Both |

The speed towards the goal is always the same.

### Taking a penalty

A marker moves from side to side in front of the ball.

1. **Pressing FIRE starts the run-up.** The marker keeps moving, and he strikes 11 frames (0.22 seconds) later, when
   it has gone 22 pixels further. That is where the shot goes, so press early.
2. **The marker is closer than the goal**, so the shot ends nearly three times as far from the middle as the marker
   is. To be on target the marker must be within **18 pixels of the middle** at the strike. It moves 50 each way.
3. **How long FIRE is down is the height.** Up to 6 frames (0.12 seconds) goes under the bar, 7 or 8 is about bar
   height, longer goes over.

So: a quick tap, about 22 pixels *before* the marker is where you want it.

| Marker at the strike | Where the ball crossed the line | |
|---|---|---|
| Middle | Middle | In |
| 10 to the right | 29 to the right | In |
| 14 | 40 | In |
| 18 | 52 | Hits the post |
| 22 | 63 | Wide |

### Saving a penalty

Nothing works until the ball is struck. From then on, the first frame FIRE is down commits him, using the stick at
that moment. You may hold FIRE already, and he goes at once.

| Stick | He |
|---|---|
| Up | Jumps straight up |
| Up-left, up-right | Dives high |
| Left, right, down-left, down-right | Dives low |
| Down | Dives low to the left |
| Centred | Crouches in the middle |

Left and right are the screen's, whichever goal he is in.

**Practice penalties:** joystick 1 takes five, then goes in goal for five. The other side is the computer, or joystick
2.

## Keys in a match

| Key | |
|---|---|
| P | Pause. Any key goes on |
| Esc | Ends the half. Not in a league match |
| Q | All sound off, on |
| C | Crowd off, on. The whistle and the ball stay |
| D | Radar off, on |
| X | Radar size, five steps |

The keys are read after each frame, by position. On a French keyboard, for example, Q is the key marked A.

## Menus

| Screen | |
|---|---|
| Scoreboard menus | Stick up and down, FIRE chooses. The list does not wrap round. Hold the stick and it moves one step only |
| League buttons | The same, with left and right or up and down as the buttons lie |
| Toss | The winner chooses which way to play, the other side kicks off. A computer that wins chooses at random |
| Formation | Before each half, each player with his own joystick. The computer picks at random, but keeps what it has when it is winning |
| League, changing a team | Type a name of up to 15 letters, digits, spaces and `-`. Return or FIRE ends. **F1 changes the country between computer and person** (C and J in the table) |
| File name | Type it, or choose one with the stick and FIRE. Return accepts it |

A menu takes FIRE as soon as it is down, without waiting for it to be let go. If you keep it down you run through
several menus.

## How the code does it

### Reading the sticks

`joystick_read` runs once a frame, after the ball has moved and before the players. For each stick it writes two
words:

| | `joystick1` | `joystick2` |
|---|---|---|
| Movement | `JOY1DAT` | `JOY0DAT` |
| Fire | CIA-A port A, bit 7 | bit 6 |
| +0 | Direction 0-7, clockwise from up, or -1. From the table `joystick_directions` | |
| +2 | -1 while FIRE is down, else 0 | |

That is all the input there is. A team holds a pointer to its record (0 = the computer plays), so the match code does
not know which port it reads. Adding a second button, a CD32 pad or keyboard control means changing one routine, plus
new code for whatever the extra buttons do.

### From stick to player

1. `choose_controlled_player` picks the man, at the end of `team_update`, so the choice counts from the next frame.
2. `player_update` runs his state. For the controlled player it uses `state_table_controlled`, in which six states
   differ from the computer's. Penalties share one state, 42:

| State | Routine | Joystick used for |
|---|---|---|
| 1 | `joystick_play` | Everything in open play |
| 10 | `joystick_throw_in` | Nothing: gives you the second nearest man and lets the computer throw |
| 11 | `joystick_trap` | Turning; what to do on release |
| 12 | `joystick_tackle` | FIRE up = may get up |
| 13 | `joystick_header` | Direction of the header |
| 25 | `player_corner_aim` | `corner_selector_run` |
| 42 | `player_penalty_run` | The marker. Shared with the computer |

3. `joystick_play` asks who owns the ball and goes to one of three parts, each of which tests distance, height and
   FIRE in the order of the table above:

```
joystick_play
  I own it          -> joystick_owns_ball
                         just touched it:  FIRE -> shoot        pull back -> joystick_chip_test -> lob
                         at my feet:       FIRE -> state 11     stick -> joystick_knock_on      centred -> stand still
                         out of reach:     run, FIRE does nothing; after 200-300 frames he loses it (joystick_losing_ball)
  opponent owns it  -> joystick_opponent_owns
                         his keeper has it: run
                         within 12:         contest_ball
                         ball within 8:     take it, FIRE -> state 11
                         FIRE:              state 13 if the ball is above 16, else state 12
  nobody            -> joystick_loose_ball
                         ball within 8:     take it, FIRE -> state 11
                         FIRE:              state 13 if the ball is above 16
```

"Just touched it" is the word at `$1C` of the player, set to 15 by every kick and counted down. While it runs he
cannot touch the ball, which is why it can double as the time in which FIRE means shoot.

The goalkeeper's penalty dive is `keeper_penalty_guess` in `keeper.s`; the state is given to him at the strike.

### Numbers to change

| | Where | Now |
|---|---|---|
| Time to shoot or chip after a touch | `$1C`, set in `dribble` | 15 frames |
| Speed with the stick pushed | `joystick_run` | Speed skill + 20 |
| Reach | `joystick_play` | 8 pixels (`$40` squared) and height 12 |
| Lowest ball for a header | `joystick_play` | Above 16 |
| Tackle speed | `joystick_start_slide` | Speed skill x 2 |
| Distances for a pass | `scan_for_pass` | 50 to 900 pixels |
| Distance at which you always get the nearest man | `choose_controlled_player` | 24 pixels |
| Marker speed and range | `penalty_aim_draw` | 2 a frame, x 406 to 506 |
