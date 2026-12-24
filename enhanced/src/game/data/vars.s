; vars.s - variables stored in the file

	dc.w	$3920,$7f09,$0d0d,$1b7f,$0000,$002d,$0000,$0000	; 2aec0
	dc.w	$0080,$8182,$8384,$8586,$8788,$8900,$0000,$0000	; 2aed0
	dc.w	$0000,$0000,$0000,$0000             	; 2aee0

class_a:
	dc.w	$0000                               	; 2aee8

class_b:
	dc.w	$0000                               	; 2aeea

last_main_choice:
	dc.w	$0000                               	; 2aeec

choice_practice_skills:
	dc.w	$0000                               	; 2aeee

choice_practice_penalties:
	dc.w	$0000                               	; 2aef0

choice_single_game:
	dc.w	$0000                               	; 2aef2

choice_class_computer:
	dc.w	$0000                               	; 2aef4

choice_class_joystick1:
	dc.w	$0000                               	; 2aef6

choice_class_joystick2:
	dc.w	$0000                               	; 2aef8

choice_unused:
	dc.w	$0000                               	; 2aefa

choice_match_length:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2aefc
	dc.w	$0000,$0000,$0000,$0000             	; 2af0c

game_block_pointer:
	dc.w	$0000,$0000                         	; 2af14

fade_speed:
	dc.w	$0000,$0000,$0000                   	; 2af18

picture_file:
	dc.w	$0000,$0000                         	; 2af1e

menu_last_stick:
	dc.w	$0000                               	; 2af22

scoreboard_picture:
	dc.w	$0000,$0000                         	; 2af24

choice_formation_a:
	dc.w	$0000                               	; 2af28

choice_formation_b:
	dc.w	$0000                               	; 2af2a

name_a:
	dc.w	$0000,$0000                         	; 2af2c

name_b:
	dc.w	$0000,$0000                         	; 2af30

match_length:
	dc.w	$0000,$0000                         	; 2af34

first_kick_off:
	dc.w	$0000,$0000                         	; 2af38

target_palette:
	dc.w	$0000                               	; 2af3c

target_colour1:
	dc.w	$0000                               	; 2af3e

target_colour2:
	dc.w	$0000                               	; 2af40

target_colour3:
	dc.w	$0000                               	; 2af42

target_colour4:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000 	; 2af44

target_colour10:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000 	; 2af50

current_palette:
	dc.w	$0000                               	; 2af5c

current_colour1:
	dcb.b	234,0                               	; 2af5e

name_cursor_shown:
	dc.w	$0000                               	; 2b048

input_held:
	dc.w	$0000                               	; 2b04a

league_file_count:
	dc.w	$0000                               	; 2b04c

home_row:
	dc.w	$0000                               	; 2b04e

away_row:
	dc.w	$0000                               	; 2b050

sector_buffer:
	dc.w	$0000,$0000                         	; 2b052

track_buffer:
	dc.w	$0000,$0000                         	; 2b056

program_disk_checksum:
	dc.w	$0000,$0000                         	; 2b05a

file_chosen:
	dc.w	$0000                               	; 2b05e

; 8 rows of 16 bytes, then 8 names of 16, then the number of matches played: these 258 bytes are what a save holds
league_table:
	dcb.b	128,0                               	; 2b060

league_names:
	dcb.b	128,0                               	; 2b0e0

league_match:
	dcb.b	46,0                                	; 2b160

league_file_names:
	dcb.b	414,0                               	; 2b18e

exit_stack_pointer:
	dc.w	$0000,$0000                         	; 2b32c

engine_memory:
	dcb.b	78,0                                	; 2b330

radar_hidden:
	dc.w	$0000                               	; 2b37e

; while set, Esc does not end the half
league_match_flag:
	dc.w	$0000                               	; 2b380

saved_intena:
	dc.w	$0000                               	; 2b382

player_sheet_file:
	dc.w	$0000,$0000                         	; 2b384

player_sheets:
	dc.w	$0000,$0000                         	; 2b388

font_file:
	dc.w	$0000,$0000                         	; 2b38c

font_sheet:
	dc.w	$0000,$0000                         	; 2b390

print_x:
	dc.w	$0000                               	; 2b394

print_y:
	dc.w	$0000                               	; 2b396

; high byte: 0 small, 1 wide, 2 big, 3 printer, 4 to memory at A3. Low byte: shadow colour, colour
print_style:
	dc.w	$0000                               	; 2b398

print_memory_pos:
	dc.w	$0000,$0000                         	; 2b39a

print_screen:
	dc.w	$0000,$0000                         	; 2b39e

language:
	dc.w	$0000,$0000,$0000                   	; 2b3a2

pitch_file:
	dc.w	$0000,$0000                         	; 2b3a8

; subtract from pitch coordinates for a position in the players layer
draw_offset_x:
	dc.w	$0000,$0000                         	; 2b3ac

draw_offset_y:
	dc.w	$0000,$0000                         	; 2b3b0

view_x:
	dc.w	$0000,$0000                         	; 2b3b4

view_y:
	dc.w	$0000,$0000                         	; 2b3b8

camera_target:
	dc.w	$0000,$0000                         	; 2b3bc

unused_stagger_1160:
	dc.w	$0000                               	; 2b3c0

unused_stagger_760:
	dc.w	$0000                               	; 2b3c2

unused_stagger_12a:
	dc.w	$0000                               	; 2b3c4

unused_stagger_12b:
	dc.w	$0000                               	; 2b3c6

pitch_width:
	dc.w	$0000                               	; 2b3c8

pitch_height:
	dcb.b	202,0                               	; 2b3ca

pitch_palette:
	dcb.b	32,0                                	; 2b494

panel_palette:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2b4b4

pitch_buffer_view:
	dc.w	$0000,$0000                         	; 2b4c4

pitch_buffer_left:
	dc.w	$0000,$0000                         	; 2b4c8

pitch_buffer:
	dc.w	$0000,$0000                         	; 2b4cc

match_memory:
	dc.w	$0000,$0000                         	; 2b4d0

players_buffer:
	dc.w	$0000,$0000                         	; 2b4d4

pitch_tiles:
	dc.w	$0000,$0000                         	; 2b4d8

pitch_map:
	dc.w	$0000,$0000                         	; 2b4dc

panel_picture:
	dc.w	$0000,$0000                         	; 2b4e0

menu_memory:
	dc.w	$0000,$0000                         	; 2b4e4

; 640 words: sprite frame or tile number -> byte offset in its sheet
frame_offsets:
	dc.w	$0000,$0000                         	; 2b4e8

ball_visible:
	dc.w	$0000                               	; 2b4ec

in_goal_timer:
	dc.w	$0000                               	; 2b4ee

ball_x:
	dc.w	$0000,$0000                         	; 2b4f0

ball_y:
	dc.w	$0000,$0000                         	; 2b4f4

ball_z:
	dc.w	$0000,$0000                         	; 2b4f8

ball_vx:
	dc.w	$0000,$0000                         	; 2b4fc

ball_vy:
	dc.w	$0000,$0000                         	; 2b500

ball_vz:
	dc.w	$0000,$0000                         	; 2b504

ball_swerve:
	dc.w	$0000,$0000                         	; 2b508

ball_direction:
	dc.w	$0000,$0000                         	; 2b50c

ball_speed_sq:
	dc.w	$0000,$0000                         	; 2b510

ball_out_x:
	dc.w	$0000                               	; 2b514

ball_out_y:
	dc.w	$0000                               	; 2b516

ball_out_state:
	dc.w	$0000                               	; 2b518

ball_zone:
	dc.w	$0000                               	; 2b51a

; where a ball going diagonally left, straight or diagonally right would cross the nearer goal line: the keeper stands at the middle one
ball_line_x1:
	dc.w	$0000                               	; 2b51c

ball_line_x2:
	dc.w	$0000                               	; 2b51e

ball_line_x3:
	dc.w	$0000                               	; 2b520

hit_outer_wall:
	dc.w	$0000                               	; 2b522

hit_board:
	dc.w	$0000                               	; 2b524

ball_blit:
	dcb.b	208,0                               	; 2b526

shadow_blit:
	dcb.b	210,0                               	; 2b5f6

radar_planes:
	dc.w	$0000,$0000                         	; 2b6c8

; counts 50..0; the player whose number it equals tires this frame
tired_player:
	dc.w	$0000                               	; 2b6cc

tactic_file:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2b6ce
	dc.w	$0000,$0000,$0000,$0000,$0000       	; 2b6de

nearest_distance:
	dc.w	$0000,$0000                         	; 2b6e8

second_distance:
	dc.w	$0000,$0000                         	; 2b6ec

nearest_player:
	dc.w	$0000,$0000                         	; 2b6f0

second_player:
	dc.w	$0000,$0000                         	; 2b6f4

throw_in_timer:
	dc.w	$0000                               	; 2b6f8

pass_rank_found:
	dc.w	$0000,$0000                         	; 2b6fa

pass_direction_found:
	dc.w	$0000,$0000                         	; 2b6fe

card_flash_timer:
	dc.w	$0000                               	; 2b702

aim_active:
	dc.w	$0000                               	; 2b704

aim_x:
	dc.w	$0000                               	; 2b706

aim_y:
	dc.w	$0000                               	; 2b708

aim_step:
	dc.w	$0000                               	; 2b70a

aim_power:
	dc.w	$0000                               	; 2b70c

aim_blit:
	dcb.b	210,0                               	; 2b70e

corner_timer:
	dc.w	$0000                               	; 2b7e0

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

radar_turn:
	dc.w	$0000                               	; 2b87c

radar_ball_x:
	dc.w	$0000                               	; 2b87e

radar_ball_y:
	dc.w	$0000                               	; 2b880

radar_state:
	dc.w	$0000                               	; 2b882

radar_x:
	dc.w	$0000                               	; 2b884

radar_y:
	dc.w	$0000                               	; 2b886

radar_scale:
	dc.w	$0000,$0000                         	; 2b888

corner_picture_file:
	dc.w	$0000,$0000                         	; 2b88c

; direction 0-7 or -1, then fire: 0 or -1. Mouse port
joystick2:
	dc.w	$0000                               	; 2b890

joystick2_fire:
	dc.w	$0000                               	; 2b892

joystick1:
	dc.w	$0000                               	; 2b894

joystick1_fire:
	dc.w	$0000                               	; 2b896

corner_cursor_blit:
	dcb.b	200,0                               	; 2b898

corner_picture_left:
	dc.w	$0000,$0000                         	; 2b960

corner_picture_right:
	dc.w	$0000,$0000                         	; 2b964

corner_picture_x:
	dc.w	$0000                               	; 2b968

corner_picture_y:
	dc.w	$0000                               	; 2b96a

match_phase:
	dc.w	$0000                               	; 2b96c

phase_timer:
	dc.w	$0000,$0000,$0000                   	; 2b96e

throw_in_player:
	dc.w	$0000,$0000                         	; 2b974

; x and y of a place for the camera to look at, when it is not following a player or the ball
camera_point:
	dc.w	$0000,$0000                         	; 2b978

camera_point_y:
	dc.w	$0000,$0000                         	; 2b97c

stopped_at:
	dc.w	$0000,$0000                         	; 2b980

second_half:
	dc.w	$0000                               	; 2b984

time_is_up:
	dc.w	$0000                               	; 2b986

sent_off_camera:
	dc.w	$0000,$0000                         	; 2b988

sent_off_camera_y:
	dc.w	$0000,$0000                         	; 2b98c

corner_player:
	dc.w	$0000,$0000                         	; 2b990

practice_round:
	dc.w	$0000                               	; 2b994

practice_scored:
	dc.w	$0000                               	; 2b996

referee_limit:
	dc.w	$0000                               	; 2b998

referee_after_card:
	dc.w	$0000                               	; 2b99a

referee_after_letoff:
	dc.w	$0000                               	; 2b99c

referee_foul_chance:
	dc.w	$0000                               	; 2b99e

panel_player:
	dc.w	$0000,$0000                         	; 2b9a0

shown_score_a:
	dc.w	$0000                               	; 2b9a4

shown_score_b:
	dc.w	$0000                               	; 2b9a6

shown_minutes:
	dc.w	$0000                               	; 2b9a8

shown_seconds:
	dc.w	$0000                               	; 2b9aa

new_message:
	dc.w	$0000,$0000                         	; 2b9ac

message_timer:
	dc.w	$0000                               	; 2b9b0

shown_message:
	dcb.b	50,0                                	; 2b9b2

shown_time:
	dc.w	$0000,$0000                         	; 2b9e4

; 0 = team A, 100 = team B: added to every sprite frame number
kit_frame_offset:
	dc.w	$0000                               	; 2b9e8

keeper_steps:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2b9ea
	dc.w	$0000,$0000,$0000                   	; 2b9fa

strength_a:
	dcb.b	40,0                                	; 2ba00

strength_b:
	dcb.b	40,0                                	; 2ba28

simulated_score_a:
	dc.w	$0000                               	; 2ba50

simulated_score_b:
	dc.w	$0000                               	; 2ba52

simulated_red_cards:
	dc.w	$0000,$0000                         	; 2ba54

ch0_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba58

ch0_set_period:
	dc.w	$0000                               	; 2ba60

ch0_script_start:
	dc.w	$0000,$0000                         	; 2ba62

ch0_script_pos:
	dc.w	$0000,$0000                         	; 2ba66

ch0_repeat:
	dc.w	$0000                               	; 2ba6a

ch0_busy:
	dc.w	$0000                               	; 2ba6c

ch0_next_period:
	dc.w	$0000                               	; 2ba6e

ch0_ended:
	dc.w	$0000                               	; 2ba70

ch0_volume:
	dc.w	$0000                               	; 2ba72

ch1_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba74

ch1_set_period:
	dc.w	$0000                               	; 2ba7c

ch1_script_start:
	dc.w	$0000,$0000                         	; 2ba7e

ch1_script_pos:
	dc.w	$0000,$0000                         	; 2ba82

ch1_repeat:
	dc.w	$0000                               	; 2ba86

ch1_busy:
	dc.w	$0000                               	; 2ba88

ch1_next_period:
	dc.w	$0000                               	; 2ba8a

ch1_ended:
	dc.w	$0000                               	; 2ba8c

ch1_volume:
	dc.w	$0000                               	; 2ba8e

ch2_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba90

ch2_set_period:
	dc.w	$0000                               	; 2ba98

ch2_script_start:
	dc.w	$0000,$0000                         	; 2ba9a

ch2_script_pos:
	dc.w	$0000,$0000                         	; 2ba9e

ch2_repeat:
	dc.w	$0000                               	; 2baa2

ch2_busy:
	dc.w	$0000                               	; 2baa4

ch2_next_period:
	dc.w	$0000                               	; 2baa6

ch2_ended:
	dc.w	$0000                               	; 2baa8

ch2_volume:
	dc.w	$0000                               	; 2baaa

ch3_unused:
	dc.w	$0000,$0000,$0000,$0000             	; 2baac

ch3_set_period:
	dc.w	$0000                               	; 2bab4

ch3_script_start:
	dc.w	$0000,$0000                         	; 2bab6

ch3_script_pos:
	dc.w	$0000,$0000                         	; 2baba

ch3_repeat:
	dc.w	$0000                               	; 2babe

ch3_busy:
	dc.w	$0000                               	; 2bac0

ch3_next_period:
	dc.w	$0000                               	; 2bac2

ch3_ended:
	dc.w	$0000                               	; 2bac4

ch3_volume:
	dc.w	$0000                               	; 2bac6

sound_file:
	dc.w	$0000,$0000                         	; 2bac8

sound_data:
	dc.w	$0000,$0000                         	; 2bacc

sound_table:
	dc.w	$0000,$0000                         	; 2bad0

keeper_timer:
	dc.w	$0000                               	; 2bad4

keeper_slide_speed:
	dc.w	$0000,$0000,$0000                   	; 2bad6

dos_base:
	dc.w	$0000,$0000                         	; 2badc

last_key:
	dc.w	$0000,$0000                         	; 2bae0

	dc.w	$0000,$0000                         	; 2bae4
