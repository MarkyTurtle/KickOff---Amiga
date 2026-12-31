# Subsystems

The parts of the game, what each does, and how they connect. It holds for Kick Off and Extra Time, original and enhanced;
differences are marked. How the calculations work is in [ALGORITHMS.md](ALGORITHMS.md).

```mermaid
flowchart TD
    START["Start-up<br/>kload, or startup.s in the enhanced version"] --> FE
    subgraph FE["Front end"]
        MENUS["Menus"] --> LEAGUE["League"]
        MENUS --> BOARD["Scoreboard: toss, formations, two halves"]
        LEAGUE --> BOARD
        FEAT["ENHANCEMENTS menu<br/>(enhanced only)"] --- MENUS
    end
    BOARD <-->|game_block| MATCH
    subgraph MATCH["Match engine, 50 times a second"]
        LOOP["match_frame"] --> SCROLL["Camera and scrolling"]
        LOOP --> BALL["Ball"]
        LOOP --> INPUT["Joysticks"]
        LOOP --> TEAMS["Teams and players"]
        LOOP --> RULES["Rules and clock"]
        LOOP --> PANEL["Panel"]
        TEAMS --> KICKS["Kicks and directions"]
        TEAMS --> KEEPER["Goalkeepers"]
        TEAMS --> ANIM["Animation and tackles"]
        TEAMS --> RADAR["Radar"]
        ANIM --> SPRITES["XOR drawing"]
        KEEPER --> ANIM
        BALL --> SPRITES
    end
    KICKS --> SOUND["Sound"]
    RULES --> SOUND
    BALL --> SOUND
    LEAGUE --> FILES["Files and disk"]
    START --> FILES
```

## The parts

Files are in `src/game/`. The entry routines are where to start reading.

| Part | Does | Files | Entry | More |
|---|---|---|---|---|
| **Start-up** | Gets the machine and the memory, loads everything | `main.s`, `menus.s`; original `kload.s`; enhanced `amiga/startup.s` | `game_init`, `engine_load`, `frontend_load` | [GAME](GAME.md) |
| **Menus** | The main menu and what each choice sets up | `frontend/menus.s` | `main_menu`, `menu_select` | [CONTROLS](CONTROLS.md#menus) |
| **Scoreboard** | Toss, referee, formations, half time, final score | `frontend/scoreboard.s` | `play_match`, `play_half` | [PLAY](PLAY.md) |
| **League** | Eight teams, 56 matches, table, saving | `frontend/league.s` | `menu_league`, `league_play_match`, `league_sort` | [DATA](DATA.md#league) |
| **Match loop** | One frame of the match; the keys | `engine/match.s` | `match_run`, `match_frame` | [GAME](GAME.md#the-match-loop-1d736) |
| **Camera and scrolling** | Which part of the pitch is shown | `engine/scroll.s` | `camera_update`, `scroll_sync` | [DISPLAY](DISPLAY.md#scrolling) |
| **Ball** | Flight, bounce, posts, net, boards, in or out | `engine/ball.s` | `ball_move` | [ALGORITHMS](ALGORITHMS.md#the-ball) |
| **Input** | Sticks, FIRE, corner selector | `engine/input.s` | `joystick_read` | [CONTROLS](CONTROLS.md#how-the-code-does-it) |
| **Teams** | Line-up, formations, tiring, who is nearest | `engine/teams.s` | `teams_build`, `teams_update` | [DATA](DATA.md#team-56-bytes) |
| **Players** | What each man does: 44 states, two tables (controlled, not controlled) | `engine/players.s` | `player_update`, `state_table_other`, `state_table_controlled` | [PLAY](PLAY.md#outfield-players), [AI](AI.md) |
| **Kicks and directions** | Choosing a direction, a pass, a shot; changing player | `engine/kicks.s` | `rank_directions`, `pass_to_player`, `shoot`, `choose_controlled_player` | [ALGORITHMS](ALGORITHMS.md#kicks) |
| **Goalkeepers** | Their own states, saves, penalties | `engine/keeper.s` | `keeper_guard`, `keeper_save_roll` | [AI](AI.md#the-goalkeeper) |
| **Animation and tackles** | Moves and draws a man; players meeting; fouls; simulated matches | `engine/animate.s` | `player_run_draw`, `contest_ball`, `match_simulate` | [PLAY](PLAY.md#players-meeting) |
| **Rules** | Clock, phases of the match, goals, fouls, cards | `engine/rules.s` | `rules_update`, `rule_table` | [PLAY](PLAY.md#match-phases) |
| **Drawing** | XOR blits of men and ball | `engine/sprites.s` | `player_draw_xor`, `ball_draw_xor` | [DISPLAY](DISPLAY.md#players-and-ball) |
| **Panel, radar, text** | Clock, score, messages, dots, fonts | `engine/panel.s`, `radar.s`, `text.s` | `panel_update`, `radar_player`, `print_string` | [DISPLAY](DISPLAY.md#radar) |
| **Sound** | Effects on four channels, from the audio interrupt | `engine/sound.s` | `audio_irq`, `sfx_ch0_if_free` | [AUDIO](AUDIO.md) |
| **System layer** | Screens, pictures, keys, random numbers | `amiga/system.s` | `show_screen_4pl`, `iff_unpack`, `key_poll`, `random` | [IO](IO.md) |
| **Files and disk** | Loading files, league saves | Original `system.s`, `floppy.s`; enhanced `amiga/files.s`, `rnc/` | `dos_open`, `disk_rw`; `load_file` | [IO](IO.md#files) |
| **Data** | Tables, texts in five languages, variables | `data/` | | [DATA](DATA.md) |

## One frame of a match

`match_frame`, in this order. The order matters: everybody reacts to where the ball is now, and all are drawn at the new
position of the view.

| | Call | |
|---|---|---|
| 1 | `camera_update` | Waits for line 268, moves the view |
| 2 | `ball_move` | Moves and draws the ball, notes if it is out, its zone and its crossing points |
| 3 | `radar_ball` | |
| 4 | `joystick_read` | |
| 5 | `teams_update` | For each of 22 players: tire, decide, move, draw, radar dot. Then the bar under your man, and which man you control |
| 6 | `rules_update` | Clock and panel, then the routine for the phase of the match |
| 7 | `panel_player_number` | |
| 8 | `key_poll` | C, Q, P, X, D, Esc |

There is one buffer and no second pass: a player is moved and drawn before the next one decides.

## How the parts talk to each other

| Between | By |
|---|---|
| Front end and match | `game_block`: teams, colours, score, clock, wind, referee, and pointers to the engine's routines. Copied into the engine's variables at the start of a half and back at the end |
| Players and ball | `tm_owner` says who has it, `pl_no_touch` for how many frames a man may not touch it. A kick writes `ball_vx`, `ball_vy`, `ball_vz` |
| Ball and rules | `ball_out_state` and where it went out; `last_team` and `last_player` decide whose throw or goal it is |
| Tackles and rules | `foul_flag`, `fouling_player`, `fouled_player` |
| Rules and players | `match_phase` is what the match is doing. The routine for a phase sets the men's `pl_state` |
| Rules and camera | `camera_target` points to whatever is to be followed |
| Rules and panel | `new_message`, `message_timer` |
| Anybody and sound | A script's address in A2 and a call; the interrupt does the rest |

## The four versions

| | Kick Off | Extra Time |
|---|---|---|
| **Original** | The source all this describes | The same program one version later: same files and names, more states, tables and options. [EXPANSIONS](EXPANSIONS.md) lists what is new |
| **Enhanced** | The original's source, edited | Extra Time's source with the same edits. Start-up, files, loader and the ENHANCEMENTS menu are **shared**: they are only in `kick-off/enhanced/src` |

What the enhanced versions replace:

| Part | Original | Enhanced |
|---|---|---|
| Start-up | `kload` puts the game at a fixed address | `program_entry` in `startup.s`: runs anywhere, takes over the machine, switches the system off |
| Memory | One pointer from the end of the program | The same pointer, inside a block of chip memory asked for by the program (`chip_heap`) |
| Files | `dos.library` | `load_file`, on Rob Northen's DOSIO (`dos_call`) |
| League saves | Own sector format, `floppy.s` | AmigaDOS files (`league_save`) after a look at the disk (`check_disk`) |
| Keyboard | Answered by the system | `keyboard_irq` |
| Features | | `menu_features` in `frontend/features.s`; the switches are in `data/features_data.s`, one word each (`feature_flags`) |

What was changed and why: [ENHANCEMENTS.md](../../../ENHANCEMENTS.md).
