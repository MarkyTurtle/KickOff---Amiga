# Display

Two kinds of screen: still pictures with text for the menus, and the scrolling match. The code is in
`engine/scroll.s`, `sprites.s`, `text.s`, `panel.s`, `radar.s`, `animate.s` and `frontend/scoreboard.s`.

## The match screen

```
line  44  +--------------------------------------+
          |  pitch     3 planes, playfield 1     |  224 lines, dual playfield (BPLCON0 $6600)
          |  players   3 planes, playfield 2     |  both 320 wide, 42 bytes a row
          |  net       6 sprites, in front       |
line 268  +--------------------------------------+
          |  panel     4 planes                  |  32 lines (BPLCON0 $4200)
line 300  +--------------------------------------+
```

The planes of every bitmap are interleaved: row 0 of plane 1, row 0 of plane 2, row 0 of plane 3, row 1 of plane 1.
One blit three times as high then draws all three planes.

| Layer | Buffer | Size | Moves |
|---|---|---|---|
| Pitch | `pitch_buffer` | 336 x 240, 30,240 bytes | Scrolls in hardware |
| Players, ball, radar, bars | `players_layer` | 336 x 256, 32,256 bytes. Lines 16 to 239 are seen | Never. Things are drawn at screen positions |
| Net | `net_sprite0` to `5` | 6 sprites side by side | With the pitch |
| Panel | `panel_picture` | 320 x 32 | Never |

There is **one buffer of each**: no double buffering. That works because of XOR and by racing the beam, below.

### Three sets of coordinates

| | |
|---|---|
| Pitch | What the game thinks in. (0, 0) is the top left corner of the field of play |
| Map | Pitch + (176, 64). (0, 0) is the corner of the 1280 x 1536 tile map. `view_x`, `view_y` are the top left of the screen |
| Players layer | Pitch - `draw_offset`. 16 pixels of margin at the left and top, so things can be partly off the screen |

## Scrolling

`camera_update` moves the view an eighth of the way to its target each frame, at most 16 pixels. The target is a
pointer (`camera_target`) to any x, y pair: the ball, a player, or a fixed point. So following somebody else means
changing one pointer.

`scroll_sync` then:

1. **Waits for line 268**, just below the pitch. This is the match's 50 Hz clock. NTSC has no line 268 (262 at most),
   which is why the match hangs there.
2. Moves the view and stops it at the edges of the map.
3. If a new 16-pixel column or row has come into view, draws it: 15 or 21 tiles, by blitter (`draw_tile_column`,
   `draw_tile_row`). A frame never moves more than one tile, so never more than one of each.
4. Puts the new addresses and the fine scroll into the copper list.
5. Places the net sprites, or switches sprites off if no goal is in view.

**Sideways** the buffer simply moves: each new column shifts the start by 2 bytes. The far left of one row is the far
right of the one before, so nothing is copied. **Up and down** it wraps after 240 lines. The copper list
(`match_copper`) has a second set of pitch addresses that take over on the line where the wrap falls.

That line can come before or after line 255, where the beam counter overflows, so the code moves an extra wait from
one place to the other (`copper_wrap_line_2`, `copper_panel_line_2`). When the wrap would fall in the panel it is
skipped: the instruction at `copper_jump_or_not` becomes a write to `COPJMP1`, with the copper pointed at the panel
part.

## Players and ball

16 x 16 images, 3 planes, 640 of them in two sheets of 320 x 256. `frame_offsets` turns an image number into an
address.

**Drawing is XOR** (`xor_blit`, minterm `$5A`). Drawing the same image again at the same place removes it, so the blit
record only holds where, which image and what shift, and `xor_erase` repeats it. No masks, no saved background. The
price: where two players overlap their colours mix.

**Racing the beam** (`player_draw_xor`). With one buffer, a player erased and redrawn while the beam passes would
flicker. The routine waits if the beam is within the 24 lines above him, then erases and draws. By the time the
players are drawn the beam is often on its way down the pitch, so this wait costs time.

**The ball** is drawn twice: itself at y - z/2, and a shadow offset to the right by z/2. The higher, the larger the
image. When the two nearly touch, one image shows both.

**The bar** under your player is not a blit: `team_update` flips 32 pixels directly.

| `player_..._draw` | Images |
|---|---|
| `run` | 8 for each direction, picked through `run_frames` by a counter that goes up with his speed |
| `throw`, `tackle`, `header`, `fall`, `get_up` | 1 to 4 for each direction |
| `keeper_run`, `keeper_carry`, `keeper_jump`, dives | Own images |

Each of these also moves the player: position += direction x speed. The second kit is image number + 100
(`kit_frame_offset`). The colour of each shirt is one register: colour 12 for team A, colour 10 for team B.

## Radar

`radar_init` draws the lines once into the players layer, with XOR (`radar_lines`: the pitch, areas and centre line).
Each dot is 2 pixels wide. The ball's moves every frame. For the players only one in seven moves each frame, taking
turns.

`radar_scale` divides pitch coordinates. X steps it through 16, 20, 24, 8, 12. Switching off is done dot by dot:
`radar_state` is set to -22 and counts up as each player's dot is removed.

## Panel

Clock, score, player number and messages. The same trick: text is drawn with XOR, so the panel remembers what it shows
(`shown_time`, `shown_score_a`, `shown_message`...), draws it again to remove it, then draws the new one. Only what
changed is touched. A message (`new_message`, for `message_timer` frames) takes the place of the clock.

## Text

`print_char` draws at `print_x`, `print_y` and moves on. The high byte of `print_style` chooses the font:

| | | |
|---|---|---|
| 0 | `print_small` | 6 pixels wide, XOR. Panel, league table |
| 1 | `print_wide` | 12 wide. Scoreboard |
| 2 | `print_tall` | 12 wide, 32 high: two letters, one above the other |
| 3 | `print_st_printer` | Atari ST: to the printer. Skipped |
| 4 | `print_to_memory` | Into a buffer, to put messages together |

The low byte is two colours: high half the shadow, 1 pixel down and right, low half the letter. 0 = not drawn. For
`print_number` with the small font, bits 12-15 are the smallest number of digits. The font is one plane, 16 x 16 a
letter: capitals, digits and the marks in `font_symbols`. **It has no comma.**

Fonts 1 and 2 set the bits for the colour and clear the others in each of the 4 planes, so new text replaces old.

`text_tables` holds the five languages; `get_text` turns a number into the text in the language chosen.

## Menu screens

`show_screen_4pl` (16 colours) and `show_screen_5pl` (32, the title only) build a small copper list, `menu_copper`.
Scoreboard and title are 200 lines high, the league screens 256.

* **Loading** (`load_menu_picture`): fade to black, read an IFF file, `iff_palette`, `iff_unpack` (ByteRun1).
* **Fading** (`fade_to`): every colour moves one step a time towards `target_palette`. `fade_speed` is the wait
  between steps.
* **Choosing on the scoreboard** is done with colours, not by redrawing: a menu is printed in colours that are still
  the background colour (`board_dim`), then fades in. The heading is colour 2, the choices 3, the chosen one 10.
* **League strips** (`draw_league_strip`): the translated headings and button rows are separate pictures.
* **Boxes** around league buttons are XOR lines, pixel by pixel (`box_draw_xor`).

## Left over from the Atari ST

* Room for a saved background behind each player, never used (DATA.md).
* Four variables, `unused_stagger_...`, worked out in `display_init` and never read.
* The test scroll (`scroll_test`): moves over the pitch with joystick 1, no match. Never called.
