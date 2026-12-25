; players.s - player state machine (44 states), computer and joystick control


player_update:
	tst.w	pl_number(a5)                       	; 1fb70
	bne.w	loc_1fb7e                           	; 1fb74
	jmp	keeper_update                       	; 1fb78

loc_1fb7e:
	cmpa.l	tm_controlled(a0),a5                	; 1fb7e
	beq.w	loc_1fca6                           	; 1fb82
	move.w	pl_state(a5),d0                     	; 1fb86
	lea.l	state_table_other,a2                	; 1fb8a
	lsl.w	#$2,d0                              	; 1fb90
	movea.l	(a2,d0.w),a2                        	; 1fb92
	jsr	(a2)                                	; 1fb96
	jsr	ball_distance_sq                    	; 1fb98
	move.l	d0,pl_ball_distance(a5)             	; 1fb9e
	cmp.l	second_distance,d0                        	; 1fba2
	bgt.w	loc_1fbe8                           	; 1fba8
	cmp.l	nearest_distance,d0                        	; 1fbac
	bgt.w	loc_1fbdc                           	; 1fbb2
	move.l	nearest_distance,second_distance                 	; 1fbb6
	move.l	nearest_player,second_player                 	; 1fbc0
	move.l	d0,nearest_distance                        	; 1fbca
	move.l	a5,nearest_player                        	; 1fbd0
	jmp	loc_1fbe8                           	; 1fbd6

loc_1fbdc:
	move.l	d0,second_distance                        	; 1fbdc
	move.l	a5,second_player                        	; 1fbe2

loc_1fbe8:
	tst.w	pl_no_touch(a5)                     	; 1fbe8
	ble.w	loc_1fbf4                           	; 1fbec
	subq.w	#$1,pl_no_touch(a5)                 	; 1fbf0

loc_1fbf4:
	rts	                                    	; 1fbf4

; 44 states for players not under joystick control
state_table_other:
	dc.l	player_absent                           	; 1fbf6
	dc.l	player_play                           	; 1fbfa
	dc.l	player_our_kick_off                           	; 1fbfe
	dc.l	player_their_kick_off                           	; 1fc02
	dc.l	player_walk_off                           	; 1fc06
	dc.l	player_our_throw_far                           	; 1fc0a
	dc.l	player_their_throw_far                           	; 1fc0e
	dc.l	player_our_throw_near                           	; 1fc12
	dc.l	player_their_throw_near                           	; 1fc16
	dc.l	player_fetch_throw_in                           	; 1fc1a
	dc.l	throw_in_state                      	; 1fc1e
	dc.l	player_to_play                           	; 1fc22
	dc.l	player_tackle                           	; 1fc26
	dc.l	player_header                           	; 1fc2a
	dc.l	player_fall                           	; 1fc2e
	dc.l	player_get_up                           	; 1fc32
	dc.l	player_our_goal_kick                           	; 1fc36
	dc.l	player_their_goal_kick                           	; 1fc3a
	dc.l	player_bad_state                           	; 1fc3e
	dc.l	player_bad_state                           	; 1fc42
	dc.l	player_bad_state                           	; 1fc46
	dc.l	player_our_corner                           	; 1fc4a
	dc.l	player_their_corner                           	; 1fc4e
	dc.l	player_corner_run                           	; 1fc52
	dc.l	player_corner_kick                           	; 1fc56
	dc.l	player_corner_aim                           	; 1fc5a
	dc.l	player_our_free_kick                           	; 1fc5e
	dc.l	player_their_free_kick                           	; 1fc62
	dc.l	player_free_kick_run                           	; 1fc66
	dc.l	player_threw                           	; 1fc6a
	dc.l	player_kicked                           	; 1fc6e
	dc.l	player_kick_off                           	; 1fc72
	dc.l	player_wait_touch                           	; 1fc76
	dc.l	player_line_up                           	; 1fc7a
	dc.l	player_booked                           	; 1fc7e
	dc.l	player_celebrate_jump                           	; 1fc82
	dc.l	player_celebrate_run                           	; 1fc86
	dc.l	player_bad_state                           	; 1fc8a
	dc.l	player_bad_state                           	; 1fc8e
	dc.l	player_bad_state                           	; 1fc92
	dc.l	player_return_to_pitch                           	; 1fc96
	dc.l	player_penalty_wait                           	; 1fc9a
	dc.l	player_penalty_run                           	; 1fc9e
	dc.l	player_leave_area                           	; 1fca2

loc_1fca6:
	move.w	pl_state(a5),d0                     	; 1fca6
	lea.l	state_table_controlled,a2           	; 1fcaa
	lsl.w	#$2,d0                              	; 1fcb0
	movea.l	(a2,d0.w),a2                        	; 1fcb2
	jsr	(a2)                                	; 1fcb6
	jsr	ball_distance_sq                    	; 1fcb8
	move.l	d0,pl_ball_distance(a5)             	; 1fcbe
	cmp.l	second_distance,d0                        	; 1fcc2
	bgt.w	loc_1fd08                           	; 1fcc8
	cmp.l	nearest_distance,d0                        	; 1fccc
	bgt.w	loc_1fcfc                           	; 1fcd2
	move.l	nearest_distance,second_distance                 	; 1fcd6
	move.l	nearest_player,second_player                 	; 1fce0
	move.l	d0,nearest_distance                        	; 1fcea
	move.l	a5,nearest_player                        	; 1fcf0
	jmp	loc_1fd08                           	; 1fcf6

loc_1fcfc:
	move.l	d0,second_distance                        	; 1fcfc
	move.l	a5,second_player                        	; 1fd02

loc_1fd08:
	tst.w	pl_no_touch(a5)                     	; 1fd08
	ble.w	loc_1fd14                           	; 1fd0c
	subq.w	#$1,pl_no_touch(a5)                 	; 1fd10

loc_1fd14:
	rts	                                    	; 1fd14

; the same 44 states for the joystick-controlled player
state_table_controlled:
	dc.l	player_absent                           	; 1fd16
	dc.l	joystick_play                           	; 1fd1a
	dc.l	player_our_kick_off                           	; 1fd1e
	dc.l	player_their_kick_off                           	; 1fd22
	dc.l	player_walk_off                           	; 1fd26
	dc.l	player_our_throw_far                           	; 1fd2a
	dc.l	player_their_throw_far                           	; 1fd2e
	dc.l	player_our_throw_near                           	; 1fd32
	dc.l	player_their_throw_near                           	; 1fd36
	dc.l	player_fetch_throw_in                           	; 1fd3a
	dc.l	joystick_throw_in                           	; 1fd3e
	dc.l	joystick_trap                           	; 1fd42
	dc.l	joystick_tackle                           	; 1fd46
	dc.l	joystick_header                           	; 1fd4a
	dc.l	player_fall                           	; 1fd4e
	dc.l	player_get_up                           	; 1fd52
	dc.l	player_our_goal_kick                           	; 1fd56
	dc.l	player_their_goal_kick                           	; 1fd5a
	dc.l	joystick_bad_state                           	; 1fd5e
	dc.l	joystick_bad_state                           	; 1fd62
	dc.l	joystick_bad_state                           	; 1fd66
	dc.l	player_our_corner                           	; 1fd6a
	dc.l	player_their_corner                           	; 1fd6e
	dc.l	player_corner_run                           	; 1fd72
	dc.l	player_corner_kick                           	; 1fd76
	dc.l	player_corner_aim                           	; 1fd7a
	dc.l	player_our_free_kick                           	; 1fd7e
	dc.l	player_their_free_kick                           	; 1fd82
	dc.l	player_free_kick_run                           	; 1fd86
	dc.l	player_threw                           	; 1fd8a
	dc.l	player_kicked                           	; 1fd8e
	dc.l	player_kick_off                           	; 1fd92
	dc.l	player_wait_touch                           	; 1fd96
	dc.l	player_line_up                           	; 1fd9a
	dc.l	player_booked                           	; 1fd9e
	dc.l	player_celebrate_jump                           	; 1fda2
	dc.l	player_celebrate_run                           	; 1fda6
	dc.l	joystick_bad_state                           	; 1fdaa
	dc.l	joystick_bad_state                           	; 1fdae
	dc.l	joystick_bad_state                           	; 1fdb2
	dc.l	player_return_to_pitch                           	; 1fdb6
	dc.l	player_penalty_wait                           	; 1fdba
	dc.l	player_penalty_run                           	; 1fdbe
	dc.l	player_leave_area                           	; 1fdc2

; A state that only the other table has: stops the program
joystick_bad_state:
	jmp	fatal_exit                          	; 1fdc6

; The same for the computer's table
player_bad_state:
	jmp	fatal_exit                          	; 1fdcc

; State 0. Not on the pitch
player_absent:
	rts	                                    	; 1fdd2

; state 1, computer: 2% chance of heading a high ball, chase it if nearest, tackle, or go to the formation place for this zone. On the ball: shoot, pass, dribble or clear
player_play:
	cmpa.l	tm_owner(a0),a5                     	; 1fdd4
	beq.w	computer_owns_ball                           	; 1fdd8
	cmpi.w	#$10,ball_z                         	; 1fddc
	ble.w	computer_near_ball_test                           	; 1fde4
	cmpi.l	#$384,pl_ball_distance(a5)          	; 1fde8
	bgt.w	computer_near_ball_test                           	; 1fdf0
	jsr	random                              	; 1fdf4
	move.w	rnd_seed,d0                         	; 1fdfa
	andi.l	#$ffff,d0                           	; 1fe00
	divu.w	#$2710,d0                           	; 1fe06
	swap	d0                                  	; 1fe0a
	cmpi.w	#$c8,d0                             	; 1fe0c
	bgt.w	computer_near_ball_test                           	; 1fe10
	move.w	#$d,pl_state(a5)                    	; 1fe14  state 13: player_header
	move.w	#$ffff,pl_half_heading(a5)          	; 1fe1a
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 1fe20
	jmp	player_header_draw                           	; 1fe26

; May he go for the ball? In front of a goal, within 100 pixels; elsewhere within 50, or if he is one of the nearest two
computer_near_ball_test:
	move.w	ball_zone,d2                        	; 1fe2c
	cmpi.w	#$4,d2                              	; 1fe32
	beq.w	loc_1fe42                           	; 1fe36
	cmpi.w	#$7,d2                              	; 1fe3a
	bne.w	loc_1fe4e                           	; 1fe3e

loc_1fe42:
	cmpi.l	#$2710,pl_ball_distance(a5)         	; 1fe42
	blt.w	computer_try_tackle                           	; 1fe4a

loc_1fe4e:
	cmpi.l	#$9c4,pl_ball_distance(a5)          	; 1fe4e
	blt.w	computer_try_tackle                           	; 1fe56
	cmpa.l	tm_nearest(a0),a5                   	; 1fe5a
	beq.w	computer_try_tackle                           	; 1fe5e
	cmpa.l	tm_second_nearest(a0),a5            	; 1fe62
	bne.w	computer_to_place                           	; 1fe66
	movea.l	tm_nearest(a0),a4                   	; 1fe6a
	move.w	pl_x(a4),d0                         	; 1fe6e
	move.w	pl_y(a4),d1                         	; 1fe72
	jsr	distance_sq                         	; 1fe76
	cmpi.l	#$384,d0                            	; 1fe7c
	bgt.w	computer_try_tackle                           	; 1fe82
	clr.w	pl_speed(a5)                        	; 1fe86
	jmp	player_run_draw                     	; 1fe8a

; An opponent has it within 60: tackles, more often the more aggressive he is
computer_try_tackle:
	tst.l	tm_owner(a1)                        	; 1fe90
	beq.w	computer_go_for_ball                           	; 1fe94
	movea.l	tm_owner(a1),a4                     	; 1fe98
	cmpi.l	#$e10,pl_ball_distance(a5)          	; 1fe9c
	bgt.w	computer_go_for_ball                           	; 1fea4
	jsr	random                              	; 1fea8
	move.w	rnd_seed,d0                         	; 1feae
	andi.l	#$ffff,d0                           	; 1feb4
	divu.w	#$9c4,d0                            	; 1feba
	swap	d0                                  	; 1febe
	move.w	pl_skill_aggression(a5),d1          	; 1fec0
	cmp.w	d1,d0                               	; 1fec4
	bge.w	computer_go_for_ball                           	; 1fec6
	move.w	pl_skill_aggression(a5),d1          	; 1feca
	asr.w	#$2,d1                              	; 1fece
	cmp.w	d1,d0                               	; 1fed0
	blt.w	computer_tackle                           	; 1fed2
	move.w	pl_x(a4),d0                         	; 1fed6
	move.w	pl_y(a4),d1                         	; 1feda
	jsr	direction_to                        	; 1fede
	cmp.w	pl_heading(a5),d4                   	; 1fee4
	bne.w	computer_tackle                           	; 1fee8
	move.w	pl_x(a4),d0                         	; 1feec
	move.w	pl_y(a4),d1                         	; 1fef0
	jsr	distance_sq                         	; 1fef4
	cmp.l	pl_ball_distance(a5),d0             	; 1fefa
	ble.w	computer_go_for_ball                           	; 1fefe

; Slides at twice his speed
computer_tackle:
	move.w	#$c,pl_state(a5)                    	; 1ff02  state 12: player_tackle
	move.w	#$ffff,pl_half_heading(a5)          	; 1ff08
	move.w	#$0,pl_target_x(a5)                 	; 1ff0e
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 1ff14
	asl.w	pl_speed(a5)                        	; 1ff1a
	jmp	player_tackle_draw                           	; 1ff1e

; Runs for the ball
computer_go_for_ball:
	jsr	chase_ball_jump                           	; 1ff24
	jmp	player_run_draw                     	; 1ff2a

; Runs to his place in the formation
computer_to_place:
	jsr	run_to_formation_place                           	; 1ff30
	jmp	player_run_draw                     	; 1ff36

; He has the ball
computer_owns_ball:
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 1ff3c
	tst.w	pl_no_touch(a5)                     	; 1ff42
	bgt.w	computer_follow_ball                           	; 1ff46
	cmpi.l	#$40,pl_ball_distance(a5)           	; 1ff4a
	bgt.w	computer_follow_ball                           	; 1ff52
	cmpi.w	#$c,ball_z                          	; 1ff56
	ble.w	computer_on_ball                           	; 1ff5e
	clr.w	pl_speed(a5)                        	; 1ff62

; ... but it is not at his feet: after it. Loses it when pl_hold has run out
computer_follow_ball:
	tst.w	pl_hold(a5)                         	; 1ff66
	bpl.w	loc_1ff72                           	; 1ff6a
	clr.l	tm_owner(a0)                        	; 1ff6e

loc_1ff72:
	subq.w	#$1,pl_hold(a5)                     	; 1ff72
	jsr	run_at_ball                           	; 1ff76
	jmp	player_run_draw                     	; 1ff7c

; At his feet: stops it, then shoots, clears, passes or dribbles, by the distance to the goal
computer_on_ball:
	jsr	note_ball_owner                     	; 1ff82
	clr.l	ball_vx                             	; 1ff88
	clr.l	ball_vy                             	; 1ff8e
	clr.l	ball_vz                             	; 1ff94
	move.w	#$12c,pl_hold(a5)                   	; 1ff9a
	tst.l	tm_joystick(a0)                     	; 1ffa0
	beq.w	loc_1ffb2                           	; 1ffa4
	move.l	a5,tm_controlled(a0)                	; 1ffa8
	jmp	player_run_draw                     	; 1ffac

loc_1ffb2:
	tst.w	tm_end(a0)                          	; 1ffb2
	beq.w	loc_1ffc6                           	; 1ffb6
	move.w	#$1c8,d2                            	; 1ffba
	move.w	#$ffe8,d3                           	; 1ffbe
	bra.w	loc_1ffce                           	; 1ffc2

loc_1ffc6:
	move.w	#$1c8,d2                            	; 1ffc6
	move.w	#$588,d3                            	; 1ffca

loc_1ffce:
	move.w	d2,d0                               	; 1ffce
	move.w	d3,d1                               	; 1ffd0
	jsr	distance_sq                         	; 1ffd2
	cmpi.l	#$11cc4,d0                          	; 1ffd8
	ble.w	computer_shoot                           	; 1ffde
	cmpi.l	#$32c40,d0                          	; 1ffe2
	bgt.w	computer_clear_or_pass                           	; 1ffe8
	jsr	random                              	; 1ffec
	move.w	rnd_seed,d0                         	; 1fff2
	andi.l	#$ffff,d0                           	; 1fff8
	divu.w	#$64,d0                             	; 1fffe
	swap	d0                                  	; 20002
	cmpi.w	#$1e,d0                             	; 20004
	bgt.w	computer_clear_or_pass                           	; 20008

; Always within 270 pixels of the goal, 31% of the time up to 456
computer_shoot:
	move.w	d2,d0                               	; 2000c
	move.w	d3,d1                               	; 2000e
	jsr	shoot_at_goal                       	; 20010
	move.l	a5,last_kicker                        	; 20016
	jmp	player_run_draw                     	; 2001c

; Close to a goal line: clears it
computer_clear_or_pass:
	cmpi.w	#$96,pl_y(a5)                       	; 20022
	blt.w	loc_20036                           	; 20028
	cmpi.w	#$4da,pl_y(a5)                      	; 2002c
	blt.w	computer_pass_or_dribble                           	; 20032

loc_20036:
	move.w	d2,d0                               	; 20036
	move.w	d3,d1                               	; 20038
	jsr	clear_ball                           	; 2003a
	move.l	a5,last_kicker                        	; 20040
	jmp	player_run_draw                     	; 20046

; Passes if one of the three best directions is free, else dribbles, else a worse pass
computer_pass_or_dribble:
	move.w	d2,d0                               	; 2004c
	move.w	d3,d1                               	; 2004e
	jsr	rank_directions                           	; 20050
	jsr	scan_neighbours                     	; 20056
	jsr	blocked_directions                           	; 2005c
	jsr	choose_pass_open_play                           	; 20062
	cmpi.w	#$3,d5                              	; 20068
	bge.w	loc_20082                           	; 2006c
	jsr	pass_to_player                      	; 20070
	move.l	a5,last_kicker                        	; 20076
	jmp	player_run_draw                     	; 2007c

loc_20082:
	move.w	d5,pass_rank_found                        	; 20082
	move.w	d0,pass_direction_found                        	; 20088
	jsr	choose_dribble                           	; 2008e
	cmpi.w	#$3,d5                              	; 20094
	blt.w	computer_dribble                           	; 20098
	cmpi.w	#$5,pass_rank_found                       	; 2009c
	blt.w	computer_worse_pass                           	; 200a4
	cmpi.w	#$5,d5                              	; 200a8
	blt.w	computer_dribble                           	; 200ac
	cmpi.w	#$7,pass_rank_found                       	; 200b0
	blt.w	computer_worse_pass                           	; 200b8
	jsr	keeper_kick                         	; 200bc
	move.l	a5,last_kicker                        	; 200c2
	jmp	player_run_draw                     	; 200c8

; Pushes the ball on
computer_dribble:
	jsr	dribble                             	; 200ce
	move.l	a5,last_kicker                        	; 200d4
	jmp	player_run_draw                     	; 200da

; The pass found before, although in a poor direction
computer_worse_pass:
	move.w	pass_direction_found,pl_heading(a5) 	; 200e0
	jsr	pass_to_player                      	; 200e8
	move.l	a5,last_kicker                        	; 200ee
	jmp	player_run_draw                     	; 200f4

; State 2. To his kick-off place, we kick off
player_our_kick_off:
	move.w	pl_our_kick_off_x(a5),d0            	; 200fa
	move.w	pl_our_kick_off_y(a5),d1            	; 200fe
	jsr	run_to                              	; 20102
	jmp	player_run_draw                     	; 20108

; State 3. To his kick-off place, they kick off
player_their_kick_off:
	move.w	pl_their_kick_off_x(a5),d0          	; 2010e
	move.w	pl_their_kick_off_y(a5),d1          	; 20112
	jsr	run_to                              	; 20116
	jmp	player_run_draw                     	; 2011c

; State 4. Walks to the tunnel
player_walk_off:
	move.w	#$fe70,d0                           	; 20122
	move.w	#$2a8,d1                            	; 20126
	tst.w	tm_end(a0)                          	; 2012a
	bne.w	loc_20136                           	; 2012e
	move.w	#$2c8,d1                            	; 20132

loc_20136:
	move.w	#$64,pl_speed(a5)                   	; 20136
	jsr	run_to                              	; 2013c
	jmp	player_run_draw                     	; 20142

; State 5. Our throw-in: keeps 60 to 72 pixels away, else in his formation place
player_our_throw_far:
	move.w	ball_out_x,d0                        	; 20148
	move.w	ball_out_y,d1                        	; 2014e
	jsr	distance_sq                         	; 20154
	cmpi.l	#$e10,d0                            	; 2015a
	blt.w	loc_20188                           	; 20160
	cmpi.l	#$1440,d0                           	; 20164
	bgt.w	loc_201b0                           	; 2016a
	clr.w	pl_speed(a5)                        	; 2016e
	jsr	direction_to_ball                           	; 20172
	move.w	d4,pl_heading(a5)                   	; 20178
	move.w	#$ffff,pl_half_heading(a5)          	; 2017c
	jmp	player_run_draw                     	; 20182

loc_20188:
	move.w	ball_out_x,d0                        	; 20188
	move.w	ball_out_y,d1                        	; 2018e
	jsr	direction_to                        	; 20194
	addq.w	#$4,d4                              	; 2019a
	andi.w	#$7,d4                              	; 2019c
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 201a0
	move.w	d4,pl_heading(a5)                   	; 201a6
	jmp	player_run_draw                     	; 201aa

loc_201b0:
	jsr	run_to_formation_place                           	; 201b0
	jmp	player_run_draw                     	; 201b6

; State 6. Their throw-in: keeps 120 to 144 pixels away
player_their_throw_far:
	move.w	ball_out_x,d0                        	; 201bc
	move.w	ball_out_y,d1                        	; 201c2
	jsr	distance_sq                         	; 201c8
	cmpi.l	#$3840,d0                           	; 201ce
	blt.w	loc_201fc                           	; 201d4
	cmpi.l	#$5100,d0                           	; 201d8
	bgt.w	loc_20224                           	; 201de
	clr.w	pl_speed(a5)                        	; 201e2
	jsr	direction_to_ball                           	; 201e6
	move.w	d4,pl_heading(a5)                   	; 201ec
	move.w	#$ffff,pl_half_heading(a5)          	; 201f0
	jmp	player_run_draw                     	; 201f6

loc_201fc:
	move.w	ball_out_x,d0                        	; 201fc
	move.w	ball_out_y,d1                        	; 20202
	jsr	direction_to                        	; 20208
	addq.w	#$4,d4                              	; 2020e
	andi.w	#$7,d4                              	; 20210
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20214
	move.w	d4,pl_heading(a5)                   	; 2021a
	jmp	player_run_draw                     	; 2021e

loc_20224:
	jsr	run_to_formation_place                           	; 20224
	jmp	player_run_draw                     	; 2022a

; State 7. Our throw-in: runs up to stand 84 to 96 pixels away
player_our_throw_near:
	move.w	ball_out_x,d0                        	; 20230
	move.w	ball_out_y,d1                        	; 20236
	jsr	distance_sq                         	; 2023c
	cmpi.l	#$1b90,d0                           	; 20242
	blt.w	loc_20270                           	; 20248
	cmpi.l	#$2400,d0                           	; 2024c
	bgt.w	loc_20298                           	; 20252
	clr.w	pl_speed(a5)                        	; 20256
	jsr	direction_to_ball                           	; 2025a
	move.w	d4,pl_heading(a5)                   	; 20260
	move.w	#$ffff,pl_half_heading(a5)          	; 20264
	jmp	player_run_draw                     	; 2026a

loc_20270:
	move.w	ball_out_x,d0                        	; 20270
	move.w	ball_out_y,d1                        	; 20276
	jsr	direction_to                        	; 2027c
	addq.w	#$4,d4                              	; 20282
	andi.w	#$7,d4                              	; 20284
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20288
	move.w	d4,pl_heading(a5)                   	; 2028e
	jmp	player_run_draw                     	; 20292

loc_20298:
	move.w	ball_out_x,d0                        	; 20298
	move.w	ball_out_y,d1                        	; 2029e
	jsr	run_to                              	; 202a4
	jsr	player_turn_at_side(pc)                       	; 202aa
	jmp	player_run_draw                     	; 202ae

; State 8. Their throw-in: runs up to stand 120 to 144 pixels away
player_their_throw_near:
	move.w	ball_out_x,d0                        	; 202b4
	move.w	ball_out_y,d1                        	; 202ba
	jsr	distance_sq                         	; 202c0
	cmpi.l	#$3840,d0                           	; 202c6
	blt.w	loc_202f4                           	; 202cc
	cmpi.l	#$5100,d0                           	; 202d0
	bgt.w	loc_2031c                           	; 202d6
	clr.w	pl_speed(a5)                        	; 202da
	jsr	direction_to_ball                           	; 202de
	move.w	d4,pl_heading(a5)                   	; 202e4
	move.w	#$ffff,pl_half_heading(a5)          	; 202e8
	jmp	player_run_draw                     	; 202ee

loc_202f4:
	move.w	ball_out_x,d0                        	; 202f4
	move.w	ball_out_y,d1                        	; 202fa
	jsr	direction_to                        	; 20300
	addq.w	#$4,d4                              	; 20306
	andi.w	#$7,d4                              	; 20308
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 2030c
	move.w	d4,pl_heading(a5)                   	; 20312
	jmp	player_run_draw                     	; 20316

loc_2031c:
	move.w	ball_out_x,d0                        	; 2031c
	move.w	ball_out_y,d1                        	; 20322
	jsr	run_to                              	; 20328
	jmp	player_run_draw                     	; 2032e

; State 9. Runs to where it went out and picks the ball up
player_fetch_throw_in:
	move.w	ball_out_x,d0                        	; 20334
	bgt.w	loc_20344                           	; 2033a
	subq.w	#$4,d0                              	; 2033e
	bra.w	loc_20348                           	; 20340

loc_20344:
	addi.w	#$8,d0                              	; 20344

loc_20348:
	move.w	ball_out_y,d1                        	; 20348
	jsr	run_to                              	; 2034e
	bne.w	loc_203ce                           	; 20354
	move.w	pl_x(a5),ball_x                     	; 20358
	move.w	pl_y(a5),ball_y                     	; 20360
	move.w	#$0,ball_z                          	; 20368
	clr.l	ball_vx                             	; 20370
	clr.l	ball_vy                             	; 20376
	clr.l	ball_vz                             	; 2037c
	clr.w	pl_frame(a5)                        	; 20382
	move.w	#$a,pl_state(a5)                    	; 20386  state 10: throw_in_state
	move.w	#$ffff,pl_half_heading(a5)          	; 2038c
	jsr	note_ball_owner                     	; 20392
	move.l	a5,last_kicker                        	; 20398
	move.l	a5,tm_owner(a0)                     	; 2039e
	clr.l	tm_owner(a1)                        	; 203a2
	jsr	ball_hide                           	; 203a6
	move.w	#$2,pl_heading(a5)                  	; 203ac
	tst.w	pl_x(a5)                            	; 203b2
	blt.w	loc_203c0                           	; 203b6
	move.w	#$6,pl_heading(a5)                  	; 203ba

loc_203c0:
	move.w	#$32,throw_in_timer                      	; 203c0
	jmp	player_throw_draw                           	; 203c8

loc_203ce:
	jmp	player_run_draw                     	; 203ce

; State 10. Looks for a free team mate, then throws
throw_in_state:
	subq.w	#$1,throw_in_timer                       	; 203d4
	bgt.w	loc_2042a                           	; 203da
	bne.w	loc_20410                           	; 203de
	jsr	face_goal                           	; 203e2
	jsr	scan_neighbours                     	; 203e8
	jsr	choose_pass                         	; 203ee
	cmpi.w	#$8,d5                              	; 203f4
	blt.w	loc_2040a                           	; 203f8
	move.w	#$19,throw_in_timer                      	; 203fc
	jmp	player_throw_draw                           	; 20404

loc_2040a:
	jsr	throw_in                            	; 2040a

loc_20410:
	tst.w	pl_frame(a5)                        	; 20410
	bpl.w	loc_2042a                           	; 20414
	jsr	ball_draw                           	; 20418
	move.w	#$1d,pl_state(a5)                   	; 2041e  state 29: player_threw
	move.w	#$ffff,pl_half_heading(a5)          	; 20424

loc_2042a:
	jmp	player_throw_draw                           	; 2042a

; State 11. Back to state 1
player_to_play:
	move.w	#$1,pl_state(a5)                    	; 20430  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 20436
	clr.w	pl_frame(a5)                        	; 2043c
	jmp	player_run_draw                     	; 20440

; State 12. Slides and slows down. Foul if he reaches the man first, a kick if he reaches the ball
player_tackle:
	move.w	pl_speed(a5),d0                     	; 20446
	asr.w	#$5,d0                              	; 2044a
	sub.w	d0,pl_speed(a5)                     	; 2044c
	cmpi.w	#$20,pl_speed(a5)                   	; 20450
	bgt.w	loc_20474                           	; 20456
	clr.w	pl_speed(a5)                        	; 2045a
	clr.w	pl_frame(a5)                        	; 2045e
	move.w	#$1,pl_state(a5)                    	; 20462  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 20468
	jmp	player_run_draw                     	; 2046e

loc_20474:
	tst.l	tm_owner(a1)                        	; 20474
	beq.w	loc_2049e                           	; 20478
	movea.l	tm_owner(a1),a4                     	; 2047c
	move.w	pl_x(a4),d0                         	; 20480
	move.w	pl_y(a4),d1                         	; 20484
	jsr	distance_sq                         	; 20488
	cmpi.l	#$64,d0                             	; 2048e
	bgt.w	loc_2049e                           	; 20494
	jsr	foul_check                          	; 20498

loc_2049e:
	cmpi.l	#$40,pl_ball_distance(a5)           	; 2049e
	bgt.w	loc_204d6                           	; 204a6
	cmpi.w	#$c,ball_z                          	; 204aa
	bgt.w	loc_204d6                           	; 204b2
	tst.w	pl_no_touch(a5)                     	; 204b6
	bgt.w	loc_204d6                           	; 204ba
	jsr	note_ball_owner                     	; 204be
	move.l	a5,last_kicker                        	; 204c4
	move.w	#$1,pl_target_x(a5)                 	; 204ca
	jsr	tackle_kick                           	; 204d0

loc_204d6:
	jmp	player_tackle_draw                           	; 204d6

; State 13. In the air: heads at goal if the ball is there
player_header:
	move.w	pl_frame(a5),d0                     	; 204dc
	bmi.w	loc_2051c                           	; 204e0
	cmpi.l	#$24,pl_ball_distance(a5)           	; 204e4
	bgt.w	loc_20536                           	; 204ec
	cmpi.w	#$18,ball_z                         	; 204f0
	bgt.w	loc_20536                           	; 204f8
	tst.w	pl_no_touch(a5)                     	; 204fc
	bgt.w	loc_20536                           	; 20500
	jsr	note_ball_owner                     	; 20504
	move.l	a5,last_kicker                        	; 2050a
	jsr	head_at_goal                           	; 20510
	jmp	player_header_draw                           	; 20516

loc_2051c:
	clr.w	pl_speed(a5)                        	; 2051c
	move.w	#$1,pl_state(a5)                    	; 20520  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 20526
	clr.w	pl_frame(a5)                        	; 2052c
	jmp	player_run_draw                     	; 20530

loc_20536:
	jmp	player_header_draw                           	; 20536

; State 14. Falls and slides on
player_fall:
	tst.w	pl_frame(a5)                        	; 2053c
	bmi.w	loc_20562                           	; 20540
	move.w	pl_speed(a5),d0                     	; 20544
	asr.w	#$4,d0                              	; 20548
	sub.w	d0,pl_speed(a5)                     	; 2054a
	cmpi.w	#$10,pl_speed(a5)                   	; 2054e
	bgt.w	loc_2055c                           	; 20554
	clr.w	pl_speed(a5)                        	; 20558

loc_2055c:
	jmp	player_fall_draw                           	; 2055c

loc_20562:
	clr.w	pl_frame(a5)                        	; 20562
	move.w	#$f,pl_state(a5)                    	; 20566  state 15: player_get_up
	move.w	#$ffff,pl_half_heading(a5)          	; 2056c
	jmp	player_get_up_draw                           	; 20572

; State 15. Gets up, then state 1
player_get_up:
	tst.w	pl_frame(a5)                        	; 20578
	bmi.w	loc_2058a                           	; 2057c
	clr.w	pl_speed(a5)                        	; 20580
	jmp	player_get_up_draw                           	; 20584

loc_2058a:
	clr.w	pl_frame(a5)                        	; 2058a
	move.w	#$1,pl_state(a5)                    	; 2058e  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 20594
	jmp	player_run_draw                     	; 2059a

; State 16. To his place for our goal kick
player_our_goal_kick:
	move.w	pl_our_goal_kick_x(a5),d0           	; 205a0
	move.w	pl_our_goal_kick_y(a5),d1           	; 205a4
	jsr	run_to                              	; 205a8
	jmp	player_run_draw                     	; 205ae

; State 17. To his place for theirs
player_their_goal_kick:
	move.w	pl_their_goal_kick_x(a5),d0         	; 205b4
	move.w	pl_their_goal_kick_y(a5),d1         	; 205b8
	jsr	run_to                              	; 205bc
	jmp	player_run_draw                     	; 205c2

; State 21. Our corner: keeps 60 to 72 pixels from it, else in his place
player_our_corner:
	move.w	ball_out_x,d0                        	; 205c8
	move.w	ball_out_y,d1                        	; 205ce
	jsr	distance_sq                         	; 205d4
	cmpi.l	#$e10,d0                            	; 205da
	blt.w	loc_20608                           	; 205e0
	cmpi.l	#$1440,d0                           	; 205e4
	bgt.w	loc_20630                           	; 205ea
	clr.w	pl_speed(a5)                        	; 205ee
	jsr	direction_to_ball                           	; 205f2
	move.w	d4,pl_heading(a5)                   	; 205f8
	move.w	#$ffff,pl_half_heading(a5)          	; 205fc
	jmp	player_run_draw                     	; 20602

loc_20608:
	move.w	ball_out_x,d0                        	; 20608
	move.w	ball_out_y,d1                        	; 2060e
	jsr	direction_to                        	; 20614
	addq.w	#$4,d4                              	; 2061a
	andi.w	#$7,d4                              	; 2061c
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20620
	move.w	d4,pl_heading(a5)                   	; 20626
	jmp	player_run_draw                     	; 2062a

loc_20630:
	jsr	run_to_formation_place                           	; 20630
	jmp	player_run_draw                     	; 20636

; State 22. Their corner: 120 to 144 pixels
player_their_corner:
	move.w	ball_out_x,d0                        	; 2063c
	move.w	ball_out_y,d1                        	; 20642
	jsr	distance_sq                         	; 20648
	cmpi.l	#$3840,d0                           	; 2064e
	blt.w	loc_2067c                           	; 20654
	cmpi.l	#$5100,d0                           	; 20658
	bgt.w	loc_206a4                           	; 2065e
	clr.w	pl_speed(a5)                        	; 20662
	jsr	direction_to_ball                           	; 20666
	move.w	d4,pl_heading(a5)                   	; 2066c
	move.w	#$ffff,pl_half_heading(a5)          	; 20670
	jmp	player_run_draw                     	; 20676

loc_2067c:
	move.w	ball_out_x,d0                        	; 2067c
	move.w	ball_out_y,d1                        	; 20682
	jsr	direction_to                        	; 20688
	addq.w	#$4,d4                              	; 2068e
	andi.w	#$7,d4                              	; 20690
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20694
	move.w	d4,pl_heading(a5)                   	; 2069a
	jmp	player_run_draw                     	; 2069e

loc_206a4:
	jsr	run_to_formation_place                           	; 206a4
	jmp	player_run_draw                     	; 206aa

; State 23. Runs to the corner flag and puts the ball down
player_corner_run:
	move.w	pl_target_x(a5),d0                  	; 206b0
	move.w	pl_target_y(a5),d1                  	; 206b4
	jsr	run_to                              	; 206b8
	bne.w	loc_20768                           	; 206be
	move.w	#$18,pl_state(a5)                   	; 206c2  state 24: player_corner_kick
	move.w	#$ffff,pl_half_heading(a5)          	; 206c8
	tst.l	tm_joystick(a0)                     	; 206ce
	beq.w	loc_206e2                           	; 206d2
	move.w	#$19,pl_state(a5)                   	; 206d6  state 25: player_corner_aim
	move.w	#$ffff,pl_half_heading(a5)          	; 206dc

loc_206e2:
	move.w	#$96,corner_timer                      	; 206e2
	clr.l	tm_owner(a0)                        	; 206ea
	clr.l	tm_owner(a1)                        	; 206ee
	cmpi.w	#$1c8,ball_out_x                     	; 206f2
	bge.w	loc_2070a                           	; 206fa
	move.w	#$8,ball_x                          	; 206fe
	bra.w	loc_20712                           	; 20706

loc_2070a:
	move.w	#$388,ball_x                        	; 2070a

loc_20712:
	tst.w	ball_out_y                           	; 20712
	bgt.w	loc_20728                           	; 20718
	move.w	#$8,ball_y                          	; 2071c
	bra.w	loc_20730                           	; 20724

loc_20728:
	move.w	#$568,ball_y                        	; 20728

loc_20730:
	clr.l	ball_vx                             	; 20730
	clr.l	ball_vy                             	; 20736
	clr.l	ball_vz                             	; 2073c
	clr.w	ball_z                              	; 20742
	jsr	direction_to_ball                           	; 20748
	move.w	d4,pl_heading(a5)                   	; 2074e
	move.w	#$ffff,pl_half_heading(a5)          	; 20752
	tst.w	ball_visible                           	; 20758
	bne.w	loc_20768                           	; 2075e
	jsr	ball_draw                           	; 20762

loc_20768:
	jmp	player_run_draw                     	; 20768

; State 24. Computer: waits 3 seconds, then one of the nine corners at random
player_corner_kick:
	subq.w	#$1,corner_timer                       	; 2076e
	bgt.w	loc_207b0                           	; 20774
	jsr	chase_ball_jump                           	; 20778
	cmpa.l	tm_owner(a0),a5                     	; 2077e
	bne.w	loc_207b0                           	; 20782
	jsr	random                              	; 20786
	move.w	rnd_seed,d0                         	; 2078c
	andi.l	#$ffff,d0                           	; 20792
	divu.w	#$9,d0                              	; 20798
	swap	d0                                  	; 2079c
	jsr	corner_kick                         	; 2079e
	jsr	note_ball_owner                     	; 207a4
	move.l	a5,last_kicker                        	; 207aa

loc_207b0:
	jmp	player_run_draw                     	; 207b0

; State 26. Our free kick: keeps 60 to 72 pixels away, else in his place; the two nearest run up
player_our_free_kick:
	cmpi.w	#$390,pl_x(a5)                      	; 207b6
	bcs.w	loc_207da                           	; 207bc
	move.l	#$e10,pl_timer(a5)                  	; 207c0
	move.w	#$28,pl_state(a5)                   	; 207c8  state 40: player_return_to_pitch
	move.w	#$ffff,pl_half_heading(a5)          	; 207ce
	jmp	player_run_draw                     	; 207d4

loc_207da:
	move.w	foul_x,d0                        	; 207da
	move.w	foul_y,d1                        	; 207e0
	jsr	distance_sq                         	; 207e6
	cmpi.l	#$e10,d0                            	; 207ec
	blt.w	loc_2081a                           	; 207f2
	cmpi.l	#$1440,d0                           	; 207f6
	bgt.w	loc_20842                           	; 207fc
	clr.w	pl_speed(a5)                        	; 20800
	jsr	direction_to_ball                           	; 20804
	move.w	d4,pl_heading(a5)                   	; 2080a
	move.w	#$ffff,pl_half_heading(a5)          	; 2080e
	jmp	player_run_draw                     	; 20814

loc_2081a:
	move.w	foul_x,d0                        	; 2081a
	move.w	foul_y,d1                        	; 20820
	jsr	direction_to                        	; 20826
	addq.w	#$4,d4                              	; 2082c
	andi.w	#$7,d4                              	; 2082e
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20832
	move.w	d4,pl_heading(a5)                   	; 20838
	jmp	player_run_draw                     	; 2083c

loc_20842:
	cmpa.l	tm_second_nearest(a0),a5            	; 20842
	beq.w	loc_2085e                           	; 20846
	cmpa.l	tm_nearest(a0),a5                   	; 2084a
	beq.w	loc_2085e                           	; 2084e
	jsr	run_to_formation_place                           	; 20852
	jmp	player_run_draw                     	; 20858

loc_2085e:
	move.w	foul_x,d0                        	; 2085e
	move.w	foul_y,d1                        	; 20864
	jsr	run_to                              	; 2086a
	jmp	player_run_draw                     	; 20870

; State 27. Their free kick: keeps 120 to 144 pixels away, else in his place; the two nearest run up
player_their_free_kick:
	cmpi.w	#$390,pl_x(a5)                      	; 20876
	bcs.w	loc_2089a                           	; 2087c
	move.l	#$e10,pl_timer(a5)                  	; 20880
	move.w	#$28,pl_state(a5)                   	; 20888  state 40: player_return_to_pitch
	move.w	#$ffff,pl_half_heading(a5)          	; 2088e
	jmp	player_run_draw                     	; 20894

loc_2089a:
	move.w	foul_x,d0                        	; 2089a
	move.w	foul_y,d1                        	; 208a0
	jsr	distance_sq                         	; 208a6
	cmpi.l	#$3840,d0                           	; 208ac
	blt.w	loc_208da                           	; 208b2
	cmpi.l	#$5100,d0                           	; 208b6
	bgt.w	loc_20902                           	; 208bc
	clr.w	pl_speed(a5)                        	; 208c0
	jsr	direction_to_ball                           	; 208c4
	move.w	d4,pl_heading(a5)                   	; 208ca
	move.w	#$ffff,pl_half_heading(a5)          	; 208ce
	jmp	player_run_draw                     	; 208d4

loc_208da:
	move.w	foul_x,d0                        	; 208da
	move.w	foul_y,d1                        	; 208e0
	jsr	direction_to                        	; 208e6
	addq.w	#$4,d4                              	; 208ec
	andi.w	#$7,d4                              	; 208ee
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 208f2
	move.w	d4,pl_heading(a5)                   	; 208f8
	jmp	player_run_draw                     	; 208fc

loc_20902:
	cmpa.l	tm_second_nearest(a0),a5            	; 20902
	beq.w	loc_2091e                           	; 20906
	cmpa.l	tm_nearest(a0),a5                   	; 2090a
	beq.w	loc_2091e                           	; 2090e
	jsr	run_to_formation_place                           	; 20912
	jmp	player_run_draw                     	; 20918

loc_2091e:
	move.w	foul_x,d0                        	; 2091e
	move.w	foul_y,d1                        	; 20924
	jsr	run_to                              	; 2092a
	jmp	player_run_draw                     	; 20930

; State 28. Runs to the ball
player_free_kick_run:
	move.w	foul_x,d0                        	; 20936
	move.w	foul_y,d1                        	; 2093c
	jsr	run_to                              	; 20942
	bne.w	loc_20958                           	; 20948
	move.w	#$1f,pl_state(a5)                   	; 2094c  state 31: player_kick_off
	move.w	#$ffff,pl_half_heading(a5)          	; 20952

loc_20958:
	jmp	player_run_draw                     	; 20958

; State 29. Has thrown: stands until somebody else touches it
player_threw:
	clr.w	pl_speed(a5)                        	; 2095e
	cmpa.l	last_player,a5                        	; 20962
	beq.w	loc_20982                           	; 20968
	move.w	#$1,pl_state(a5)                    	; 2096c  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 20972
	clr.w	pl_frame(a5)                        	; 20978
	jmp	player_run_draw                     	; 2097c

loc_20982:
	jmp	player_throw_draw                           	; 20982

; State 30. Stands until he may touch the ball again
player_kicked:
	clr.w	pl_speed(a5)                        	; 20988
	tst.w	pl_no_touch(a5)                     	; 2098c
	bgt.w	loc_209a4                           	; 20990
	move.w	#$1,pl_state(a5)                    	; 20994  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 2099a
	clr.w	pl_frame(a5)                        	; 209a0

loc_209a4:
	jsr	face_ball                           	; 209a4
	jmp	player_run_draw                     	; 209aa

; State 31. Runs to the ball and passes it
player_kick_off:
	move.w	ball_x,d0                           	; 209b0
	move.w	ball_y,d1                           	; 209b6
	jsr	run_to                              	; 209bc
	bne.w	loc_20a12                           	; 209c2
	jsr	note_ball_owner                     	; 209c6
	move.l	a5,last_kicker                        	; 209cc
	move.l	a5,tm_owner(a0)                     	; 209d2
	clr.l	tm_owner(a1)                        	; 209d6
	jsr	face_goal                           	; 209da
	jsr	scan_neighbours                     	; 209e0
	jsr	choose_pass_kick_off                           	; 209e6
	cmpi.w	#$8,d5                              	; 209ec
	bge.w	loc_20a12                           	; 209f0
	jsr	pass_to_player                      	; 209f4
	move.w	#$20,pl_state(a5)                   	; 209fa  state 32: player_wait_touch
	move.w	#$ffff,pl_half_heading(a5)          	; 20a00
	jmp	player_run_draw                     	; 20a06
	jmp	fatal_exit                          	; 20a0c

loc_20a12:
	jmp	player_run_draw                     	; 20a12

; State 32. Has taken a kick: stands until somebody else touches it
player_wait_touch:
	clr.w	pl_speed(a5)                        	; 20a18
	cmpa.l	last_player,a5                        	; 20a1c
	beq.w	loc_20a36                           	; 20a22
	move.w	#$1,pl_state(a5)                    	; 20a26  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 20a2c
	clr.w	pl_frame(a5)                        	; 20a32

loc_20a36:
	jmp	player_run_draw                     	; 20a36

; State 33. To his place in the line-up, then faces the other goal
player_line_up:
	move.w	pl_line_up_x(a5),d0                 	; 20a3c
	move.w	pl_line_up_y(a5),d1                 	; 20a40
	jsr	run_to                              	; 20a44
	bne.w	loc_20a66                           	; 20a4a
	clr.w	pl_speed(a5)                        	; 20a4e
	move.w	#$4,pl_heading(a5)                  	; 20a52
	tst.w	tm_end(a0)                          	; 20a58
	beq.w	loc_20a66                           	; 20a5c
	move.w	#$0,pl_heading(a5)                  	; 20a60

loc_20a66:
	tst.w	pl_speed(a5)                        	; 20a66
	beq.w	loc_20a74                           	; 20a6a
	move.w	#$a0,pl_speed(a5)                   	; 20a6e

loc_20a74:
	jmp	player_run_draw                     	; 20a74

; State 34. Flashes while the card is shown
player_booked:
	clr.w	pl_speed(a5)                        	; 20a7a
	addq.w	#$1,card_flash_timer                       	; 20a7e
	bpl.w	loc_20a90                           	; 20a84
	move.w	#$0,card_flash_timer                       	; 20a88

loc_20a90:
	cmpi.w	#$18,card_flash_timer                      	; 20a90
	blt.w	loc_20aa4                           	; 20a98
	move.w	#$0,card_flash_timer                       	; 20a9c

loc_20aa4:
	cmpi.w	#$12,card_flash_timer                      	; 20aa4
	blt.w	loc_20ab8                           	; 20aac
	jsr	player_flash_off                           	; 20ab0
	rts	                                    	; 20ab6

loc_20ab8:
	jsr	player_run_draw                     	; 20ab8
	rts	                                    	; 20abe

; State 35. Jumps, then runs for a second or two
player_celebrate_jump:
	move.w	pl_frame(a5),d0                     	; 20ac0
	bmi.w	loc_20ace                           	; 20ac4
	jmp	player_celebrate_draw                           	; 20ac8

loc_20ace:
	clr.w	pl_frame(a5)                        	; 20ace
	jsr	random                              	; 20ad2
	move.w	rnd_seed,d0                         	; 20ad8
	andi.l	#$ffff,d0                           	; 20ade
	divu.w	#$32,d0                             	; 20ae4
	swap	d0                                  	; 20ae8
	addi.w	#$32,d0                             	; 20aea
	move.w	d0,pl_target_x(a5)                  	; 20aee
	move.w	#$24,pl_state(a5)                   	; 20af2  state 36: player_celebrate_run
	move.w	pl_their_kick_off_x(a5),d0          	; 20af8
	move.w	pl_their_kick_off_y(a5),d1          	; 20afc
	jsr	run_to                              	; 20b00
	jmp	player_run_draw                     	; 20b06

; State 36. Runs towards his own half, then jumps again
player_celebrate_run:
	subq.w	#$1,pl_target_x(a5)                 	; 20b0c
	ble.w	loc_20b28                           	; 20b10
	move.w	pl_their_kick_off_x(a5),d0          	; 20b14
	move.w	pl_their_kick_off_y(a5),d1          	; 20b18
	jsr	run_to                              	; 20b1c
	jmp	player_run_draw                     	; 20b22

loc_20b28:
	clr.w	pl_frame(a5)                        	; 20b28
	move.w	#$23,pl_state(a5)                   	; 20b2c  state 35: player_celebrate_jump
	jmp	player_celebrate_draw                           	; 20b32

; State 40. Off the pitch, or too near the free kick: walks back in
player_return_to_pitch:
	move.w	foul_x,d0                        	; 20b38
	move.w	foul_y,d1                        	; 20b3e
	jsr	distance_sq                         	; 20b44
	cmp.l	pl_timer(a5),d0                     	; 20b4a
	blt.w	loc_20b66                           	; 20b4e
	cmpi.w	#$390,pl_x(a5)                      	; 20b52
	bcc.w	loc_20b66                           	; 20b58
	clr.w	pl_speed(a5)                        	; 20b5c
	jmp	player_run_draw                     	; 20b60

loc_20b66:
	move.w	#$2,pl_heading(a5)                  	; 20b66
	cmpi.w	#$1c8,pl_x(a5)                      	; 20b6c
	blt.w	loc_20b7c                           	; 20b72
	move.w	#$6,pl_heading(a5)                  	; 20b76

loc_20b7c:
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20b7c
	jmp	player_run_draw                     	; 20b82

; State 41. Stands behind the ball
player_penalty_wait:
	move.w	ball_x,d0                           	; 20b88
	move.w	ball_y,d1                           	; 20b8e
	cmpi.w	#$2b8,d1                            	; 20b94
	blt.w	loc_20ba4                           	; 20b98
	subi.w	#$18,d1                             	; 20b9c
	bra.w	loc_20ba8                           	; 20ba0

loc_20ba4:
	addi.w	#$18,d1                             	; 20ba4

loc_20ba8:
	jsr	run_to                              	; 20ba8
	jmp	player_run_draw                     	; 20bae

; State 42. Takes the penalty. Joystick: aims with the moving cross, FIRE shoots, longer is harder
player_penalty_run:
	tst.l	tm_joystick(a0)                     	; 20bb4
	bne.w	loc_20c14                           	; 20bb8
	move.w	ball_x,d0                           	; 20bbc
	move.w	ball_y,d1                           	; 20bc2
	jsr	run_to                              	; 20bc8
	bne.w	loc_20c0e                           	; 20bce
	jsr	note_ball_owner                     	; 20bd2
	move.l	a5,last_kicker                        	; 20bd8
	move.w	#$1,d0                              	; 20bde  state 1: player_play
	movea.l	a0,a2                               	; 20be2
	jsr	team_set_state                           	; 20be4
	move.w	#$1,d0                              	; 20bea  state 1: player_play
	movea.l	a1,a2                               	; 20bee
	jsr	team_set_state                           	; 20bf0
	movea.l	tm_players(a1),a2                   	; 20bf6
	move.w	#$34,pl_state(a2)                   	; 20bfa  state 52: keeper_penalty_guess
	jsr	shoot_penalty                           	; 20c00
		; bug: CLR.W on a longword pointer clears only its upper half. Harmless here because both owners are already 0
	clr.w	tm_owner(a0)                        	; 20c06
	clr.w	tm_owner(a1)                        	; 20c0a

loc_20c0e:
	jmp	player_run_draw                     	; 20c0e

loc_20c14:
	tst.w	aim_power                           	; 20c14
	bne.w	loc_20c32                           	; 20c1a
	movea.l	tm_joystick(a0),a2                  	; 20c1e
	tst.w	js_fire(a2)                         	; 20c22
	bpl.w	loc_20cf8                           	; 20c26
	move.w	#$1,aim_power                       	; 20c2a

loc_20c32:
	move.w	ball_x,d0                           	; 20c32
	move.w	ball_y,d1                           	; 20c38
	jsr	run_to                              	; 20c3e
	move.w	#$96,pl_speed(a5)                   	; 20c44
	tst.w	d0                                  	; 20c4a
	bne.w	loc_20ce6                           	; 20c4c
	jsr	note_ball_owner                     	; 20c50
	move.l	a5,last_kicker                        	; 20c56
	move.w	#$1,d0                              	; 20c5c  state 1: player_play
	movea.l	a0,a2                               	; 20c60
	jsr	team_set_state                           	; 20c62
	move.w	#$1,d0                              	; 20c68  state 1: player_play
	movea.l	a1,a2                               	; 20c6c
	jsr	team_set_state                           	; 20c6e
	movea.l	tm_players(a1),a2                   	; 20c74
	move.w	#$34,pl_state(a2)                   	; 20c78  state 52: keeper_penalty_guess
	lea.l	aim_blit,a3                        	; 20c7e
	jsr	xor_erase                           	; 20c84
	move.w	aim_x,d0                        	; 20c8a
	move.w	aim_y,d1                        	; 20c90
	sub.w	ball_x,d0                           	; 20c96
	sub.w	ball_y,d1                           	; 20c9c
	muls.w	#$2ee0,d0                           	; 20ca2
	muls.w	#$2ee0,d1                           	; 20ca6
	move.l	d0,ball_vx                          	; 20caa
	move.l	d1,ball_vy                          	; 20cb0
	move.w	aim_power,d2                        	; 20cb6
	mulu.w	#$4e20,d2                           	; 20cbc
	move.l	d2,ball_vz                          	; 20cc0
	clr.w	tm_owner(a0)                        	; 20cc6
	clr.w	tm_owner(a1)                        	; 20cca
	clr.w	aim_power                           	; 20cce
	clr.w	aim_active                           	; 20cd4
	move.w	#$f,pl_no_touch(a5)                 	; 20cda
	jmp	player_run_draw                     	; 20ce0

loc_20ce6:
	movea.l	tm_joystick(a0),a2                  	; 20ce6
	tst.w	js_fire(a2)                         	; 20cea
	bpl.w	loc_20cf8                           	; 20cee
	addq.w	#$1,aim_power                       	; 20cf2

loc_20cf8:
	jsr	penalty_aim_draw                           	; 20cf8
	jmp	player_run_draw                     	; 20cfe

; Draws and moves the aiming cross
penalty_aim_draw:
	tst.w	aim_active                           	; 20d04
	bne.w	loc_20d58                           	; 20d0a
	move.w	#$1,aim_active                       	; 20d0e
	move.w	ball_x,aim_x                    	; 20d16
	move.w	ball_y,aim_y                    	; 20d20
	cmpi.w	#$2b8,aim_y                     	; 20d2a
	bgt.w	loc_20d42                           	; 20d32
	subi.w	#$32,aim_y                      	; 20d36
	bra.w	loc_20d4a                           	; 20d3e

loc_20d42:
	addi.w	#$32,aim_y                      	; 20d42

loc_20d4a:
	clr.l	aim_blit                           	; 20d4a
	move.w	#$2,aim_step                       	; 20d50

loc_20d58:
	lea.l	aim_blit,a3                        	; 20d58
	move.w	aim_x,d0                        	; 20d5e
	move.w	aim_y,d1                        	; 20d64
	sub.w	draw_offset_x,d0                        	; 20d6a
	sub.w	draw_offset_y,d1                        	; 20d70
	subi.w	#$8,d0                              	; 20d76
	subi.w	#$8,d1                              	; 20d7a
	move.w	#$60,d3                             	; 20d7e
	cmpi.w	#$2b8,ball_y                        	; 20d82
	blt.w	loc_20d92                           	; 20d8a
	addi.w	#$64,d3                             	; 20d8e

loc_20d92:
	jsr	player_draw_xor                     	; 20d92
	move.w	aim_step,d4                        	; 20d98
	add.w	d4,aim_x                        	; 20d9e
	cmpi.w	#$1fa,aim_x                     	; 20da4
	bgt.w	loc_20dbc                           	; 20dac
	cmpi.w	#$196,aim_x                     	; 20db0
	bgt.w	loc_20dc2                           	; 20db8

loc_20dbc:
	neg.w	aim_step                           	; 20dbc

loc_20dc2:
	rts	                                    	; 20dc2

; State 43. Stays outside the penalty area and 120-125 pixels from the spot
player_leave_area:
	cmpi.w	#$2b8,ball_y                        	; 20dc4
	bgt.w	loc_20e32                           	; 20dcc
	cmpi.l	#$3840,pl_ball_distance(a5)         	; 20dd0
	blt.w	loc_20e0e                           	; 20dd8
	cmpi.l	#$3d09,pl_ball_distance(a5)         	; 20ddc
	bge.w	loc_20df6                           	; 20de4
	cmpi.w	#$d8,pl_y(a5)                       	; 20de8
	blt.w	loc_20e0e                           	; 20dee
	bra.w	loc_20e94                           	; 20df2

loc_20df6:
	cmpi.w	#$d8,pl_y(a5)                       	; 20df6
	blt.w	loc_20e0e                           	; 20dfc
	cmpi.w	#$e8,pl_y(a5)                       	; 20e00
	blt.w	loc_20e94                           	; 20e06
	bge.w	loc_20e26                           	; 20e0a

loc_20e0e:
	move.w	#$4,pl_heading(a5)                  	; 20e0e
	move.w	#$ffff,pl_half_heading(a5)          	; 20e14
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20e1a
	jmp	player_run_draw                     	; 20e20

loc_20e26:
	jsr	run_to_formation_place                           	; 20e26
	jmp	player_run_draw                     	; 20e2c

loc_20e32:
	cmpi.l	#$3840,pl_ball_distance(a5)         	; 20e32
	blt.w	loc_20e70                           	; 20e3a
	cmpi.l	#$3d09,pl_ball_distance(a5)         	; 20e3e
	bge.w	loc_20e58                           	; 20e46
	cmpi.w	#$498,pl_y(a5)                      	; 20e4a
	bgt.w	loc_20e70                           	; 20e50
	bra.w	loc_20e94                           	; 20e54

loc_20e58:
	cmpi.w	#$498,pl_y(a5)                      	; 20e58
	bgt.w	loc_20e70                           	; 20e5e
	cmpi.w	#$488,pl_y(a5)                      	; 20e62
	bgt.w	loc_20e94                           	; 20e68
	ble.w	loc_20e88                           	; 20e6c

loc_20e70:
	move.w	#$0,pl_heading(a5)                  	; 20e70
	move.w	#$ffff,pl_half_heading(a5)          	; 20e76
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20e7c
	jmp	player_run_draw                     	; 20e82

loc_20e88:
	jsr	run_to_formation_place                           	; 20e88
	jmp	player_run_draw                     	; 20e8e

loc_20e94:
	clr.w	pl_speed(a5)                        	; 20e94
	jsr	face_ball                           	; 20e98
	jmp	player_run_draw                     	; 20e9e

; state 1 under the joystick: run, dribble by touching the ball ahead, FIRE = tackle, header, trap or shot depending on where the ball is
joystick_play:
	move.w	#$ffff,pl_half_heading(a5)          	; 20ea4
	movea.l	tm_joystick(a0),a2                  	; 20eaa
	tst.w	pl_number(a5)                       	; 20eae
	beq.w	loc_214a2                           	; 20eb2
	cmpa.l	tm_owner(a0),a5                     	; 20eb6
	beq.w	joystick_owns_ball                           	; 20eba
	tst.l	tm_owner(a1)                        	; 20ebe
	beq.w	joystick_loose_ball                           	; 20ec2
	movea.l	tm_owner(a1),a4                     	; 20ec6
	tst.w	pl_number(a4)                       	; 20eca
	bne.w	joystick_opponent_owns                           	; 20ece
	jsr	joystick_run                           	; 20ed2
	jmp	player_run_draw                     	; 20ed8

; An opponent has the ball
joystick_opponent_owns:
	move.w	pl_x(a4),d0                         	; 20ede
	move.w	pl_y(a4),d1                         	; 20ee2
	jsr	distance_sq                         	; 20ee6
	cmpi.l	#$90,d0                             	; 20eec
	bgt.w	loc_20f08                           	; 20ef2
	jsr	joystick_run                           	; 20ef6
	jsr	contest_ball                           	; 20efc
	jmp	player_run_draw                     	; 20f02

loc_20f08:
	cmpi.l	#$40,pl_ball_distance(a5)           	; 20f08
	bgt.w	loc_20f62                           	; 20f10
	cmpi.w	#$c,ball_z                          	; 20f14
	bgt.w	loc_20f62                           	; 20f1c
	movea.l	tm_joystick(a0),a2                  	; 20f20
	tst.w	js_fire(a2)                         	; 20f24
	bpl.w	joystick_win_ball                           	; 20f28
	jsr	take_ball                           	; 20f2c
	move.w	#$b,pl_state(a5)                    	; 20f32  state 11: player_to_play
	move.w	#$ffff,pl_half_heading(a5)          	; 20f38
	clr.l	ball_vx                             	; 20f3e
	clr.l	ball_vy                             	; 20f44
	clr.l	ball_vz                             	; 20f4a
	jmp	player_run_draw                     	; 20f50

; Takes it from him
joystick_win_ball:
	jsr	take_ball                           	; 20f56
	jmp	player_run_draw                     	; 20f5c

loc_20f62:
	movea.l	tm_joystick(a0),a2                  	; 20f62
	tst.w	js_fire(a2)                         	; 20f66
	bpl.w	loc_20fb2                           	; 20f6a
	cmpi.w	#$10,ball_z                         	; 20f6e
	ble.w	joystick_start_slide                           	; 20f76
	move.w	#$d,pl_state(a5)                    	; 20f7a  state 13: player_header
	move.w	#$ffff,pl_half_heading(a5)          	; 20f80
	clr.w	pl_frame(a5)                        	; 20f86
	jmp	player_header_draw                           	; 20f8a

; FIRE, ball low: sliding tackle
joystick_start_slide:
	move.w	#$c,pl_state(a5)                    	; 20f90  state 12: player_tackle
	move.w	#$ffff,pl_half_heading(a5)          	; 20f96
	move.w	#$0,pl_target_x(a5)                 	; 20f9c
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 20fa2
	asl.w	pl_speed(a5)                        	; 20fa8
	jmp	player_tackle_draw                           	; 20fac

loc_20fb2:
	jsr	joystick_run                           	; 20fb2
	jmp	player_run_draw                     	; 20fb8

; Nobody has the ball
joystick_loose_ball:
	cmpi.l	#$40,pl_ball_distance(a5)           	; 20fbe
	bgt.w	joystick_ball_away                           	; 20fc6
	cmpi.w	#$c,ball_z                          	; 20fca
	bgt.w	joystick_ball_away                           	; 20fd2
	tst.w	pl_no_touch(a5)                     	; 20fd6
	ble.w	loc_20fea                           	; 20fda
	jsr	joystick_run                           	; 20fde
	jmp	player_run_draw                     	; 20fe4

loc_20fea:
	movea.l	tm_joystick(a0),a2                  	; 20fea
	tst.w	js_fire(a2)                         	; 20fee
	bpl.w	loc_21020                           	; 20ff2
	jsr	take_ball                           	; 20ff6
	move.w	#$b,pl_state(a5)                    	; 20ffc  state 11: player_to_play
	move.w	#$ffff,pl_half_heading(a5)          	; 21002
	clr.l	ball_vx                             	; 21008
	clr.l	ball_vy                             	; 2100e
	clr.l	ball_vz                             	; 21014
	jmp	player_run_draw                     	; 2101a

loc_21020:
	jsr	take_ball                           	; 21020
	jmp	player_run_draw                     	; 21026

; ... and it is out of reach. FIRE and high: header
joystick_ball_away:
	movea.l	tm_joystick(a0),a2                  	; 2102c
	tst.w	js_fire(a2)                         	; 21030
	bpl.w	loc_21066                           	; 21034
	cmpi.w	#$10,ball_z                         	; 21038
	ble.w	loc_2105a                           	; 21040
	move.w	#$d,pl_state(a5)                    	; 21044  state 13: player_header
	move.w	#$ffff,pl_half_heading(a5)          	; 2104a
	clr.w	pl_frame(a5)                        	; 21050
	jmp	player_header_draw                           	; 21054

loc_2105a:
	jsr	joystick_run                           	; 2105a
	jmp	player_run_draw                     	; 21060

loc_21066:
	jsr	joystick_run                           	; 21066
	jmp	player_run_draw                     	; 2106c

; He has the ball. FIRE just after a touch: shoots
joystick_owns_ball:
	tst.w	pl_no_touch(a5)                     	; 21072
	ble.w	joystick_dribble_test                           	; 21076
	movea.l	tm_joystick(a0),a2                  	; 2107a
	tst.w	js_fire(a2)                         	; 2107e
	bpl.w	joystick_chip_test                           	; 21082
	move.w	pl_heading(a5),d0                   	; 21086
	jsr	shoot                               	; 2108a
	move.l	a5,last_kicker                        	; 21090
	jmp	player_run_draw                     	; 21096

; The stick pulled right back just after a touch: a lob
joystick_chip_test:
	move.w	(a2),d6                             	; 2109c
	bmi.w	loc_210e4                           	; 2109e
	move.w	pl_heading(a5),d0                   	; 210a2
	sub.w	d6,d0                               	; 210a6
	bpl.w	loc_210ae                           	; 210a8
	neg.w	d0                                  	; 210ac

loc_210ae:
	cmpi.w	#$4,d0                              	; 210ae
	blt.w	loc_210be                           	; 210b2
	move.w	#$8,d1                              	; 210b6
	sub.w	d0,d1                               	; 210ba
	move.w	d1,d0                               	; 210bc

loc_210be:
	cmpi.w	#$3,d0                              	; 210be
	blt.w	loc_210dc                           	; 210c2
	move.w	pl_heading(a5),d4                   	; 210c6
	jsr	lob                           	; 210ca
	move.l	a5,last_kicker                        	; 210d0
	jmp	player_run_draw                     	; 210d6

loc_210dc:
	cmp.w	pl_heading(a5),d6                   	; 210dc
	bne.w	joystick_dribble_test                           	; 210e0

loc_210e4:
	jsr	joystick_run                           	; 210e4
	jmp	player_run_draw                     	; 210ea

; The ball is at his feet. FIRE: traps it
joystick_dribble_test:
	cmpi.l	#$40,pl_ball_distance(a5)           	; 210f0
	bgt.w	joystick_losing_ball                           	; 210f8
	cmpi.w	#$c,ball_z                          	; 210fc
	bgt.w	joystick_losing_ball                           	; 21104
	move.w	#$12c,pl_hold(a5)                   	; 21108
	jsr	note_ball_owner                     	; 2110e
	movea.l	tm_joystick(a0),a2                  	; 21114
	tst.w	js_fire(a2)                         	; 21118
	bpl.w	joystick_knock_on                           	; 2111c
	move.w	#$b,pl_state(a5)                    	; 21120  state 11: player_to_play
	move.w	#$ffff,pl_half_heading(a5)          	; 21126
	clr.l	ball_vx                             	; 2112c
	clr.l	ball_vy                             	; 21132
	clr.l	ball_vz                             	; 21138
	clr.w	pl_speed(a5)                        	; 2113e
	jmp	player_run_draw                     	; 21142

; Pushes it on in the direction of the stick
joystick_knock_on:
	move.w	(a2),d6                             	; 21148
	bmi.w	joystick_stand_still                           	; 2114a
	move.l	a5,last_player                        	; 2114e
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 21154
	move.w	d6,pl_heading(a5)                   	; 2115a
	jsr	dribble                             	; 2115e
	move.l	a5,last_kicker                        	; 21164
	jmp	player_run_draw                     	; 2116a

; Stick centred: stops
joystick_stand_still:
	jsr	player_stop                           	; 21170
	jmp	player_run_draw                     	; 21176

; The ball is out of reach. Loses it when pl_hold has run out
joystick_losing_ball:
	subi.w	#$1,pl_hold(a5)                     	; 2117c
	bge.w	loc_2118a                           	; 21182
	clr.l	tm_owner(a0)                        	; 21186

loc_2118a:
	jsr	joystick_run                           	; 2118a
	jmp	player_run_draw                     	; 21190

; State 10. Takes control of the second nearest player while the thrower throws
joystick_throw_in:
	move.w	#$ffff,pl_half_heading(a5)          	; 21196
	move.l	tm_second_nearest(a0),tm_controlled(a0)	; 2119c
	jmp	throw_in_state                      	; 211a2

; state 11: ball held still while FIRE is down. Released with a direction = pass that way, or shoot if nobody is there; released without = play on
joystick_trap:
	move.w	#$ffff,pl_half_heading(a5)          	; 211a8
	cmpa.l	tm_owner(a0),a5                     	; 211ae
	bne.w	loc_2129e                           	; 211b2
	movea.l	tm_joystick(a0),a2                  	; 211b6
	tst.w	js_fire(a2)                         	; 211ba
	bpl.w	loc_211fa                           	; 211be
	tst.w	pl_no_touch(a5)                     	; 211c2
	bgt.w	loc_211da                           	; 211c6
	move.l	pl_x(a5),ball_x                     	; 211ca
	move.l	pl_y(a5),ball_y                     	; 211d2

loc_211da:
	move.w	(a2),d6                             	; 211da
	bpl.w	loc_211ec                           	; 211dc
	jsr	player_stop                           	; 211e0
	jmp	player_run_draw                     	; 211e6

loc_211ec:
	move.w	d6,pl_heading(a5)                   	; 211ec
	clr.w	pl_speed(a5)                        	; 211f0
	jmp	player_run_draw                     	; 211f4

loc_211fa:
	move.w	(a2),d6                             	; 211fa
	bmi.w	loc_2129e                           	; 211fc
	jsr	scan_for_pass                           	; 21200
	move.w	pl_heading(a5),d0                   	; 21206
	btst	d0,d2                               	; 2120a
	bne.w	loc_21266                           	; 2120c
	move.w	d0,d1                               	; 21210
	addi.w	#$1,d0                              	; 21212
	andi.w	#$7,d0                              	; 21216
	btst	d0,d2                               	; 2121a
	beq.w	loc_21256                           	; 2121c
	subi.w	#$1,d1                              	; 21220
	andi.w	#$7,d1                              	; 21224
	btst	d1,d2                               	; 21228
	beq.w	loc_21266                           	; 2122a
	lea.l	near_team_player,a3                        	; 2122e
	move.w	d0,d4                               	; 21234
	lsl.w	#$2,d4                              	; 21236
	movea.l	(a3,d4.w),a4                        	; 21238
	move.l	pl_ball_distance(a4),d5             	; 2123c
	move.w	d1,d4                               	; 21240
	lsl.w	#$2,d4                              	; 21242
	movea.l	(a3,d4.w),a4                        	; 21244
	cmp.l	pl_ball_distance(a4),d5             	; 21248
	blt.w	loc_21266                           	; 2124c
	move.w	d1,d0                               	; 21250
	bra.w	loc_21266                           	; 21252

loc_21256:
	subi.w	#$1,d1                              	; 21256
	andi.w	#$7,d1                              	; 2125a
	btst	d1,d2                               	; 2125e
	beq.w	loc_21278                           	; 21260
	move.w	d1,d0                               	; 21264

loc_21266:
	jsr	pass_in_direction                           	; 21266
	move.l	a5,last_kicker                        	; 2126c
	jmp	player_run_draw                     	; 21272

loc_21278:
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 21278
	movea.l	tm_joystick(a0),a2                  	; 2127e
	move.w	d6,pl_heading(a5)                   	; 21282
	move.w	d6,d0                               	; 21286
	jsr	shoot                               	; 21288
	move.l	a5,last_kicker                        	; 2128e
	clr.l	tm_owner(a0)                        	; 21294
	jmp	player_run_draw                     	; 21298

loc_2129e:
	move.w	#$1,pl_state(a5)                    	; 2129e  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 212a4
	jmp	player_run_draw                     	; 212aa

; State 12. As player_tackle. Stays down while FIRE is held
joystick_tackle:
	move.w	#$ffff,pl_half_heading(a5)          	; 212b0
	move.w	pl_speed(a5),d0                     	; 212b6
	asr.w	#$5,d0                              	; 212ba
	sub.w	d0,pl_speed(a5)                     	; 212bc
	cmpi.w	#$20,pl_speed(a5)                   	; 212c0
	bgt.w	loc_212f0                           	; 212c6
	clr.w	pl_speed(a5)                        	; 212ca
	movea.l	tm_joystick(a0),a2                  	; 212ce
	tst.w	js_fire(a2)                         	; 212d2
	bmi.w	loc_212ea                           	; 212d6
	clr.w	pl_frame(a5)                        	; 212da
	move.w	#$1,pl_state(a5)                    	; 212de  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 212e4

loc_212ea:
	jmp	player_run_draw                     	; 212ea

loc_212f0:
	tst.l	tm_owner(a1)                        	; 212f0
	beq.w	loc_2131a                           	; 212f4
	movea.l	tm_owner(a1),a4                     	; 212f8
	move.w	pl_x(a4),d0                         	; 212fc
	move.w	pl_y(a4),d1                         	; 21300
	jsr	distance_sq                         	; 21304
	cmpi.l	#$64,d0                             	; 2130a
	bgt.w	loc_2131a                           	; 21310
	jsr	foul_check                          	; 21314

loc_2131a:
	cmpi.l	#$40,pl_ball_distance(a5)           	; 2131a
	bgt.w	loc_21352                           	; 21322
	cmpi.w	#$c,ball_z                          	; 21326
	bgt.w	loc_21352                           	; 2132e
	tst.w	pl_no_touch(a5)                     	; 21332
	bgt.w	loc_21352                           	; 21336
	jsr	note_ball_owner                     	; 2133a
	move.l	a5,last_kicker                        	; 21340
	move.w	#$1,pl_target_x(a5)                 	; 21346
	jsr	tackle_kick                           	; 2134c

loc_21352:
	jmp	player_tackle_draw                           	; 21352

; State 13. As player_header, but the stick gives the direction
joystick_header:
	move.w	#$ffff,pl_half_heading(a5)          	; 21358
	move.w	pl_frame(a5),d0                     	; 2135e
	bmi.w	loc_213ac                           	; 21362
	cmpi.l	#$24,pl_ball_distance(a5)           	; 21366
	bgt.w	loc_213cc                           	; 2136e
	cmpi.w	#$18,ball_z                         	; 21372
	bgt.w	loc_213cc                           	; 2137a
	tst.w	pl_no_touch(a5)                     	; 2137e
	bgt.w	loc_21394                           	; 21382
	movea.l	tm_joystick(a0),a2                  	; 21386
	move.w	(a2),d0                             	; 2138a
	bmi.w	loc_21394                           	; 2138c
	move.w	d0,pl_heading(a5)                   	; 21390

loc_21394:
	jsr	note_ball_owner                     	; 21394
	move.l	a5,last_kicker                        	; 2139a
	jsr	head_ball                           	; 213a0
	jmp	player_header_draw                           	; 213a6

loc_213ac:
	clr.w	pl_speed(a5)                        	; 213ac
	movea.l	tm_joystick(a0),a2                  	; 213b0
	tst.w	js_fire(a2)                         	; 213b4
	bmi.w	loc_213cc                           	; 213b8
	move.w	#$1,pl_state(a5)                    	; 213bc  state 1: player_play
	move.w	#$ffff,pl_half_heading(a5)          	; 213c2
	clr.w	pl_frame(a5)                        	; 213c8

loc_213cc:
	jmp	player_header_draw                           	; 213cc

; State 25. Shows the choice of nine corners, then kicks
player_corner_aim:
	move.w	#$ffff,pl_half_heading(a5)          	; 213d2
	subi.w	#$1,corner_timer                       	; 213d8
	cmpi.w	#$32,corner_timer                      	; 213e0
	bne.w	loc_213f8                           	; 213e8
	jsr	corner_selector_run                           	; 213ec
	move.w	d0,corner_type                        	; 213f2

loc_213f8:
	tst.w	corner_timer                           	; 213f8
	bgt.w	loc_2144a                           	; 213fe
	jsr	chase_ball_jump                           	; 21402
	cmpa.l	tm_owner(a0),a5                     	; 21408
	bne.w	loc_2144a                           	; 2140c
	move.w	corner_type,d0                        	; 21410
	jsr	corner_kick                         	; 21416
	move.w	#$1,d0                              	; 2141c  state 1: player_play
	movea.l	a0,a2                               	; 21420
	jsr	team_set_state                           	; 21422
	tst.w	practice_mode                           	; 21428
	bne.w	loc_2143a                           	; 2142e
	movea.l	a1,a2                               	; 21432
	jsr	team_set_state                           	; 21434

loc_2143a:
	jsr	note_ball_owner                     	; 2143a
	move.l	a5,last_kicker                        	; 21440
	clr.w	pl_frame(a5)                        	; 21446

loc_2144a:
	jmp	player_run_draw                     	; 2144a
	jmp	fatal_exit                          	; 21450

; A5 becomes the owner
take_ball:
	move.l	a5,tm_owner(a0)                     	; 21456
	clr.l	tm_owner(a1)                        	; 2145a
	move.w	#$c8,pl_hold(a5)                    	; 2145e
	jsr	note_ball_owner                     	; 21464
	rts	                                    	; 2146a

; Runs the way of the stick, a little faster than his skill: + 20. A2 = joystick
joystick_run:
	move.w	(a2),d6                             	; 2146c
	bmi.w	loc_21484                           	; 2146e
	move.w	d6,pl_heading(a5)                   	; 21472
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 21476
	addi.w	#$14,pl_speed(a5)                   	; 2147c
	rts	                                    	; 21482

loc_21484:
	clr.w	pl_speed(a5)                        	; 21484
	rts	                                    	; 21488

; Speed 0
player_stop:
	clr.w	pl_speed(a5)                        	; 2148a
	rts	                                    	; 2148e
		; never reached
	dc.w	$3b52,$0008,$3b6d,$0024,$000a,$066d,$0014,$000a	; 21490
	dc.w	$4e75                               	; 214a0

loc_214a2:
	jmp	fatal_exit                          	; 214a2
