# Sound

There is no music, only effects: 17 samples, played by a small script language that runs in the audio interrupt. All
of it is in `engine/sound.s`; the scripts are in `data/match_data.s`.

## Channels

| Channel | Used for | Started by |
|---|---|---|
| 0 | The ball: kicks, bounces, posts, goalkeeper | `sfx_ch0_if_free`: ignored if the last one is still playing |
| 1 | The whistle | `sfx_ch1`: cuts off what was playing |
| 2 | The crowd | `sfx_ch2`: cuts off |
| 3 | Only the last echo of the sound at start-up | `sfx_ch3` |

Channel 3 is free during a match, and `sfx_ch3` works.

Q sets `sound_off`, tested in all four routines: nothing new starts, and the channel is stopped. C sets `crowd_off`,
tested before each crowd sound. In practice there is no whistle and no crowd, only the ball.

## Scripts

A script is a list of words. The interrupt takes the next one when a sample ends.

| Word | Meaning |
|---|---|
| 0 | End |
| 1 to 99 | Play that sample at its own pitch |
| 101 to 129 | Play sample n - 100 at the pitch set before |
| 130 to 199 | Volume = n - 130, for the samples that follow (starts at 63 of 64) |
| 200 up | Pitch = n - 200, as a Paula period, for the 101-129 form |
| -2 down | Play the next sample that many times |
| -1 | Meant to start the script again, but it goes on with -1 as a sample number and would play garbage. Not used |

`script_goal_crowd`, for example, is 658, 115, -4, 113, 114: pitch 458, sample 15, sample 13 four times, sample 14.

## What plays when

| Event | Script | Words |
|---|---|---|
| Program start | `script_intro` and three echoes | 5, 13, 17, -8, 11 |
| Teams come out | `script_kick_off` | 15, -5, 13, 14 |
| Kick-off, throw-in, corner, goal kick | `script_whistle` | 16, 16 |
| End of a half | `script_final_whistle` | 17, 17 |
| Goal | `script_final_whistle`, `script_goal_crowd` | 17, 17 and pitch 458: 15, 4 x 13, 14 |
| Foul | `script_foul`, `script_foul_crowd` | 17, 17, 7 and pitch 916: 15, 13, 14 |
| Yellow card | `script_yellow_card`, `..._crowd` | 17, 17 and pitch 916: 13, 14 |
| Red card | `script_red_card`, `..._crowd` | 17, 17, 17 and pitch 1145: 13, 14 |
| Penalty | `script_penalty`, `script_penalty_crowd` | 12 and pitch 1374: 15, 14 |
| Shot, long kick, clean tackle, corner, penalty kick, parry | `sound_kick_hard`, `sound_parry` | 8 |
| Pass, dribble, chip, header, throw-in, ball beats the keeper | `sound_kick_soft`, `sound_beaten` | 10 |
| Post or bar | `sound_post` | 9 |
| Bounce | `sound_bounce` | 1 to 4, by how hard it lands: `ball_move` writes the number into the script |

The crowd is three samples: 15 starts it, 13 is the middle and can repeat, 14 dies away. A lower pitch (a larger
number) makes the same samples slower and deeper. A goal is the highest and longest, a penalty the deepest.

**The echo at the start.** `load_sounds` starts the same script on all four channels, each 19 frames (0.38 seconds)
after the one before, at volume 63, 24, 12 and 6. The picture is up while this plays, and the wait is part of the
loading time.

## Samples

`sounds` is 65,140 bytes; the format is in [DISK.md](DISK.md). They are extracted to `assets/sounds`.

| No. | Rate, Hz | Bytes | Seconds | |
|---|---|---|---|---|
| 1-4 | 2,973 | 117, 118 | 0.04 | Bounces |
| 5 | 6,941 | 20,693 | 2.98 | Program start only |
| 6 | 1,983 | 64 | 0.03 | **Not used** |
| 7 | 5,951 | 2,337 | 0.39 | Foul, after the whistle |
| 8 | 1,983 | 64 | 0.03 | Hard kick |
| 9 | 2,973 | 415 | 0.14 | Post and bar |
| 10 | 2,973 | 148 | 0.05 | Soft kick |
| 11 | 2,973 | 7,569 | 2.55 | Program start only |
| 12 | 5,951 | 2,706 | 0.45 | Penalty whistle |
| 13 | 6,941 | 13,040 | 1.88 | Crowd, middle |
| 14 | 6,941 | 12,252 | 1.77 | Crowd, end |
| 15 | 6,941 | 1,960 | 0.28 | Crowd, start |
| 16 | 6,941 | 804 | 0.12 | Short whistle |
| 17 | 6,941 | 2,436 | 0.35 | Long whistle |

Samples 5 and 11 are 28,262 bytes, 43% of the file, and are heard once. The rates are low by the standards of the
machine, so there is room to improve the sound.

## How it works

**Starting** (`sfx_ch0` to `sfx_ch3`, A2 = script): stop the channel's DMA, reset its variables, then switch its
interrupt on and raise it by writing to `INTREQ`. So the first sample is started by the interrupt like all the others.

**The interrupt** (`audio_irq`, level 4) looks at each channel in turn. For one that has asked:

1. If the script has ended: DMA and interrupt off, `busy` cleared.
2. Otherwise it writes the period worked out last time, then `script_step_ch0` to `_ch3` reads words until it finds a
   sample, writes its address, length and volume to Paula and works out the period for next time.

Paula asks for the next sample as soon as she has *started* one, so everything is set up one sample ahead. That is why
the period is written one step late: it has to change when the sample does. Samples follow each other without a gap,
and nothing waits.

The four channels are four copies of the same code. Each has 28 bytes of variables, `ch0_` to `ch3_`:

| | Contents |
|---|---|
| `_unused` | 8 bytes, only cleared |
| `_set_period` | Pitch for the 101-129 form |
| `_script_start`, `_script_pos` | |
| `_repeat` | Counts up from -n; the script does not move on while it is negative |
| `_busy` | Tested by `sfx_ch0_if_free` |
| `_next_period` | |
| `_ended` | |
| `_volume` | |

The match leaves the audio interrupts on; see [IO.md](IO.md) for which others are.

**Enhanced version:** the vector goes through the vector base register, and the interrupt request is cleared twice for
fast processors.
