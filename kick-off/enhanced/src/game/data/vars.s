; vars.s - variables stored in the file

	dc.w	$3920,$7f09,$0d0d,$1b7f,$0000,$002d,$0000,$0000	; 2aec0
	dc.w	$0080,$8182,$8384,$8586,$8788,$8900,$0000,$0000	; 2aed0
	dc.w	$0000,$0000,$0000,$0000             	; 2aee0

; 0 International, 1 National League, 2 Reserve, 3 Youth, 4 Sunday League
class_a:
	dc.w	$0000                               	; 2aee8

; Class of team B
class_b:
	dc.w	$0000                               	; 2aeea

; The main menu starts on the choice made last
last_main_choice:
	dc.w	$0000                               	; 2aeec

; Each menu starts on the choice made last
choice_practice_skills:
	dc.w	$0000                               	; 2aeee

; As above
choice_practice_penalties:
	dc.w	$0000                               	; 2aef0

; As above
choice_single_game:
	dc.w	$0000                               	; 2aef2

; As above
choice_class_computer:
	dc.w	$0000                               	; 2aef4

; As above
choice_class_joystick1:
	dc.w	$0000                               	; 2aef6

; As above
choice_class_joystick2:
	dc.w	$0000                               	; 2aef8

; Cleared, never read
choice_unused:
	dc.w	$0000                               	; 2aefa

; As choice_practice_skills. The 22 bytes after the word are never used
choice_match_length:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2aefc
	dc.w	$0000,$0000,$0000,$0000             	; 2af0c

; Address of game_block
game_block_pointer:
	dc.w	$0000,$0000                         	; 2af14

; Frames per step of fade_to, minus 1. The 4 bytes after the word are never used
fade_speed:
	dc.w	$0000,$0000,$0000                   	; 2af18

; Not used here: belonged to the original's loader
picture_file:
	dc.w	$0000,$0000                         	; 2af1e

; Stick direction at the last look, so that one push moves one choice
menu_last_stick:
	dc.w	$0000                               	; 2af22

; Address of the scoreboard, unpacked, 4 planes
scoreboard_picture:
	dc.w	$0000,$0000                         	; 2af24

; The menu starts on the formation chosen last
choice_formation_a:
	dc.w	$0000                               	; 2af28

; As above
choice_formation_b:
	dc.w	$0000                               	; 2af2a

; Address of team A's name
name_a:
	dc.w	$0000,$0000                         	; 2af2c

; Address of team B's name
name_b:
	dc.w	$0000,$0000                         	; 2af30

; Frames in each half
match_length:
	dc.w	$0000,$0000                         	; 2af34

; kick_off_team of the first half. The other side starts the second
first_kick_off:
	dc.w	$0000,$0000                         	; 2af38

; 16 colours that fade_to_palette goes to
target_palette:
	dc.w	$0000                               	; 2af3c

; One label for each colour the code changes by itself
target_colour1:
	dc.w	$0000                               	; 2af3e

; Headings
target_colour2:
	dc.w	$0000                               	; 2af40

; Choices
target_colour3:
	dc.w	$0000                               	; 2af42

; The board
target_colour4:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000 	; 2af44

; The choice under the cursor
target_colour10:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000 	; 2af50

; 16 colours on the screen now
current_palette:
	dc.w	$0000                               	; 2af5c

; The rest of current_palette. Only 30 bytes are used
current_colour1:
	dcb.b	234,0                               	; 2af5e

; 1 = the asterisk is showing
name_cursor_shown:
	dc.w	$0000                               	; 2b048

; FIRE or stick still held from before
input_held:
	dc.w	$0000                               	; 2b04a

; Leagues found on the disk
league_file_count:
	dc.w	$0000                               	; 2b04c

; Row in league_table of the home team
home_row:
	dc.w	$0000                               	; 2b04e

; ... and of the away team
away_row:
	dc.w	$0000                               	; 2b050

; Address of 512 bytes
sector_buffer:
	dc.w	$0000,$0000                         	; 2b052

; Address of the raw track for the floppy driver
track_buffer:
	dc.w	$0000,$0000                         	; 2b056

; Not used here: belonged to the original's loader
program_disk_checksum:
	dc.w	$0000,$0000                         	; 2b05a

; League number picked with the stick, -1 = none
file_chosen:
	dc.w	$0000                               	; 2b05e

; 8 rows of 16 bytes, then 8 names of 16, then the number of matches played: these 258 bytes are what a save holds
league_table:
	dcb.b	128,0                               	; 2b060

; 8 x 16 bytes, by row
league_names:
	dcb.b	128,0                               	; 2b0e0

; Matches played, 0-56. Only the word is used
league_match:
	dcb.b	46,0                                	; 2b160

; 20 x 16 bytes, for the list on the screen
league_file_names:
	dcb.b	414,0                               	; 2b18e

; Saved by save_exit_sp, used by fatal_exit
exit_stack_pointer:
	dc.w	$0000,$0000                         	; 2b32c

; Long: free memory after the program. The rest is never used
engine_memory:
	dcb.b	78,0                                	; 2b330

; 1 = switched off with key D
radar_hidden:
	dc.w	$0000                               	; 2b37e

; while set, Esc does not end the half
league_match_flag:
	dc.w	$0000                               	; 2b380

; Interrupts that were on before the match
saved_intena:
	dc.w	$0000                               	; 2b382

; Not used here: belonged to the original's loader
player_sheet_file:
	dc.w	$0000,$0000                         	; 2b384

; Address of the player pictures, 3 planes
player_sheets:
	dc.w	$0000,$0000                         	; 2b388

; Not used here: belonged to the original's loader
font_file:
	dc.w	$0000,$0000                         	; 2b38c

; Address of the font picture
font_sheet:
	dc.w	$0000,$0000                         	; 2b390

; Next character goes here
print_x:
	dc.w	$0000                               	; 2b394

; See print_x
print_y:
	dc.w	$0000                               	; 2b396

; high byte: 0 small, 1 wide, 2 big, 3 printer, 4 to memory at A3. Low byte: shadow colour, colour
print_style:
	dc.w	$0000                               	; 2b398

; Next address for style 4
print_memory_pos:
	dc.w	$0000,$0000                         	; 2b39a

; Address of the bitmap for the wide and tall fonts
print_screen:
	dc.w	$0000,$0000                         	; 2b39e

; 0 English, 1 Dutch, 2 French, 3 German, 4 Italian
language:
	dc.w	$0000,$0000,$0000                   	; 2b3a2

; Not used here: belonged to the original's loader
pitch_file:
	dc.w	$0000,$0000                         	; 2b3a8

; subtract from pitch coordinates for a position in the players layer
draw_offset_x:
	dc.w	$0000,$0000                         	; 2b3ac

; See draw_offset_x
draw_offset_y:
	dc.w	$0000,$0000                         	; 2b3b0

; Top left corner of the view, 16.16
view_x:
	dc.w	$0000,$0000                         	; 2b3b4

; See view_x
view_y:
	dc.w	$0000,$0000                         	; 2b3b8

; Address of a long x, long y: a player, the ball, or camera_point
camera_target:
	dc.w	$0000,$0000                         	; 2b3bc

; Set by display_init, never read
unused_stagger_1160:
	dc.w	$0000                               	; 2b3c0

; As above
unused_stagger_760:
	dc.w	$0000                               	; 2b3c2

; As above
unused_stagger_12a:
	dc.w	$0000                               	; 2b3c4

; As above
unused_stagger_12b:
	dc.w	$0000                               	; 2b3c6

; In tiles, from the map file
pitch_width:
	dc.w	$0000                               	; 2b3c8

; In tiles. Only the word is used
pitch_height:
	dcb.b	202,0                               	; 2b3ca

; 8 colours, room for 16
pitch_palette:
	dcb.b	32,0                                	; 2b494

; 8 of the panel's colours
panel_palette:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2b4b4

; Address in the pitch buffer of the top left corner of the view
pitch_buffer_view:
	dc.w	$0000,$0000                         	; 2b4c4

; Address in the first row of the left edge of the view
pitch_buffer_left:
	dc.w	$0000,$0000                         	; 2b4c8

; Start of the pitch buffer
pitch_buffer:
	dc.w	$0000,$0000                         	; 2b4cc

; Start of the memory for a match
match_memory:
	dc.w	$0000,$0000                         	; 2b4d0

; Bitmap of the players' layer
players_buffer:
	dc.w	$0000,$0000                         	; 2b4d4

; Address of the tile pictures
pitch_tiles:
	dc.w	$0000,$0000                         	; 2b4d8

; Address of the tile numbers
pitch_map:
	dc.w	$0000,$0000                         	; 2b4dc

; Address of the panel picture
panel_picture:
	dc.w	$0000,$0000                         	; 2b4e0

; Memory shared by the menu screens and the pitch buffers
menu_memory:
	dc.w	$0000,$0000                         	; 2b4e4

; 640 words: sprite frame or tile number -> byte offset in its sheet
frame_offsets:
	dc.w	$0000,$0000                         	; 2b4e8

; 1 = drawn. 0 while a keeper or a thrower holds it
ball_visible:
	dc.w	$0000                               	; 2b4ec

; Frames before the ball can go out again after hitting the goal
in_goal_timer:
	dc.w	$0000                               	; 2b4ee

; 16.16, see docs/DATA.md
ball_x:
	dc.w	$0000,$0000                         	; 2b4f0

; Runs along the pitch: 0 = top goal line, 1392 = bottom one
ball_y:
	dc.w	$0000,$0000                         	; 2b4f4

; Height
ball_z:
	dc.w	$0000,$0000                         	; 2b4f8

; Pixels a frame, 16.16
ball_vx:
	dc.w	$0000,$0000                         	; 2b4fc

; As above
ball_vy:
	dc.w	$0000,$0000                         	; 2b500

; As above, upwards
ball_vz:
	dc.w	$0000,$0000                         	; 2b504

; Added to ball_vy every frame, dying away
ball_swerve:
	dc.w	$0000,$0000                         	; 2b508

; Direction 0-7 it moves in
ball_direction:
	dc.w	$0000,$0000                         	; 2b50c

; Speed squared
ball_speed_sq:
	dc.w	$0000,$0000                         	; 2b510

; Where it went out
ball_out_x:
	dc.w	$0000                               	; 2b514

; See ball_out_x
ball_out_y:
	dc.w	$0000                               	; 2b516

; 0 in play, 1 over a side line, 2 over a goal line, 3 goal for A, 4 goal for B
ball_out_state:
	dc.w	$0000                               	; 2b518

; 0-11: column x 4 + row
ball_zone:
	dc.w	$0000                               	; 2b51a

; where a ball going diagonally left, straight or diagonally right would cross the nearer goal line: the keeper stands at the middle one
ball_line_x1:
	dc.w	$0000                               	; 2b51c

; ... straight
ball_line_x2:
	dc.w	$0000                               	; 2b51e

; ... and the other diagonal
ball_line_x3:
	dc.w	$0000                               	; 2b520

; The ball has bounced off the wall behind the boards
hit_outer_wall:
	dc.w	$0000                               	; 2b522

; The ball has touched the boards
hit_board:
	dc.w	$0000                               	; 2b524

; Blit record: long destination, long source, word shift. The other 198 bytes are never used
ball_blit:
	dcb.b	208,0                               	; 2b526

; The same for the shadow
shadow_blit:
	dcb.b	210,0                               	; 2b5f6

; Colour of the dots of the team being updated
radar_planes:
	dc.w	$0000,$0000                         	; 2b6c8

; counts 50..0; the player whose number it equals tires this frame
tired_player:
	dc.w	$0000                               	; 2b6cc

; Not used here: belonged to the original's loader
tactic_file:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2b6ce
	dc.w	$0000,$0000,$0000,$0000,$0000       	; 2b6de

; While team_update runs: distance of the nearest outfield player to the ball
nearest_distance:
	dc.w	$0000,$0000                         	; 2b6e8

; ... and of the second
second_distance:
	dc.w	$0000,$0000                         	; 2b6ec

; ... and who that is
nearest_player:
	dc.w	$0000,$0000                         	; 2b6f0

; ... and the second
second_player:
	dc.w	$0000,$0000                         	; 2b6f4

; Frames until he looks for a team mate again, or throws
throw_in_timer:
	dc.w	$0000                               	; 2b6f8

; computer_pass_or_dribble: how good the pass was, 0-7
pass_rank_found:
	dc.w	$0000,$0000                         	; 2b6fa

; ... and its direction
pass_direction_found:
	dc.w	$0000,$0000                         	; 2b6fe

; 0-23: a booked player is not drawn for the last 6
card_flash_timer:
	dc.w	$0000                               	; 2b702

; 1 = the penalty cross is on the screen
aim_active:
	dc.w	$0000                               	; 2b704

; Where the cross is
aim_x:
	dc.w	$0000                               	; 2b706

; See aim_x
aim_y:
	dc.w	$0000                               	; 2b708

; 2 or -2 pixels a frame
aim_step:
	dc.w	$0000                               	; 2b70a

; Counts while FIRE is held: height of the penalty
aim_power:
	dc.w	$0000                               	; 2b70c

; Blit record of the cross, 10 bytes used
aim_blit:
	dcb.b	210,0                               	; 2b70e

; Frames until the corner is taken
corner_timer:
	dc.w	$0000                               	; 2b7e0

; 0-8, index in corner_table. The bytes after the word are never used
corner_type:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2b7e2
	dc.w	$0000,$0000,$0000                   	; 2b7f2

; results of scan_neighbours, one longword per direction 0-7: distance squared to the nearest team mate ...
near_team_distance:
	dcb.b	32,0                                	; 2b7f8

; ... and which player that is
near_team_player:
	dcb.b	32,0                                	; 2b818

; the same for the other side: 8 distances, then 8 players
near_other_distance:
	dcb.b	68,0                                	; 2b838

; Counts 6 to 0: one player in seven moves his dot
radar_turn:
	dc.w	$0000                               	; 2b87c

; Where the ball's dot is drawn
radar_ball_x:
	dc.w	$0000                               	; 2b87e

; See radar_ball_x
radar_ball_y:
	dc.w	$0000                               	; 2b880

; 1 or more = on, 0 = off, negative = players still have to remove or draw their dots
radar_state:
	dc.w	$0000                               	; 2b882

; Top left corner on the screen
radar_x:
	dc.w	$0000                               	; 2b884

; See radar_x
radar_y:
	dc.w	$0000                               	; 2b886

; Pitch pixels per radar pixel
radar_scale:
	dc.w	$0000,$0000                         	; 2b888

; Not used here: belonged to the original's loader
corner_picture_file:
	dc.w	$0000,$0000                         	; 2b88c

; direction 0-7 or -1, then fire: 0 or -1. Mouse port
joystick2:
	dc.w	$0000                               	; 2b890

; -1 = down
joystick2_fire:
	dc.w	$0000                               	; 2b892

; Game port
joystick1:
	dc.w	$0000                               	; 2b894

; -1 = down
joystick1_fire:
	dc.w	$0000                               	; 2b896

; Blit record of the cursor, 10 bytes used
corner_cursor_blit:
	dcb.b	200,0                               	; 2b898

; Address of the picture, 96 x 96, 3 planes
corner_picture_left:
	dc.w	$0000,$0000                         	; 2b960

; As above
corner_picture_right:
	dc.w	$0000,$0000                         	; 2b964

; Where it is on the screen
corner_picture_x:
	dc.w	$0000                               	; 2b968

; See corner_picture_x
corner_picture_y:
	dc.w	$0000                               	; 2b96a

; Index in rule_table. 0 = play goes on
match_phase:
	dc.w	$0000                               	; 2b96c

; Frames left in this phase
phase_timer:
	dc.w	$0000,$0000,$0000                   	; 2b96e

; Who fetches the ball
throw_in_player:
	dc.w	$0000,$0000                         	; 2b974

; x and y of a place for the camera to look at, when it is not following a player or the ball
camera_point:
	dc.w	$0000,$0000                         	; 2b978

; See camera_point
camera_point_y:
	dc.w	$0000,$0000                         	; 2b97c

; match_clock when play was stopped by a foul
stopped_at:
	dc.w	$0000,$0000                         	; 2b980

; 1 = second half
second_half:
	dc.w	$0000                               	; 2b984

; 1 = the whistle has gone
time_is_up:
	dc.w	$0000                               	; 2b986

; x where the camera looks while a player walks off
sent_off_camera:
	dc.w	$0000,$0000                         	; 2b988

; See sent_off_camera
sent_off_camera_y:
	dc.w	$0000,$0000                         	; 2b98c

; Who takes the corner
corner_player:
	dc.w	$0000,$0000                         	; 2b990

; Penalty number, 1-5
practice_round:
	dc.w	$0000                               	; 2b994

; 1 = this one went in
practice_scored:
	dc.w	$0000                               	; 2b996

; From the referee's record, see referee_table
referee_limit:
	dc.w	$0000                               	; 2b998

; As above
referee_after_card:
	dc.w	$0000                               	; 2b99a

; As above
referee_after_letoff:
	dc.w	$0000                               	; 2b99c

; As above
referee_foul_chance:
	dc.w	$0000                               	; 2b99e

; Whose number is on the panel, 0 = none
panel_player:
	dc.w	$0000,$0000                         	; 2b9a0

; What the panel shows now. Compared with the real value, so only changes are drawn
shown_score_a:
	dc.w	$0000                               	; 2b9a4

; As above
shown_score_b:
	dc.w	$0000                               	; 2b9a6

; As above
shown_minutes:
	dc.w	$0000                               	; 2b9a8

; As above
shown_seconds:
	dc.w	$0000                               	; 2b9aa

; Address of a message to show, 0 = none
new_message:
	dc.w	$0000,$0000                         	; 2b9ac

; Frames until the clock comes back
message_timer:
	dc.w	$0000                               	; 2b9b0

; Copy of the message on the panel, needed to remove it again
shown_message:
	dcb.b	50,0                                	; 2b9b2

; Seconds left in this half, the last time the clock was drawn
shown_time:
	dc.w	$0000,$0000                         	; 2b9e4

; 0 = team A, 100 = team B: added to every sprite frame number
kit_frame_offset:
	dc.w	$0000                               	; 2b9e8

; Strides since he picked the ball up
keeper_steps:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2b9ea
	dc.w	$0000,$0000,$0000                   	; 2b9fa

; Result of team_strength for team A: words speed, accuracy, stamina, -, aggression, keeper
strength_a:
	dcb.b	40,0                                	; 2ba00

; ... and for team B
strength_b:
	dcb.b	40,0                                	; 2ba28

; Goals in match_simulate
simulated_score_a:
	dc.w	$0000                               	; 2ba50

; As above
simulated_score_b:
	dc.w	$0000                               	; 2ba52

; Counted in match_simulate, printed only by draw_card_totals
simulated_red_cards:
	dc.w	$0000,$0000                         	; 2ba54

; Cleared, never read. The four channels have the same variables
ch0_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba58

; Pitch set by a script word of 200 or more
ch0_set_period:
	dc.w	$0000                               	; 2ba60

; For repeats (-1): back to here
ch0_script_start:
	dc.w	$0000,$0000                         	; 2ba62

; Next word
ch0_script_pos:
	dc.w	$0000,$0000                         	; 2ba66

; Negative while a word is being repeated
ch0_repeat:
	dc.w	$0000                               	; 2ba6a

; 1 = playing
ch0_busy:
	dc.w	$0000                               	; 2ba6c

; Pitch of the sample that comes next
ch0_next_period:
	dc.w	$0000                               	; 2ba6e

; 1 = the script is done, silence at the next interrupt
ch0_ended:
	dc.w	$0000                               	; 2ba70

; 0-63
ch0_volume:
	dc.w	$0000                               	; 2ba72

; Channel 1, see ch0_unused
ch1_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba74

; Channel 1, see ch0_set_period
ch1_set_period:
	dc.w	$0000                               	; 2ba7c

; Channel 1, see ch0_script_start
ch1_script_start:
	dc.w	$0000,$0000                         	; 2ba7e

; Channel 1, see ch0_script_pos
ch1_script_pos:
	dc.w	$0000,$0000                         	; 2ba82

; Channel 1, see ch0_repeat
ch1_repeat:
	dc.w	$0000                               	; 2ba86

; Channel 1, see ch0_busy
ch1_busy:
	dc.w	$0000                               	; 2ba88

; Channel 1, see ch0_next_period
ch1_next_period:
	dc.w	$0000                               	; 2ba8a

; Channel 1, see ch0_ended
ch1_ended:
	dc.w	$0000                               	; 2ba8c

; Channel 1, see ch0_volume
ch1_volume:
	dc.w	$0000                               	; 2ba8e

; Channel 2, see ch0_unused
ch2_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba90

; Channel 2, see ch0_set_period
ch2_set_period:
	dc.w	$0000                               	; 2ba98

; Channel 2, see ch0_script_start
ch2_script_start:
	dc.w	$0000,$0000                         	; 2ba9a

; Channel 2, see ch0_script_pos
ch2_script_pos:
	dc.w	$0000,$0000                         	; 2ba9e

; Channel 2, see ch0_repeat
ch2_repeat:
	dc.w	$0000                               	; 2baa2

; Channel 2, see ch0_busy
ch2_busy:
	dc.w	$0000                               	; 2baa4

; Channel 2, see ch0_next_period
ch2_next_period:
	dc.w	$0000                               	; 2baa6

; Channel 2, see ch0_ended
ch2_ended:
	dc.w	$0000                               	; 2baa8

; Channel 2, see ch0_volume
ch2_volume:
	dc.w	$0000                               	; 2baaa

; Channel 3, see ch0_unused
ch3_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2baac

; Channel 3, see ch0_set_period
ch3_set_period:
	dc.w	$0000                               	; 2bab4

; Channel 3, see ch0_script_start
ch3_script_start:
	dc.w	$0000,$0000                         	; 2bab6

; Channel 3, see ch0_script_pos
ch3_script_pos:
	dc.w	$0000,$0000                         	; 2baba

; Channel 3, see ch0_repeat
ch3_repeat:
	dc.w	$0000                               	; 2babe

; Channel 3, see ch0_busy
ch3_busy:
	dc.w	$0000                               	; 2bac0

; Channel 3, see ch0_next_period
ch3_next_period:
	dc.w	$0000                               	; 2bac2

; Channel 3, see ch0_ended
ch3_ended:
	dc.w	$0000                               	; 2bac4

; Channel 3, see ch0_volume
ch3_volume:
	dc.w	$0000                               	; 2bac6

; Not used here: belonged to the original's loader
sound_file:
	dc.w	$0000,$0000                         	; 2bac8

; Address of the sound file in memory
sound_data:
	dc.w	$0000,$0000                         	; 2bacc

; Address of its table: one offset per sample
sound_table:
	dc.w	$0000,$0000                         	; 2bad0

; Frames, for whatever the keeper is waiting for
keeper_timer:
	dc.w	$0000                               	; 2bad4

; 16.16 pixels a frame sideways
keeper_slide_speed:
	dc.w	$0000,$0000,$0000                   	; 2bad6

; Not used here: belonged to the original's loader
dos_base:
	dc.w	$0000,$0000                         	; 2badc

; Last value of the keyboard register
last_key:
	dc.w	$0000,$0000                         	; 2bae0

	dc.w	$0000,$0000                         	; 2bae4
