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

dat_2aeee:
	dc.w	$0000                               	; 2aeee

dat_2aef0:
	dc.w	$0000                               	; 2aef0

dat_2aef2:
	dc.w	$0000                               	; 2aef2

dat_2aef4:
	dc.w	$0000                               	; 2aef4

dat_2aef6:
	dc.w	$0000                               	; 2aef6

dat_2aef8:
	dc.w	$0000                               	; 2aef8

dat_2aefa:
	dc.w	$0000                               	; 2aefa

dat_2aefc:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 2aefc
	dc.w	$0000,$0000,$0000,$0000             	; 2af0c

dat_2af14:
	dc.w	$0000,$0000                         	; 2af14

fade_speed:
	dc.w	$0000,$0000,$0000                   	; 2af18

dat_2af1e:
	dc.w	$0000,$0000                         	; 2af1e

dat_2af22:
	dc.w	$0000                               	; 2af22

scoreboard_picture:
	dc.w	$0000,$0000                         	; 2af24

dat_2af28:
	dc.w	$0000                               	; 2af28

dat_2af2a:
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

dat_2af3e:
	dc.w	$0000                               	; 2af3e

dat_2af40:
	dc.w	$0000                               	; 2af40

dat_2af42:
	dc.w	$0000                               	; 2af42

dat_2af44:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000 	; 2af44

dat_2af50:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000 	; 2af50

current_palette:
	dc.w	$0000                               	; 2af5c

dat_2af5e:
	dcb.b	234,0                               	; 2af5e

dat_2b048:
	dc.w	$0000                               	; 2b048

dat_2b04a:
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

dat_2b05e:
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

dat_2b32c:
	dc.w	$0000,$0000                         	; 2b32c

dat_2b330:
	dcb.b	78,0                                	; 2b330

radar_hidden:
	dc.w	$0000                               	; 2b37e

; while set, Esc does not end the half
league_match_flag:
	dc.w	$0000                               	; 2b380

dat_2b382:
	dc.w	$0000                               	; 2b382

dat_2b384:
	dc.w	$0000,$0000                         	; 2b384

player_sheets:
	dc.w	$0000,$0000                         	; 2b388

dat_2b38c:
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

dat_2b39a:
	dc.w	$0000,$0000                         	; 2b39a

print_screen:
	dc.w	$0000,$0000                         	; 2b39e

language:
	dc.w	$0000,$0000,$0000                   	; 2b3a2

dat_2b3a8:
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

dat_2b3c0:
	dc.w	$0000                               	; 2b3c0

dat_2b3c2:
	dc.w	$0000                               	; 2b3c2

dat_2b3c4:
	dc.w	$0000                               	; 2b3c4

dat_2b3c6:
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

dat_2b6ce:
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

dat_2b6fa:
	dc.w	$0000,$0000                         	; 2b6fa

dat_2b6fe:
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

dat_2b88c:
	dc.w	$0000,$0000                         	; 2b88c

; direction 0-7 or -1, then fire: 0 or -1. Mouse port
joystick2:
	dc.w	$0000                               	; 2b890

dat_2b892:
	dc.w	$0000                               	; 2b892

joystick1:
	dc.w	$0000                               	; 2b894

dat_2b896:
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

dat_2ba58:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba58

dat_2ba60:
	dc.w	$0000                               	; 2ba60

dat_2ba62:
	dc.w	$0000,$0000                         	; 2ba62

dat_2ba66:
	dc.w	$0000,$0000                         	; 2ba66

dat_2ba6a:
	dc.w	$0000                               	; 2ba6a

dat_2ba6c:
	dc.w	$0000                               	; 2ba6c

dat_2ba6e:
	dc.w	$0000                               	; 2ba6e

dat_2ba70:
	dc.w	$0000                               	; 2ba70

dat_2ba72:
	dc.w	$0000                               	; 2ba72

dat_2ba74:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba74

dat_2ba7c:
	dc.w	$0000                               	; 2ba7c

dat_2ba7e:
	dc.w	$0000,$0000                         	; 2ba7e

dat_2ba82:
	dc.w	$0000,$0000                         	; 2ba82

dat_2ba86:
	dc.w	$0000                               	; 2ba86

dat_2ba88:
	dc.w	$0000                               	; 2ba88

dat_2ba8a:
	dc.w	$0000                               	; 2ba8a

dat_2ba8c:
	dc.w	$0000                               	; 2ba8c

dat_2ba8e:
	dc.w	$0000                               	; 2ba8e

dat_2ba90:
	dc.w	$0000,$0000,$0000,$0000             	; 2ba90

dat_2ba98:
	dc.w	$0000                               	; 2ba98

dat_2ba9a:
	dc.w	$0000,$0000                         	; 2ba9a

dat_2ba9e:
	dc.w	$0000,$0000                         	; 2ba9e

dat_2baa2:
	dc.w	$0000                               	; 2baa2

dat_2baa4:
	dc.w	$0000                               	; 2baa4

dat_2baa6:
	dc.w	$0000                               	; 2baa6

dat_2baa8:
	dc.w	$0000                               	; 2baa8

dat_2baaa:
	dc.w	$0000                               	; 2baaa

dat_2baac:
	dc.w	$0000,$0000,$0000,$0000             	; 2baac

dat_2bab4:
	dc.w	$0000                               	; 2bab4

dat_2bab6:
	dc.w	$0000,$0000                         	; 2bab6

dat_2baba:
	dc.w	$0000,$0000                         	; 2baba

dat_2babe:
	dc.w	$0000                               	; 2babe

dat_2bac0:
	dc.w	$0000                               	; 2bac0

dat_2bac2:
	dc.w	$0000                               	; 2bac2

dat_2bac4:
	dc.w	$0000                               	; 2bac4

dat_2bac6:
	dc.w	$0000                               	; 2bac6

dat_2bac8:
	dc.w	$0000,$0000                         	; 2bac8

sound_data:
	dc.w	$0000,$0000                         	; 2bacc

sound_table:
	dc.w	$0000,$0000                         	; 2bad0

keeper_timer:
	dc.w	$0000                               	; 2bad4

keeper_slide_speed:
	dc.w	$0000,$0000,$0000                   	; 2bad6

dat_2badc:
	dc.w	$0000,$0000                         	; 2badc

last_key:
	dc.w	$0000,$0000                         	; 2bae0

	dc.w	$0000,$0000                         	; 2bae4
