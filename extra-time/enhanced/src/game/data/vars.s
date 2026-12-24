; vars.s - variables stored in the file

	dc.w	$7f09,$0d0d,$1b7f,$0000,$002d,$0000,$0000,$0080
	dc.w	$8182,$8384,$8586,$8788,$8900,$0000,$0000,$0000
	dc.w	$0000,$0000,$0000

class_a:
	dc.w	$0000

class_b:
	dc.w	$0000

last_main_choice:
	dc.w	$0000

choice_practice_skills:
	dc.w	$0000

choice_practice_penalties:
	dc.w	$0000

choice_single_game:
	dc.w	$0000

choice_class_computer:
	dc.w	$0000

choice_class_joystick1:
	dc.w	$0000

choice_class_joystick2:
	dc.w	$0000

choice_unused:
	dc.w	$0000

choice_match_length:
	dc.w	$0000

choice_wind:
	dc.w	$0000

choice_pitch_type:
	dc.w	$0000

choice_league_level:
	dc.w	$0000

choice_ball_control:
	dc.w	$0000,$0000

game_block_pointer:
	dc.w	$0000,$0000

fade_speed:
	dc.w	$0000,$0000,$0000

picture_file:
	dc.w	$0000,$0000

menu_last_stick:
	dc.w	$0000

scoreboard_picture:
	dc.w	$0000,$0000

choice_formation_a:
	dc.w	$0000

choice_formation_b:
	dc.w	$0000

name_a:
	dc.w	$0000,$0000

name_b:
	dc.w	$0000,$0000

match_length:
	dc.w	$0000,$0000

first_kick_off:
	dc.w	$0000,$0000

target_palette:
	dc.w	$0000

target_colour1:
	dc.w	$0000

target_colour2:
	dc.w	$0000

target_colour3:
	dc.w	$0000

target_colour4:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000

target_colour10:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000

current_palette:
	dc.w	$0000

current_colour1:
	dcb.b	234,0

name_cursor_shown:
	dc.w	$0000

input_held:
	dc.w	$0000

league_file_count:
	dc.w	$0000

home_row:
	dc.w	$0000

away_row:
	dc.w	$0000

sector_buffer:
	dc.w	$0000,$0000

track_buffer:
	dc.w	$0000,$0000

program_disk_checksum:
	dc.w	$0000,$0000

file_chosen:
	dc.w	$0000

; 8 rows of 16 bytes, then 8 names of 16, then the number of matches played: these 258 bytes are what a save holds
league_table:
	dcb.b	128,0

league_names:
	dcb.b	128,0

league_match:
	dc.w	$0000

league_level:
	dc.w	$0000

league_ball_control:
	dcb.b	46,0

league_file_names:
	dcb.b	334,0

exit_stack_pointer:
	dc.w	$0000,$0000

engine_memory:
	dcb.b	78,0

radar_hidden:
	dc.w	$0000

; while set, Esc does not end the half
league_match_flag:
	dc.w	$0000

saved_intena:
	dc.w	$0000

player_sheet_file:
	dc.w	$0000,$0000

player_sheets:
	dc.w	$0000,$0000

font_file:
	dc.w	$0000,$0000

font_sheet:
	dc.w	$0000,$0000

print_x:
	dc.w	$0000

print_y:
	dc.w	$0000

; high byte: 0 small, 1 wide, 2 big, 3 printer, 4 to memory at A3. Low byte: shadow colour, colour
print_style:
	dc.w	$0000

print_memory_pos:
	dc.w	$0000,$0000

print_screen:
	dc.w	$0000,$0000

language:
	dc.w	$0000,$0000,$0000

pitch_file:
	dc.w	$0000,$0000

; subtract from pitch coordinates for a position in the players layer
draw_offset_x:
	dc.w	$0000,$0000

draw_offset_y:
	dc.w	$0000,$0000

view_x:
	dc.w	$0000,$0000

view_y:
	dc.w	$0000,$0000

camera_target:
	dc.w	$0000,$0000

unused_stagger_1160:
	dc.w	$0000

unused_stagger_760:
	dc.w	$0000

unused_stagger_12a:
	dc.w	$0000

unused_stagger_12b:
	dc.w	$0000

pitch_width:
	dc.w	$0000

pitch_height:
	dcb.b	202,0

pitch_palette:
	dcb.b	32,0

panel_palette:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000

pitch_buffer_view:
	dc.w	$0000,$0000

pitch_buffer_left:
	dc.w	$0000,$0000

pitch_buffer:
	dc.w	$0000,$0000

match_memory:
	dc.w	$0000,$0000

players_buffer:
	dc.w	$0000,$0000

pitch_tiles:
	dc.w	$0000,$0000

pitch_map:
	dc.w	$0000,$0000

panel_picture:
	dc.w	$0000,$0000

menu_memory:
	dc.w	$0000,$0000

; 640 words: sprite frame or tile number -> byte offset in its sheet
frame_offsets:
	dc.w	$0000,$0000

ball_visible:
	dc.w	$0000

in_goal_timer:
	dc.w	$0000

ball_x:
	dc.w	$0000,$0000

ball_y:
	dc.w	$0000,$0000

ball_z:
	dc.w	$0000,$0000

ball_vx:
	dc.w	$0000,$0000

ball_vy:
	dc.w	$0000,$0000

ball_vz:
	dc.w	$0000,$0000

ball_swerve:
	dc.w	$0000,$0000

ball_direction:
	dc.w	$0000,$0000

ball_speed_sq:
	dc.w	$0000,$0000

ball_out_x:
	dc.w	$0000

ball_out_y:
	dc.w	$0000

ball_out_state:
	dc.w	$0000

ball_zone:
	dc.w	$0000

surface_bounce:
	dc.w	$0000

surface_roll:
	dc.w	$0000

; where a ball going diagonally left, straight or diagonally right would cross the nearer goal line: the keeper stands at the middle one
ball_line_x1:
	dc.w	$0000

ball_line_x2:
	dc.w	$0000

ball_line_x3:
	dc.w	$0000

hit_outer_wall:
	dc.w	$0000

hit_board:
	dc.w	$0000

ball_blit:
	dcb.b	208,0

shadow_blit:
	dcb.b	210,0

radar_planes:
	dc.w	$0000,$0000

; counts 50..0; the player whose number it equals tires this frame
tired_player:
	dc.w	$0000

tactic_file:
	dc.w	$0000,$0000,$0000

nearest_distance:
	dc.w	$0000,$0000

second_distance:
	dc.w	$0000,$0000

nearest_player:
	dc.w	$0000,$0000

second_player:
	dc.w	$0000,$0000

throw_in_timer:
	dc.w	$0000

pass_rank_found:
	dc.w	$0000,$0000

pass_direction_found:
	dc.w	$0000,$0000

card_flash_timer:
	dc.w	$0000

aim_active:
	dc.w	$0000

aim_x:
	dc.w	$0000

aim_y:
	dc.w	$0000

aim_step:
	dc.w	$0000

aim_power:
	dc.w	$0000

aim_blit:
	dcb.b	210,0

corner_timer:
	dc.w	$0000

corner_type:
	dc.w	$0000

shot_direction:
	dc.w	$0000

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

radar_turn:
	dc.w	$0000

radar_ball_x:
	dc.w	$0000

radar_ball_y:
	dc.w	$0000

radar_state:
	dc.w	$0000

radar_x:
	dc.w	$0000

radar_y:
	dc.w	$0000

radar_scale:
	dc.w	$0000,$0000

corner_picture_file:
	dc.w	$0000,$0000

; direction 0-7 or -1, then fire: 0 or -1. Mouse port
joystick2:
	dc.w	$0000

joystick2_fire:
	dc.w	$0000,$0000

; -1 = this press of FIRE has been used. Cleared when it is let go
joystick2_fire_used:
	dc.w	$0000

joystick1:
	dc.w	$0000

joystick1_fire:
	dc.w	$0000,$0000

joystick1_fire_used:
	dc.w	$0000

corner_cursor_blit:
	dcb.b	200,0

corner_picture_left:
	dc.w	$0000,$0000

corner_picture_right:
	dc.w	$0000,$0000

corner_picture_x:
	dc.w	$0000

corner_picture_y:
	dc.w	$0000

match_phase:
	dc.w	$0000

phase_timer:
	dc.w	$0000,$0000,$0000

throw_in_player:
	dc.w	$0000,$0000

; x and y of a place for the camera to look at, when it is not following a player or the ball
camera_point:
	dc.w	$0000,$0000

camera_point_y:
	dc.w	$0000,$0000

stopped_at:
	dc.w	$0000,$0000

second_half:
	dc.w	$0000

time_is_up:
	dc.w	$0000

sent_off_camera:
	dc.w	$0000,$0000

sent_off_camera_y:
	dc.w	$0000,$0000

corner_player:
	dc.w	$0000,$0000

practice_round:
	dc.w	$0000

practice_scored:
	dc.w	$0000

referee_limit:
	dc.w	$0000

referee_after_card:
	dc.w	$0000

referee_after_letoff:
	dc.w	$0000

referee_foul_chance:
	dc.w	$0000

panel_player:
	dc.w	$0000,$0000

shown_score_a:
	dc.w	$0000

shown_score_b:
	dc.w	$0000

shown_minutes:
	dc.w	$0000

shown_seconds:
	dc.w	$0000

standing_message:
	dc.w	$0000,$0000

new_message:
	dc.w	$0000,$0000

message_timer:
	dc.w	$0000

shown_message:
	dcb.b	50,0

shown_time:
	dc.w	$0000,$0000

; 0 = team A, 100 = team B: added to every sprite frame number
kit_frame_offset:
	dc.w	$0000

keeper_steps:
	dc.w	$0000

strength_a:
	dcb.b	40,0

strength_b:
	dcb.b	40,0

simulated_score_a:
	dc.w	$0000

simulated_score_b:
	dc.w	$0000

simulated_red_cards:
	dc.w	$0000,$0000

ch0_unused:
	dc.w	$0000,$0000,$0000,$0000

ch0_set_period:
	dc.w	$0000

ch0_script_start:
	dc.w	$0000,$0000

ch0_script_pos:
	dc.w	$0000,$0000

ch0_repeat:
	dc.w	$0000

ch0_busy:
	dc.w	$0000

ch0_next_period:
	dc.w	$0000

ch0_ended:
	dc.w	$0000

ch0_volume:
	dc.w	$0000

ch1_unused:
	dc.w	$0000,$0000,$0000,$0000

ch1_set_period:
	dc.w	$0000

ch1_script_start:
	dc.w	$0000,$0000

ch1_script_pos:
	dc.w	$0000,$0000

ch1_repeat:
	dc.w	$0000

ch1_busy:
	dc.w	$0000

ch1_next_period:
	dc.w	$0000

ch1_ended:
	dc.w	$0000

ch1_volume:
	dc.w	$0000

ch2_unused:
	dc.w	$0000,$0000,$0000,$0000

ch2_set_period:
	dc.w	$0000

ch2_script_start:
	dc.w	$0000,$0000

ch2_script_pos:
	dc.w	$0000,$0000

ch2_repeat:
	dc.w	$0000

ch2_busy:
	dc.w	$0000

ch2_next_period:
	dc.w	$0000

ch2_ended:
	dc.w	$0000

ch2_volume:
	dc.w	$0000

ch3_unused:
	dc.w	$0000,$0000,$0000,$0000

ch3_set_period:
	dc.w	$0000

ch3_script_start:
	dc.w	$0000,$0000

ch3_script_pos:
	dc.w	$0000,$0000

ch3_repeat:
	dc.w	$0000

ch3_busy:
	dc.w	$0000

ch3_next_period:
	dc.w	$0000

ch3_ended:
	dc.w	$0000

ch3_volume:
	dc.w	$0000

sound_file:
	dc.w	$0000,$0000

sound_data:
	dc.w	$0000,$0000

sound_table:
	dc.w	$0000,$0000

keeper_timer:
	dc.w	$0000

keeper_slide_speed:
	dc.w	$0000,$0000

keeper_collects:
	dc.w	$0000

dos_base:
	dc.w	$0000,$0000

last_key:
	dc.w	$0000,$0000

	dc.w	$0000,$0000
