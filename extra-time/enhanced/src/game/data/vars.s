; vars.s - variables stored in the file

	dc.w	$7f09,$0d0d,$1b7f,$0000,$002d,$0000,$0000,$0080
	dc.w	$8182,$8384,$8586,$8788,$8900,$0000,$0000,$0000
	dc.w	$0000,$0000,$0000

; 0 International, 1 National League, 2 Reserve, 3 Youth, 4 Sunday League
class_a:
	dc.w	$0000

; Class of team B
class_b:
	dc.w	$0000

; The main menu starts on the choice made last
last_main_choice:
	dc.w	$0000

; Each menu starts on the choice made last
choice_practice_skills:
	dc.w	$0000

; As above
choice_practice_penalties:
	dc.w	$0000

; As above
choice_single_game:
	dc.w	$0000

; As above
choice_class_computer:
	dc.w	$0000

; As above
choice_class_joystick1:
	dc.w	$0000

; As above
choice_class_joystick2:
	dc.w	$0000

; Place in the OPTIONS menu. Kick Off has the variable but does not use it
choice_unused:
	dc.w	$0000

; Each menu starts on the choice made last
choice_match_length:
	dc.w	$0000

; Index in wind_strengths
choice_wind:
	dc.w	$0000

; 0-4 = surface, 5 = random
choice_pitch_type:
	dc.w	$0000

; 0-2
choice_league_level:
	dc.w	$0000

; 0-3, copied to ball_control
choice_ball_control:
	dc.w	$0000,$0000

; Address of game_block
game_block_pointer:
	dc.w	$0000,$0000

; Frames per step of fade_to, minus 1. The 4 bytes after the word are never used
fade_speed:
	dc.w	$0000,$0000,$0000

; Not used here: belonged to the original's loader
picture_file:
	dc.w	$0000,$0000

; Stick direction at the last look, so that one push moves one choice
menu_last_stick:
	dc.w	$0000

; Address of the scoreboard, unpacked, 4 planes
scoreboard_picture:
	dc.w	$0000,$0000

; The menu starts on the formation chosen last
choice_formation_a:
	dc.w	$0000

; As above
choice_formation_b:
	dc.w	$0000

; Address of team A's name
name_a:
	dc.w	$0000,$0000

; Address of team B's name
name_b:
	dc.w	$0000,$0000

; Frames in each half
match_length:
	dc.w	$0000,$0000

; kick_off_team of the first half. The other side starts the second
first_kick_off:
	dc.w	$0000,$0000

; 16 colours that fade_to_palette goes to
target_palette:
	dc.w	$0000

; One label for each colour the code changes by itself
target_colour1:
	dc.w	$0000

; Headings
target_colour2:
	dc.w	$0000

; Choices
target_colour3:
	dc.w	$0000

; The board
target_colour4:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000

; The choice under the cursor
target_colour10:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000

; 16 colours on the screen now
current_palette:
	dc.w	$0000

; The rest of current_palette. Only 30 bytes are used
current_colour1:
	dcb.b	234,0

; 1 = the asterisk is showing
name_cursor_shown:
	dc.w	$0000

; FIRE or stick still held from before
input_held:
	dc.w	$0000

; Leagues found on the disk
league_file_count:
	dc.w	$0000

; Row in league_table of the home team
home_row:
	dc.w	$0000

; ... and of the away team
away_row:
	dc.w	$0000

; Address of 512 bytes
sector_buffer:
	dc.w	$0000,$0000

; Address of the raw track for the floppy driver
track_buffer:
	dc.w	$0000,$0000

; Not used here: belonged to the original's loader
program_disk_checksum:
	dc.w	$0000,$0000

; League number picked with the stick, -1 = none
file_chosen:
	dc.w	$0000

; 8 rows of 16 bytes, then 8 names of 16, then the number of matches played: these 258 bytes are what a save holds
league_table:
	dcb.b	128,0

; 8 x 16 bytes, by row
league_names:
	dcb.b	128,0

; Matches played, 0-56
league_match:
	dc.w	$0000

; 0-2, saved with the league
league_level:
	dc.w	$0000

; As ball_control, for the league. Saved with it
league_ball_control:
	dcb.b	46,0

; 20 x 16 bytes, for the list on the screen
league_file_names:
	dcb.b	334,0

; Saved by save_exit_sp, used by fatal_exit
exit_stack_pointer:
	dc.w	$0000,$0000

; Long: free memory after the program. The rest is never used
engine_memory:
	dcb.b	78,0

; 1 = switched off with key D
radar_hidden:
	dc.w	$0000

; while set, Esc does not end the half
league_match_flag:
	dc.w	$0000

; Interrupts that were on before the match
saved_intena:
	dc.w	$0000

; Not used here: belonged to the original's loader
player_sheet_file:
	dc.w	$0000,$0000

; Address of the player pictures, 3 planes
player_sheets:
	dc.w	$0000,$0000

; Not used here: belonged to the original's loader
font_file:
	dc.w	$0000,$0000

; Address of the font picture
font_sheet:
	dc.w	$0000,$0000

; Next character goes here
print_x:
	dc.w	$0000

; See print_x
print_y:
	dc.w	$0000

; high byte: 0 small, 1 wide, 2 big, 3 printer, 4 to memory at A3. Low byte: shadow colour, colour
print_style:
	dc.w	$0000

; Next address for style 4
print_memory_pos:
	dc.w	$0000,$0000

; Address of the bitmap for the wide and tall fonts
print_screen:
	dc.w	$0000,$0000

; 0 English, 1 Dutch, 2 French, 3 German, 4 Italian
language:
	dc.w	$0000,$0000,$0000

; Not used here: belonged to the original's loader
pitch_file:
	dc.w	$0000,$0000

; subtract from pitch coordinates for a position in the players layer
draw_offset_x:
	dc.w	$0000,$0000

; See draw_offset_x
draw_offset_y:
	dc.w	$0000,$0000

; Top left corner of the view, 16.16
view_x:
	dc.w	$0000,$0000

; See view_x
view_y:
	dc.w	$0000,$0000

; Address of a long x, long y: a player, the ball, or camera_point
camera_target:
	dc.w	$0000,$0000

; Set by display_init, never read
unused_stagger_1160:
	dc.w	$0000

; As above
unused_stagger_760:
	dc.w	$0000

; As above
unused_stagger_12a:
	dc.w	$0000

; As above
unused_stagger_12b:
	dc.w	$0000

; In tiles, from the map file
pitch_width:
	dc.w	$0000

; In tiles. Only the word is used
pitch_height:
	dcb.b	202,0

; 8 colours, room for 16
pitch_palette:
	dcb.b	32,0

; 8 of the panel's colours
panel_palette:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000

; Address in the pitch buffer of the top left corner of the view
pitch_buffer_view:
	dc.w	$0000,$0000

; Address in the first row of the left edge of the view
pitch_buffer_left:
	dc.w	$0000,$0000

; Start of the pitch buffer
pitch_buffer:
	dc.w	$0000,$0000

; Start of the memory for a match
match_memory:
	dc.w	$0000,$0000

; Bitmap of the players' layer
players_buffer:
	dc.w	$0000,$0000

; Address of the tile pictures
pitch_tiles:
	dc.w	$0000,$0000

; Address of the tile numbers
pitch_map:
	dc.w	$0000,$0000

; Address of the panel picture
panel_picture:
	dc.w	$0000,$0000

; Memory shared by the menu screens and the pitch buffers
menu_memory:
	dc.w	$0000,$0000

; 640 words: sprite frame or tile number -> byte offset in its sheet
frame_offsets:
	dc.w	$0000,$0000

; 1 = drawn. 0 while a keeper or a thrower holds it
ball_visible:
	dc.w	$0000

; Frames before the ball can go out again after hitting the goal
in_goal_timer:
	dc.w	$0000

; 16.16, see docs/DATA.md
ball_x:
	dc.w	$0000,$0000

; Runs along the pitch: 0 = top goal line, 1392 = bottom one
ball_y:
	dc.w	$0000,$0000

; Height
ball_z:
	dc.w	$0000,$0000

; Pixels a frame, 16.16
ball_vx:
	dc.w	$0000,$0000

; As above
ball_vy:
	dc.w	$0000,$0000

; As above, upwards
ball_vz:
	dc.w	$0000,$0000

; Added to ball_vy every frame, dying away
ball_swerve:
	dc.w	$0000,$0000

; Direction 0-7 it moves in
ball_direction:
	dc.w	$0000,$0000

; Speed squared
ball_speed_sq:
	dc.w	$0000,$0000

; Where it went out
ball_out_x:
	dc.w	$0000

; See ball_out_x
ball_out_y:
	dc.w	$0000

; 0 in play, 1 over a side line, 2 over a goal line, 3 goal for A, 4 goal for B
ball_out_state:
	dc.w	$0000

; 0-11: column x 4 + row
ball_zone:
	dc.w	$0000

; Shift: a bounce takes 1 / 2^n of the height speed
surface_bounce:
	dc.w	$0000

; Shift: rolling takes 1 / 2^n of the speed each frame
surface_roll:
	dc.w	$0000

; where a ball going diagonally left, straight or diagonally right would cross the nearer goal line: the keeper stands at the middle one
ball_line_x1:
	dc.w	$0000

; ... straight
ball_line_x2:
	dc.w	$0000

; ... and the other diagonal
ball_line_x3:
	dc.w	$0000

; The ball has bounced off the wall behind the boards
hit_outer_wall:
	dc.w	$0000

; The ball has touched the boards
hit_board:
	dc.w	$0000

; Blit record: long destination, long source, word shift. The other 198 bytes are never used
ball_blit:
	dcb.b	208,0

; The same for the shadow
shadow_blit:
	dcb.b	210,0

; Colour of the dots of the team being updated
radar_planes:
	dc.w	$0000,$0000

; Still counts, but nothing looks at it any more: see tiring_mask
tired_player:
	dc.w	$0000

; Not used here: belonged to the original's loader
tactic_file:
	dc.w	$0000,$0000,$0000

; While team_update runs: distance of the nearest outfield player to the ball
nearest_distance:
	dc.w	$0000,$0000

; ... and of the second
second_distance:
	dc.w	$0000,$0000

; ... and who that is
nearest_player:
	dc.w	$0000,$0000

; ... and the second
second_player:
	dc.w	$0000,$0000

; Frames until he looks for a team mate again, or throws
throw_in_timer:
	dc.w	$0000

; computer_pass_or_dribble: how good the pass was, 0-7
pass_rank_found:
	dc.w	$0000,$0000

; ... and its direction
pass_direction_found:
	dc.w	$0000,$0000

; 0-23: a booked player is not drawn for the last 6
card_flash_timer:
	dc.w	$0000

; 1 = the penalty cross is on the screen
aim_active:
	dc.w	$0000

; Where the cross is
aim_x:
	dc.w	$0000

; See aim_x
aim_y:
	dc.w	$0000

; 2 or -2 pixels a frame
aim_step:
	dc.w	$0000

; Counts while FIRE is held: height of the penalty
aim_power:
	dc.w	$0000

; Blit record of the cross, 10 bytes used
aim_blit:
	dcb.b	210,0

; Frames until the corner is taken
corner_timer:
	dc.w	$0000

; 0-8, index in corner_table. The bytes after the word are never used
corner_type:
	dc.w	$0000

; Direction of the shot that can be bent
shot_direction:
	dc.w	$0000

; Who shot, 0 = nobody
shot_player:
	dc.w	$0000,$0000,$0000

; results of scan_neighbours, one longword per direction 0-7: distance squared to the nearest team mate ...
near_team_distance:
	dcb.b	32,0

; ... and which player that is
near_team_player:
	dcb.b	32,0

; the same for the other side: 8 distances, then 8 players
near_other_distance:
	dcb.b	68,0

; Counts 6 to 0: one player in seven moves his dot
radar_turn:
	dc.w	$0000

; Where the ball's dot is drawn
radar_ball_x:
	dc.w	$0000

; See radar_ball_x
radar_ball_y:
	dc.w	$0000

; 1 or more = on, 0 = off, negative = players still have to remove or draw their dots
radar_state:
	dc.w	$0000

; Top left corner on the screen
radar_x:
	dc.w	$0000

; See radar_x
radar_y:
	dc.w	$0000

; Pitch pixels per radar pixel
radar_scale:
	dc.w	$0000,$0000

; Not used here: belonged to the original's loader
corner_picture_file:
	dc.w	$0000,$0000

; direction 0-7 or -1, then fire: 0 or -1. Mouse port
joystick2:
	dc.w	$0000

; -1 = down
joystick2_fire:
	dc.w	$0000,$0000

; -1 = this press of FIRE has been used. Cleared when it is let go
joystick2_fire_used:
	dc.w	$0000

; Game port
joystick1:
	dc.w	$0000

; -1 = down
joystick1_fire:
	dc.w	$0000,$0000

; The same for joystick 1
joystick1_fire_used:
	dc.w	$0000

; Blit record of the cursor, 10 bytes used
corner_cursor_blit:
	dcb.b	200,0

; Address of the picture, 96 x 96, 3 planes
corner_picture_left:
	dc.w	$0000,$0000

; As above
corner_picture_right:
	dc.w	$0000,$0000

; Where it is on the screen
corner_picture_x:
	dc.w	$0000

; See corner_picture_x
corner_picture_y:
	dc.w	$0000

; Index in rule_table. 0 = play goes on
match_phase:
	dc.w	$0000

; Frames left in this phase
phase_timer:
	dc.w	$0000,$0000,$0000

; Who fetches the ball
throw_in_player:
	dc.w	$0000,$0000

; x and y of a place for the camera to look at, when it is not following a player or the ball
camera_point:
	dc.w	$0000,$0000

; See camera_point
camera_point_y:
	dc.w	$0000,$0000

; match_clock when play was stopped by a foul
stopped_at:
	dc.w	$0000,$0000

; 1 = second half
second_half:
	dc.w	$0000

; 1 = the whistle has gone
time_is_up:
	dc.w	$0000

; x where the camera looks while a player walks off
sent_off_camera:
	dc.w	$0000,$0000

; See sent_off_camera
sent_off_camera_y:
	dc.w	$0000,$0000

; Who takes the corner
corner_player:
	dc.w	$0000,$0000

; Penalty number, 1-5
practice_round:
	dc.w	$0000

; 1 = this one went in
practice_scored:
	dc.w	$0000

; From the referee's record, see referee_table
referee_limit:
	dc.w	$0000

; As above
referee_after_card:
	dc.w	$0000

; As above
referee_after_letoff:
	dc.w	$0000

; As above
referee_foul_chance:
	dc.w	$0000

; Whose number is on the panel, 0 = none
panel_player:
	dc.w	$0000,$0000

; What the panel shows now. Compared with the real value, so only changes are drawn
shown_score_a:
	dc.w	$0000

; As above
shown_score_b:
	dc.w	$0000

; As above
shown_minutes:
	dc.w	$0000

; As above
shown_seconds:
	dc.w	$0000

; Address of a message that takes the place of the clock, 0 = none
standing_message:
	dc.w	$0000,$0000

; Address of a message to show, 0 = none
new_message:
	dc.w	$0000,$0000

; Frames until the clock comes back
message_timer:
	dc.w	$0000

; Copy of the message on the panel, needed to remove it again
shown_message:
	dcb.b	50,0

; Seconds left in this half, the last time the clock was drawn
shown_time:
	dc.w	$0000,$0000

; 0 = team A, 100 = team B: added to every sprite frame number
kit_frame_offset:
	dc.w	$0000

; Strides since he picked the ball up
keeper_steps:
	dc.w	$0000

; Result of team_strength for team A: words speed, accuracy, stamina, -, aggression, keeper
strength_a:
	dcb.b	40,0

; ... and for team B
strength_b:
	dcb.b	40,0

; Goals in match_simulate
simulated_score_a:
	dc.w	$0000

; As above
simulated_score_b:
	dc.w	$0000

; Counted in match_simulate, printed only by draw_card_totals
simulated_red_cards:
	dc.w	$0000,$0000

; Cleared, never read. The four channels have the same variables
ch0_unused:
	dc.w	$0000,$0000,$0000,$0000

; Pitch set by a script word of 200 or more
ch0_set_period:
	dc.w	$0000

; For repeats (-1): back to here
ch0_script_start:
	dc.w	$0000,$0000

; Next word
ch0_script_pos:
	dc.w	$0000,$0000

; Negative while a word is being repeated
ch0_repeat:
	dc.w	$0000

; 1 = playing
ch0_busy:
	dc.w	$0000

; Pitch of the sample that comes next
ch0_next_period:
	dc.w	$0000

; 1 = the script is done, silence at the next interrupt
ch0_ended:
	dc.w	$0000

; 0-63
ch0_volume:
	dc.w	$0000

; Channel 1, see ch0_unused
ch1_unused:
	dc.w	$0000,$0000,$0000,$0000

; Channel 1, see ch0_set_period
ch1_set_period:
	dc.w	$0000

; Channel 1, see ch0_script_start
ch1_script_start:
	dc.w	$0000,$0000

; Channel 1, see ch0_script_pos
ch1_script_pos:
	dc.w	$0000,$0000

; Channel 1, see ch0_repeat
ch1_repeat:
	dc.w	$0000

; Channel 1, see ch0_busy
ch1_busy:
	dc.w	$0000

; Channel 1, see ch0_next_period
ch1_next_period:
	dc.w	$0000

; Channel 1, see ch0_ended
ch1_ended:
	dc.w	$0000

; Channel 1, see ch0_volume
ch1_volume:
	dc.w	$0000

; Channel 2, see ch0_unused
ch2_unused:
	dc.w	$0000,$0000,$0000,$0000

; Channel 2, see ch0_set_period
ch2_set_period:
	dc.w	$0000

; Channel 2, see ch0_script_start
ch2_script_start:
	dc.w	$0000,$0000

; Channel 2, see ch0_script_pos
ch2_script_pos:
	dc.w	$0000,$0000

; Channel 2, see ch0_repeat
ch2_repeat:
	dc.w	$0000

; Channel 2, see ch0_busy
ch2_busy:
	dc.w	$0000

; Channel 2, see ch0_next_period
ch2_next_period:
	dc.w	$0000

; Channel 2, see ch0_ended
ch2_ended:
	dc.w	$0000

; Channel 2, see ch0_volume
ch2_volume:
	dc.w	$0000

; Channel 3, see ch0_unused
ch3_unused:
	dc.w	$0000,$0000,$0000,$0000

; Channel 3, see ch0_set_period
ch3_set_period:
	dc.w	$0000

; Channel 3, see ch0_script_start
ch3_script_start:
	dc.w	$0000,$0000

; Channel 3, see ch0_script_pos
ch3_script_pos:
	dc.w	$0000,$0000

; Channel 3, see ch0_repeat
ch3_repeat:
	dc.w	$0000

; Channel 3, see ch0_busy
ch3_busy:
	dc.w	$0000

; Channel 3, see ch0_next_period
ch3_next_period:
	dc.w	$0000

; Channel 3, see ch0_ended
ch3_ended:
	dc.w	$0000

; Channel 3, see ch0_volume
ch3_volume:
	dc.w	$0000

; Not used here: belonged to the original's loader
sound_file:
	dc.w	$0000,$0000

; Address of the sound file in memory
sound_data:
	dc.w	$0000,$0000

; Address of its table: one offset per sample
sound_table:
	dc.w	$0000,$0000

; Frames, for whatever the keeper is waiting for
keeper_timer:
	dc.w	$0000

; 16.16 pixels a frame sideways
keeper_slide_speed:
	dc.w	$0000,$0000

; How often the keeper has picked up his own ball in a row: from the third time he only kicks it
keeper_collects:
	dc.w	$0000

; Not used here: belonged to the original's loader
dos_base:
	dc.w	$0000,$0000

; Last value of the keyboard register
last_key:
	dc.w	$0000,$0000

	dc.w	$0000,$0000
