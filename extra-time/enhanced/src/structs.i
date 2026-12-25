; structs.i - records of the game, as offsets from an address register. See docs/DATA.md.
; Made by kick-off/original/tools/symbols.py, kept by hand from here on

; Player: 22 of them in a row, A5 in the match code
pl_x			equ	$00	; long, 16.16
pl_x_fraction		equ	$02
pl_y			equ	$04	; long, 16.16
pl_y_fraction		equ	$06
pl_heading		equ	$08	; direction 0-7
pl_speed		equ	$0a	; pixels a frame x 65.5
pl_state		equ	$0c	; see docs/PLAY.md
pl_unused_0e		equ	$0e
pl_frame		equ	$10	; animation counter, 8.8. -1 = finished
pl_half_heading		equ	$12	; direction to his target in 16 steps, -1 = none
pl_number		equ	$14	; 0-10, 0 = goalkeeper
pl_ball_distance	equ	$16	; long, squared
pl_no_touch		equ	$1c	; frames before he may touch the ball again
pl_hold			equ	$1e	; frames he stays the owner without touching the ball
pl_radar_x		equ	$20	; his dot on the radar
pl_radar_y		equ	$22
pl_skill_speed		equ	$24	; long, 16.16
pl_skill_accuracy	equ	$28
pl_skill_stamina	equ	$2a
pl_skill_aggression	equ	$2c
pl_skill_control	equ	$2e
pl_speed_lost		equ	$30	; by a knock, given back 1 at a time
pl_times_tired		equ	$32
pl_unused_34		equ	$34
pl_name			equ	$36	; 16 bytes
pl_place_x		equ	$46	; 12 places, one for each ball zone: x, y
pl_place_y		equ	$48
pl_our_kick_off_x	equ	$76
pl_our_kick_off_y	equ	$78
pl_their_kick_off_x	equ	$7a
pl_their_kick_off_y	equ	$7c
pl_our_goal_kick_x	equ	$7e
pl_our_goal_kick_y	equ	$80
pl_their_goal_kick_x	equ	$82
pl_their_goal_kick_y	equ	$84
pl_target_x		equ	$88	; or a countdown, or 1 = this tackle has touched the ball
pl_line_up_x		equ	$8c
pl_line_up_y		equ	$8e
pl_target_y		equ	$98
pl_fouls		equ	$9c	; running total with the referee
pl_cards		equ	$9e	; 1 = booked, 2 = sent off
pl_timer		equ	$a0	; long or word: how long he lies on the ground, or how far to keep away
pl_action		equ	$a4	; goalkeeper's action, 0 = use the state
pl_blit			equ	$a6	; long: where he is drawn, 0 = nowhere
pl_blit_source		equ	$aa	; long
pl_blit_shift		equ	$ae	; word
pl_sizeof		equ	$172

; Team: A0 = the team being updated, A1 = the other one
tm_players		equ	$00	; long: the first of his 11
tm_owner		equ	$04	; long: player who has the ball, 0 = none
tm_end			equ	$08	; word: 0 = defends the top goal, 1 = the bottom one
tm_nearest		equ	$0a	; long: outfield player nearest the ball
tm_second_nearest	equ	$0e	; long
tm_joystick		equ	$12	; long: 0 = the computer plays
tm_controlled		equ	$16	; long: player under the joystick
tm_bar			equ	$1a	; long: where the bar under him is drawn, 0 = nowhere
tm_bar_left		equ	$1e	; word: its pixels
tm_bar_right		equ	$20	; word
tm_bar_left_2		equ	$22	; word: second bar, KICK AND RUN off
tm_bar_right_2		equ	$24
tm_formation		equ	$28	; word: which is loaded, -1 = none
tm_name			equ	$2a	; 16 bytes
tm_unused_3a		equ	$3a

; Joystick: direction 0-7 or -1 at offset 0
js_fire			equ	$02	; 0, or -1 while FIRE is down
js_fire_used		equ	$06	; -1 = this press has done its work

; Row of league_table
lr_who			equ	$00	; 0 = computer, 3 = a person; 1, 2 = his joystick, during the match
lr_played		equ	$02
lr_won			equ	$04
lr_drawn		equ	$06
lr_lost			equ	$08
lr_points		equ	$0a
lr_position		equ	$0c	; 0-7
lr_order		equ	$0e	; starting order, decides the fixtures
lr_sizeof		equ	$10

; Blit record: what xor_blit needs to know to take the image away again
bl_dest			equ	$00	; long, in the players layer. 0 = not drawn
bl_source		equ	$04	; long
bl_shift		equ	$08	; word

; Strength of a team, for match_simulate
st_speed		equ	$00
st_accuracy		equ	$02
st_stamina		equ	$04
st_aggression		equ	$08
st_keeper		equ	$0a	; the goalkeeper's speed x 11

; game_block: A6 in the menus. The same variables the match uses by name
gb_engine_load		equ	$00	; long: address of the routine
gb_match_run		equ	$04	; long: address of the routine
gb_fatal_exit		equ	$08	; long: address of the routine
gb_frame_hook		equ	frame_hook-game_block
gb_players_layer	equ	players_layer-game_block
gb_practice_mode	equ	practice_mode-game_block
gb_team_a		equ	team_a-game_block
gb_team_a_name		equ	team_a-game_block+tm_name
gb_team_b		equ	team_b-game_block
gb_team_b_name		equ	team_b-game_block+tm_name
gb_score_a		equ	score_a-game_block
gb_score_b		equ	score_b-game_block
gb_joystick_a		equ	joystick_a-game_block
gb_joystick_b		equ	joystick_b-game_block
gb_formation_a		equ	formation_a-game_block
gb_formation_b		equ	formation_b-game_block
gb_colour_a		equ	colour_a-game_block
gb_colour_b		equ	colour_b-game_block
gb_ends_swapped		equ	ends_swapped-game_block
gb_kick_off_team	equ	kick_off_team-game_block
gb_match_clock		equ	match_clock-game_block
gb_match_clock_low	equ	match_clock_low-game_block
gb_match_end_time	equ	match_end_time-game_block
gb_injury_time		equ	injury_time-game_block
gb_clock_running	equ	clock_running-game_block
gb_match_over		equ	match_over-game_block
gb_last_team		equ	last_team-game_block
gb_other_team		equ	other_team-game_block
gb_last_player		equ	last_player-game_block
gb_foul_flag		equ	foul_flag-game_block
gb_foul_x		equ	foul_x-game_block
gb_foul_y		equ	foul_y-game_block
gb_fouled_team		equ	fouled_team-game_block
gb_fouling_team		equ	fouling_team-game_block
gb_fouled_player	equ	fouled_player-game_block
gb_fouling_player	equ	fouling_player-game_block
gb_player_palette	equ	player_palette-game_block
gb_wind_x		equ	wind_x-game_block
gb_wind_y		equ	wind_y-game_block
gb_last_kicker		equ	last_kicker-game_block
gb_practice_penalties	equ	practice_penalties-game_block
gb_surface		equ	surface-game_block
gb_ball_control		equ	ball_control-game_block
gb_ball_control_bits	equ	ball_control_bits-game_block
gb_tiring_mask		equ	tiring_mask-game_block
