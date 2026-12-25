; rules.s - match phases: kick-off, goals, fouls, cards, throw-ins, corners, half time

	move.w	corner_picture_y,d1                        	; 229b2
	jsr	corner_selector_draw(pc)                       	; 229b8
	jsr	ball_hide                           	; 229bc
	clr.l	corner_cursor_blit                           	; 229c2
	move.w	#$ffff,d4                           	; 229c8

; Loop until FIRE. Moves the cursor when the stick moves
corner_selector_loop:
	jsr	joystick_read(pc)                   	; 229cc
	move.w	corner_picture_x,d0                        	; 229d0
	move.w	corner_picture_y,d1                        	; 229d6
	movea.l	tm_joystick(a0),a2                  	; 229dc
	move.w	(a2),d2                             	; 229e0
	addi.w	#$1,d2                              	; 229e2
	cmp.w	d2,d4                               	; 229e6
	beq.w	corner_chosen                           	; 229e8
	lea.l	corner_cursor_blit,a3                        	; 229ec
	jsr	xor_erase                           	; 229f2
	move.w	d2,d4                               	; 229f8
	lsl.w	#$2,d2                              	; 229fa
	lea.l	corner_cursor_offsets,a3                        	; 229fc
	add.w	(a3,d2.w),d0                        	; 22a02
	add.w	$2(a3,d2.w),d1                      	; 22a06
	lea.l	corner_cursor_blit,a3                        	; 22a0a
	move.w	#$27c,d3                            	; 22a10
	jsr	ball_draw_xor                       	; 22a14

; FIRE: removes the pictures and returns D0 = corner type 0-8: 0 for the stick centred, else its direction + 1
corner_chosen:
	tst.w	js_fire(a2)                         	; 22a1a
	bpl.s	corner_selector_loop                           	; 22a1e
	lea.l	corner_cursor_blit,a3                        	; 22a20
	jsr	xor_erase                           	; 22a26
	move.w	corner_picture_x,d0                        	; 22a2c
	move.w	corner_picture_y,d1                        	; 22a32
	jsr	corner_selector_draw(pc)                       	; 22a38
	move.w	(a2),d0                             	; 22a3c
	addi.w	#$1,d0                              	; 22a3e
	move.w	d0,-(a7)                            	; 22a42
	jsr	ball_draw                           	; 22a44
	move.w	(a7)+,d0                            	; 22a4a
	movem.l	(a7)+,d1-d7/a0-a6                   	; 22a4c
	rts	                                    	; 22a50

loc_22a52:
	jmp	fatal_exit                          	; 22a52

; Start of a half: no foul, normal play, no injury time
rules_init:
	clr.w	foul_flag                           	; 22a58
	clr.w	match_phase                           	; 22a5e
	clr.l	injury_time                           	; 22a64
	rts	                                    	; 22a6a

; with a tiny random push, so the first bounce differs
ball_to_centre:
	move.l	#$1c80000,ball_x                    	; 22a6c
	move.l	#$2b80000,ball_y                    	; 22a76
	move.l	#$20,ball_z                         	; 22a80
	jsr	random                              	; 22a8a
	move.w	rnd_seed,d0                         	; 22a90
	andi.l	#$ffff,d0                           	; 22a96
	divu.w	#$7d0,d0                            	; 22a9c
	swap	d0                                  	; 22aa0
	jsr	random                              	; 22aa2
	move.w	rnd_seed,d1                         	; 22aa8
	andi.l	#$ffff,d1                           	; 22aae
	divu.w	#$7d0,d1                            	; 22ab4
	swap	d1                                  	; 22ab8
	subi.w	#$3e8,d0                            	; 22aba
	subi.w	#$3e8,d1                            	; 22abe
	ext.l	d0                                  	; 22ac2
	ext.l	d1                                  	; 22ac4
	move.l	d0,ball_vx                          	; 22ac6
	move.l	d1,ball_vy                          	; 22acc
	clr.l	ball_vz                             	; 22ad2
	clr.w	ball_out_state                      	; 22ad8
	lea.l	ball_x,a2                           	; 22ade
	move.l	a2,camera_target                        	; 22ae4
	tst.w	ball_visible                           	; 22aea
	bne.w	loc_22afa                           	; 22af0
	jsr	ball_draw                           	; 22af4

loc_22afa:
	rts	                                    	; 22afa

; D0 = state for team A, D1 = state for team B
teams_set_states:
	lea.l	team_a,a0                           	; 22afc
	lea.l	team_b,a1                           	; 22b02

; D0 = state for team A0, D1 = state for team A1
teams_set_states_2:
	movea.l	tm_players(a0),a5                   	; 22b08
	move.w	#$a,d6                              	; 22b0c

loc_22b10:
	tst.w	pl_state(a5)                        	; 22b10
	beq.w	loc_22b22                           	; 22b14
	move.w	d0,pl_state(a5)                     	; 22b18
	move.w	#$ffff,pl_half_heading(a5)          	; 22b1c

loc_22b22:
	adda.l	#pl_sizeof,a5                       	; 22b22
	dbra	d6,loc_22b10                        	; 22b28
	movea.l	tm_players(a1),a5                   	; 22b2c
	move.w	#$a,d6                              	; 22b30

loc_22b34:
	tst.w	pl_state(a5)                        	; 22b34
	beq.w	loc_22b46                           	; 22b38
	move.w	d1,pl_state(a5)                     	; 22b3c
	move.w	#$ffff,pl_half_heading(a5)          	; 22b40

loc_22b46:
	adda.l	#pl_sizeof,a5                       	; 22b46
	dbra	d6,loc_22b34                        	; 22b4c
	rts	                                    	; 22b50

; Z set when nobody on the pitch has any speed
anyone_moving:
	movea.l	team_a,a2                           	; 22b52
	move.w	#$15,d6                             	; 22b58

loc_22b5c:
	tst.w	pl_state(a2)                        	; 22b5c
	beq.w	loc_22b68                           	; 22b60
	tst.w	pl_speed(a2)                        	; 22b64

loc_22b68:
	adda.l	#pl_sizeof,a2                       	; 22b68
	dbne	d6,loc_22b5c                        	; 22b6e
	rts	                                    	; 22b72

; Both teams for this half: side, joystick, formation. For practice removes the players who are not needed
halves_setup:
	move.w	ends_swapped,d1                        	; 22b74
	eori.w	#$1,d1                              	; 22b7a
	move.w	#$0,d2                              	; 22b7e
	move.l	joystick_a,d3                        	; 22b82
	move.w	formation_a,d4                        	; 22b88
	jsr	team_prepare_half                           	; 22b8e
	tst.w	practice_mode                           	; 22b94
	bne.w	loc_22bba                           	; 22b9a
	move.w	ends_swapped,d1                        	; 22b9e
	move.w	#$1,d2                              	; 22ba4
	move.l	joystick_b,d3                        	; 22ba8
	move.w	formation_b,d4                        	; 22bae
	jsr	team_prepare_half                           	; 22bb4

loc_22bba:
	tst.w	practice_penalties                           	; 22bba
	beq.w	loc_22c0a                           	; 22bc0
	movea.l	team_a,a5                           	; 22bc4
	move.w	#$9,d0                              	; 22bca
	adda.l	#pl_sizeof,a5                       	; 22bce

loc_22bd4:
	clr.w	pl_state(a5)                        	; 22bd4
	adda.l	#pl_sizeof,a5                       	; 22bd8
	dbra	d0,loc_22bd4                        	; 22bde
	movea.l	team_b,a5                           	; 22be2
	clr.w	pl_state(a5)                        	; 22be8
	adda.l	#pl_sizeof,a5                       	; 22bec
	adda.l	#pl_sizeof,a5                       	; 22bf2
	move.w	#$8,d0                              	; 22bf8

loc_22bfc:
	clr.w	pl_state(a5)                        	; 22bfc
	adda.l	#pl_sizeof,a5                       	; 22c00
	dbra	d0,loc_22bfc                        	; 22c06

loc_22c0a:
	rts	                                    	; 22c0a

; Start of a half: the ball, the camera, the walk-on, the clock. Practice penalties go their own way
match_setup:
	tst.w	practice_penalties                           	; 22c0c
	bne.w	loc_22cba                           	; 22c12
	jsr	sound_kick_off                           	; 22c16
	jsr	ball_to_centre(pc)                       	; 22c1c
	move.l	#$300000,camera_point                  	; 22c20
	move.l	#$2b80000,camera_point_y                 	; 22c2a
	lea.l	camera_point,a2                        	; 22c34
	move.l	a2,camera_target                        	; 22c3a
	jsr	halves_setup(pc)                    	; 22c40
	move.w	#$a,match_phase                       	; 22c44  phase 10: phase_walk_on
	clr.w	match_over                          	; 22c4c
	clr.w	second_half                           	; 22c52
	tst.l	match_clock                         	; 22c58
	beq.w	loc_22c6a                           	; 22c5e
	move.w	#$1,second_half                       	; 22c62

loc_22c6a:
	clr.w	time_is_up                           	; 22c6a
	movea.l	team_a,a4                           	; 22c70
	move.w	#$15,d7                             	; 22c76

loc_22c7a:
	cmpi.w	#$2,pl_cards(a4)                    	; 22c7a
	blt.w	loc_22c8a                           	; 22c80
	jsr	player_remove                           	; 22c84

loc_22c8a:
	adda.l	#pl_sizeof,a4                       	; 22c8a
	dbra	d7,loc_22c7a                        	; 22c90
	rts	                                    	; 22c94

; Prints (XOR) the number of the penalty
practice_round_draw:
	move.w	#$28,print_x                      	; 22c96
	move.w	#$be,print_y                      	; 22c9e
	move.w	#$1,print_style                       	; 22ca6
	move.w	practice_round,d0                        	; 22cae
	jmp	print_number                        	; 22cb4

loc_22cba:
	move.w	#$0,practice_round                       	; 22cba
	jsr	halves_setup(pc)                    	; 22cc2
	jsr	practice_penalty_next                           	; 22cc6
	rts	                                    	; 22ccc

; Next penalty: puts the keeper, the player and the ball in place
practice_penalty_next:
	addi.w	#$1,practice_round                       	; 22cce
	jsr	practice_round_draw(pc)                       	; 22cd6
	clr.w	match_over                          	; 22cda
	clr.w	second_half                           	; 22ce0
	clr.w	practice_scored                           	; 22ce6
	movea.l	team_b,a5                           	; 22cec
	adda.l	#pl_sizeof,a5                       	; 22cf2
	move.w	#$1c8,pl_x(a5)                      	; 22cf8
	move.w	#$f0,pl_y(a5)                       	; 22cfe
	clr.w	pl_frame(a5)                        	; 22d04
	clr.w	pl_speed(a5)                        	; 22d08
	movea.l	team_a,a4                           	; 22d0c
	move.w	#$1c8,pl_x(a4)                      	; 22d12
	move.w	#$20,pl_y(a4)                       	; 22d18
	move.w	#$2b,pl_state(a4)                   	; 22d1e  state 43: player_leave_area
	clr.w	pl_action(a4)                       	; 22d24
	clr.w	pl_frame(a4)                        	; 22d28
	clr.w	pl_speed(a4)                        	; 22d2c
	move.l	a5,fouled_player                        	; 22d30
	move.w	#$1c8,ball_x                        	; 22d36
	move.w	#$8c,ball_y                         	; 22d3e
	clr.w	ball_z                              	; 22d46
	clr.l	ball_vx                             	; 22d4c
	clr.l	ball_vy                             	; 22d52
	clr.l	ball_vz                             	; 22d58
	jsr	ball_draw                           	; 22d5e
	clr.w	ball_out_state                      	; 22d64
	lea.l	team_a,a0                           	; 22d6a
	tst.l	tm_joystick(a0)                     	; 22d70
	beq.w	loc_22d80                           	; 22d74
	move.l	team_a,tm_controlled(a0)            	; 22d78

loc_22d80:
	tst.w	tm_end(a0)                          	; 22d80
	beq.w	loc_22d9c                           	; 22d84
	move.w	#$480,pl_y(a5)                      	; 22d88
	move.w	#$550,pl_y(a4)                      	; 22d8e
	move.w	#$4e4,ball_y                        	; 22d94

loc_22d9c:
	move.w	#$29,pl_state(a5)                   	; 22d9c  state 41: player_penalty_wait
	move.w	#$20,match_phase                      	; 22da2  phase 32: phase_penalty_ready
	move.l	#$1c80000,camera_point                 	; 22daa
	move.l	#$500000,camera_point_y                  	; 22db4
	cmpi.w	#$2b8,ball_y                        	; 22dbe
	blt.w	loc_22dd4                           	; 22dc6
	move.l	#$5200000,camera_point_y                 	; 22dca

loc_22dd4:
	lea.l	camera_point,a2                        	; 22dd4
	move.l	a2,camera_target                        	; 22dda
	lea.l	message_buffer,a3                        	; 22de0
	move.w	#$400,print_style                     	; 22de6
		; text 2: PRACTICE PENALTIES
	movea.w	#$2,a4                              	; 22dee
	jsr	get_text                           	; 22df2
	jsr	print_string                        	; 22df8
	move.b	#$0,(a3)                            	; 22dfe
	lea.l	message_buffer,a3                        	; 22e02
	move.l	a3,new_message                        	; 22e08
	move.w	#$2710,message_timer                    	; 22e0e
	move.w	#$64,phase_timer                      	; 22e16
	rts	                                    	; 22e1e

; The clock has run out: whistle, message, and phase 12
half_over:
	tst.w	time_is_up                           	; 22e20
	bne.w	loc_22e8a                           	; 22e26
	jsr	sound_final_whistle                           	; 22e2a
	move.w	#$1,time_is_up                       	; 22e30
	move.w	#$4,d0                              	; 22e38  team A: state 4: player_walk_off
	move.w	#$4,d1                              	; 22e3c  team B: state 4: player_walk_off
	jsr	teams_set_states(pc)                       	; 22e40
	move.w	#$c,match_phase                       	; 22e44  phase 12: phase_final_whistle
	clr.w	clock_running                           	; 22e4c
	move.w	#$64,phase_timer                      	; 22e52
		; text 26: HALF TIME
	movea.w	#$1a,a4                             	; 22e5a
	jsr	get_text                           	; 22e5e
	movea.l	a4,a2                               	; 22e64
	tst.w	second_half                           	; 22e66
	beq.w	loc_22e7c                           	; 22e6c
		; text 25: FULL TIME
	movea.w	#$19,a4                             	; 22e70
	jsr	get_text                           	; 22e74
	movea.l	a4,a2                               	; 22e7a

loc_22e7c:
	move.l	a2,new_message                        	; 22e7c
	move.w	#$2710,message_timer                    	; 22e82

loc_22e8a:
	rts	                                    	; 22e8a

; Phase 0. Play goes on. Looks for a foul, the ball out, or a goal, and starts the phase for it
phase_play:
	tst.w	foul_flag                           	; 22e8c
	beq.w	loc_22ea4                           	; 22e92
	move.w	#$14,match_phase                      	; 22e96  phase 20: phase_judge_foul
	jmp	loc_23476                           	; 22e9e

loc_22ea4:
	tst.w	ball_out_state                      	; 22ea4
	beq.w	loc_22f04                           	; 22eaa
	cmpi.w	#$1,ball_out_state                  	; 22eae
	beq.w	loc_22ef6                           	; 22eb6
	cmpi.w	#$2,ball_out_state                  	; 22eba
	beq.w	loc_22eee                           	; 22ec2
	cmpi.w	#$3,ball_out_state                  	; 22ec6
	beq.w	loc_22ee0                           	; 22ece
	move.w	#$17,match_phase                      	; 22ed2  phase 23: phase_goal_b
	jmp	loc_23476                           	; 22eda

loc_22ee0:
	move.w	#$16,match_phase                      	; 22ee0  phase 22: phase_goal_a
	jmp	loc_23476                           	; 22ee8

loc_22eee:
	jsr	goal_kick_or_corner                           	; 22eee
	rts	                                    	; 22ef4

loc_22ef6:
	move.w	#$15,match_phase                      	; 22ef6  phase 21: phase_give_throw_in
	jmp	loc_23476                           	; 22efe

loc_22f04:
	rts	                                    	; 22f04

; Over the goal line: the side that touched it last decides
goal_kick_or_corner:
	movea.l	last_team,a0                        	; 22f06
	movea.l	other_team,a1                        	; 22f0c
	tst.l	other_team                           	; 22f12
	beq.w	loc_22f54                           	; 22f18
	tst.w	practice_mode                           	; 22f1c
	bne.w	loc_22f64                           	; 22f22
	tst.l	last_team                           	; 22f26
	beq.w	loc_22f54                           	; 22f2c
	tst.w	tm_end(a0)                          	; 22f30
	beq.w	loc_22f46                           	; 22f34
	tst.w	ball_out_y                           	; 22f38
	ble.w	loc_22f56                           	; 22f3e
	bra.w	loc_22f64                           	; 22f42

loc_22f46:
	tst.w	ball_out_y                           	; 22f46
	bgt.w	loc_22f56                           	; 22f4c
	bra.w	loc_22f64                           	; 22f50

loc_22f54:
	rts	                                    	; 22f54

loc_22f56:
	move.w	#$18,match_phase                      	; 22f56  phase 24: phase_give_goal_kick
	jmp	loc_23476                           	; 22f5e

loc_22f64:
	move.w	#$19,match_phase                      	; 22f64  phase 25: phase_give_corner
	jmp	loc_23476                           	; 22f6c

; Phase 20. The offender's running total goes up; if a random number below the referee's limit is less, it is a card, the second one red
phase_judge_foul:
	jsr	random                              	; 22f72
	move.w	rnd_seed,d0                         	; 22f78
	andi.l	#$ffff,d0                           	; 22f7e
	divu.w	#$19,d0                             	; 22f84
	swap	d0                                  	; 22f88
	addi.w	#$32,d0                             	; 22f8a
	move.w	d0,phase_timer                        	; 22f8e
	movea.l	fouling_player,a4                        	; 22f94
	move.l	a4,last_player                        	; 22f9a
	jsr	random                              	; 22fa0
	move.w	rnd_seed,d0                         	; 22fa6
	andi.l	#$ffff,d0                           	; 22fac
	divu.w	referee_limit,d0                        	; 22fb2
	swap	d0                                  	; 22fb8
	addi.w	#$1,pl_fouls(a4)                    	; 22fba
	cmp.w	pl_fouls(a4),d0                     	; 22fc0
	bge.w	loc_22ffa                           	; 22fc4
	addi.w	#$1,pl_cards(a4)                    	; 22fc8
	cmpi.w	#$2,pl_cards(a4)                    	; 22fce
	bne.w	loc_22fe4                           	; 22fd4
	move.w	#$f,match_phase                       	; 22fd8  phase 15: phase_red_card
	bra.w	loc_23016                           	; 22fe0

loc_22fe4:
	move.w	referee_after_card,d0                        	; 22fe4
	add.w	d0,pl_fouls(a4)                     	; 22fea
	move.w	#$10,match_phase                      	; 22fee  phase 16: phase_yellow_card
	bra.w	loc_23016                           	; 22ff6

loc_22ffa:
	move.w	referee_after_letoff,d0                        	; 22ffa
	add.w	d0,pl_fouls(a4)                     	; 23000
	move.l	fouled_player,camera_target                 	; 23004
	move.w	#$6,match_phase                       	; 2300e  phase 6: phase_foul

loc_23016:
	move.l	match_clock,stopped_at               	; 23016
	move.w	#$400,print_style                     	; 23020
	lea.l	message_buffer,a3                        	; 23028
		; text 22: FOUL BY
	movea.w	#$16,a4                             	; 2302e
	jsr	get_text                           	; 23032
	jsr	print_string                        	; 23038
	movea.l	fouling_player,a4                        	; 2303e
	adda.l	#pl_name,a4                         	; 23044
	jsr	print_string                        	; 2304a
	move.b	#$0,(a3)                            	; 23050
	lea.l	message_buffer,a3                        	; 23054
	move.l	a3,new_message                        	; 2305a
	move.w	#$190,message_timer                     	; 23060
	lea.l	script_foul,a2                        	; 23068
	jsr	sound_whistle_a2                           	; 2306e
	tst.w	crowd_off                           	; 23074
	bne.w	loc_2308a                           	; 2307a
	lea.l	script_foul_crowd,a2                        	; 2307e
	jsr	sound_crowd_a2                           	; 23084

loc_2308a:
	rts	                                    	; 2308a

; Phase 22. Goal for team A: score, message, celebration, kick-off to B
phase_goal_a:
	addi.w	#$1,score_a                       	; 2308c
	tst.w	practice_mode                           	; 23094
	bne.w	loc_2311a                           	; 2309a
	move.w	#$1,kick_off_team                       	; 2309e
	move.w	#$2,d1                              	; 230a6  team B: state 2: player_our_kick_off
	move.w	#$3,d0                              	; 230aa  team A: state 3: player_their_kick_off
	jsr	teams_set_states(pc)                       	; 230ae
	move.w	#$96,phase_timer                      	; 230b2
	move.w	#$1e,match_phase                      	; 230ba  phase 30: phase_show_scorer
	lea.l	message_buffer,a3                        	; 230c2
	move.w	#$400,print_style                     	; 230c8
		; text 53: GOAL! -
	movea.w	#$35,a4                             	; 230d0
	jsr	get_text                           	; 230d4
	jsr	print_string                        	; 230da
	lea.l	team_a,a0                           	; 230e0
	lea.l	tm_name(a0),a4                      	; 230e6
	jsr	print_string                        	; 230ea
	move.b	#$0,(a3)                            	; 230f0
	lea.l	message_buffer,a3                        	; 230f4
	move.l	a3,new_message                        	; 230fa
	move.w	#$96,message_timer                      	; 23100
	movea.l	last_kicker,a2                        	; 23108
	cmpa.l	team_b,a2                           	; 2310e
	blt.w	celebrate_goal                           	; 23114
	rts	                                    	; 23118

loc_2311a:
	move.w	#$0,kick_off_team                       	; 2311a
	move.w	#$2,d0                              	; 23122  team A: state 2: player_our_kick_off
	move.w	#$3,d1                              	; 23126  team B: state 3: player_their_kick_off
	jsr	teams_set_states(pc)                       	; 2312a
	move.w	#$12c,phase_timer                     	; 2312e
	move.w	#$9,match_phase                       	; 23136  phase 9: phase_goal_scored
	rts	                                    	; 2313e

; Phase 23. Goal for team B
phase_goal_b:
	addi.w	#$1,score_b                       	; 23140
	move.w	#$0,kick_off_team                       	; 23148
	move.w	#$2,d0                              	; 23150  team A: state 2: player_our_kick_off
	move.w	#$3,d1                              	; 23154  team B: state 3: player_their_kick_off
	jsr	teams_set_states(pc)                       	; 23158
	move.w	#$96,phase_timer                      	; 2315c
	move.w	#$1e,match_phase                      	; 23164  phase 30: phase_show_scorer
	lea.l	message_buffer,a3                        	; 2316c
	move.w	#$400,print_style                     	; 23172
		; text 53: GOAL! -
	movea.w	#$35,a4                             	; 2317a
	jsr	get_text                           	; 2317e
	jsr	print_string                        	; 23184
	lea.l	team_b,a0                           	; 2318a
	lea.l	tm_name(a0),a4                      	; 23190
	jsr	print_string                        	; 23194
	move.b	#$0,(a3)                            	; 2319a
	lea.l	message_buffer,a3                        	; 2319e
	move.l	a3,new_message                        	; 231a4
	move.w	#$96,message_timer                      	; 231aa
	movea.l	last_kicker,a2                        	; 231b2
	cmpa.l	team_b,a2                           	; 231b8
	bge.w	celebrate_goal                           	; 231be
	rts	                                    	; 231c2

; The scorer A2 celebrates: state 35, whistle and crowd
celebrate_goal:
	move.w	#$23,pl_state(a2)                   	; 231c4  state 35: player_celebrate_jump
	clr.w	pl_frame(a2)                        	; 231ca
	lea.l	script_final_whistle,a2                        	; 231ce
	jsr	sound_whistle_a2                           	; 231d4
	tst.w	crowd_off                           	; 231da
	bne.w	loc_231f0                           	; 231e0
	lea.l	script_goal_crowd,a2                        	; 231e4
	jsr	sound_crowd_a2                           	; 231ea

loc_231f0:
	rts	                                    	; 231f0

; Phase 21. Whistle, message, and the nearest player of the other side goes to fetch the ball
phase_give_throw_in:
	jsr	sound_whistle                           	; 231f2
	cmpi.w	#$10,ball_out_y                      	; 231f8
	bge.w	loc_2320c                           	; 23200
	move.w	#$10,ball_out_y                      	; 23204

loc_2320c:
	cmpi.w	#$560,ball_out_y                     	; 2320c
	ble.w	loc_23220                           	; 23214
	move.w	#$560,ball_out_y                     	; 23218

loc_23220:
		; text 55: THROW IN
	movea.w	#$37,a4                             	; 23220
	jsr	get_text                           	; 23224
	movea.l	a4,a2                               	; 2322a
	move.l	a2,new_message                        	; 2322c
	move.w	#$96,message_timer                      	; 23232
	movea.l	other_team,a0                        	; 2323a
	tst.l	other_team                           	; 23240
	beq.w	loc_23306                           	; 23246
	movea.l	tm_players(a0),a5                   	; 2324a
	move.w	#$a,d6                              	; 2324e

loc_23252:
	tst.w	pl_state(a5)                        	; 23252
	beq.w	loc_2329a                           	; 23256
	cmpa.l	tm_nearest(a0),a5                   	; 2325a
	bne.w	loc_23274                           	; 2325e
	move.w	#$9,pl_state(a5)                    	; 23262  state 9: player_fetch_throw_in
	move.l	a5,throw_in_player                        	; 23268
	jmp	loc_2329a                           	; 2326e

loc_23274:
	cmpi.l	#$1fa40,pl_ball_distance(a5)        	; 23274
	blt.w	loc_23288                           	; 2327c
	cmpa.l	tm_second_nearest(a0),a5            	; 23280
	bne.w	loc_23294                           	; 23284

loc_23288:
	move.w	#$7,pl_state(a5)                    	; 23288  state 7: player_our_throw_near
	jmp	loc_2329a                           	; 2328e

loc_23294:
	move.w	#$5,pl_state(a5)                    	; 23294  state 5: player_our_throw_far

loc_2329a:
	adda.l	#pl_sizeof,a5                       	; 2329a
	dbra	d6,loc_23252                        	; 232a0
	tst.w	practice_mode                           	; 232a4
	bne.w	loc_23306                           	; 232aa
	movea.l	last_team,a1                        	; 232ae
	tst.l	last_team                           	; 232b4
	beq.w	loc_23306                           	; 232ba
	movea.l	tm_players(a1),a5                   	; 232be
	move.w	#$a,d6                              	; 232c2

loc_232c6:
	tst.w	pl_state(a5)                        	; 232c6
	beq.w	loc_232fc                           	; 232ca
	cmpi.l	#$1fa40,pl_ball_distance(a5)        	; 232ce
	blt.w	loc_232ea                           	; 232d6
	cmpa.l	tm_nearest(a1),a5                   	; 232da
	beq.w	loc_232ea                           	; 232de
	cmpa.l	tm_second_nearest(a1),a5            	; 232e2
	bne.w	loc_232f6                           	; 232e6

loc_232ea:
	move.w	#$8,pl_state(a5)                    	; 232ea  state 8: player_their_throw_near
	jmp	loc_232fc                           	; 232f0

loc_232f6:
	move.w	#$6,pl_state(a5)                    	; 232f6  state 6: player_their_throw_far

loc_232fc:
	adda.l	#pl_sizeof,a5                       	; 232fc
	dbra	d6,loc_232c6                        	; 23302

loc_23306:
	move.w	#$3,match_phase                       	; 23306  phase 3: phase_throw_in
	rts	                                    	; 2330e

; Phase 24. Whistle, message, everybody to his goal-kick place
phase_give_goal_kick:
	jsr	sound_whistle                           	; 23310
		; text 23: GOAL KICK
	movea.w	#$17,a4                             	; 23316
	jsr	get_text                           	; 2331a
	movea.l	a4,a2                               	; 23320
	move.l	a2,new_message                        	; 23322
	move.w	#$15e,message_timer                     	; 23328
	move.w	#$11,d0                             	; 23330  team A0: state 17: player_their_goal_kick
	move.w	#$10,d1                             	; 23334  team A1: state 16: player_our_goal_kick
	jsr	teams_set_states_2(pc)                       	; 23338
	move.w	#$5,match_phase                       	; 2333c  phase 5: phase_goal_kick
	rts	                                    	; 23344

; Phase 25. Whistle, message, and the nearest player goes to the corner
phase_give_corner:
	jsr	sound_whistle                           	; 23346
		; text 54: CORNER KICK
	movea.w	#$36,a4                             	; 2334c
	jsr	get_text                           	; 23350
	movea.l	a4,a2                               	; 23356
	move.l	a2,new_message                        	; 23358
	move.w	#$15e,message_timer                     	; 2335e
	movea.l	tm_players(a1),a5                   	; 23366
	move.w	#$a,d6                              	; 2336a

loc_2336e:
	tst.w	pl_state(a5)                        	; 2336e
	beq.w	loc_233d0                           	; 23372
	cmpa.l	tm_nearest(a1),a5                   	; 23376
	bne.w	loc_233ca                           	; 2337a
	move.w	#$17,pl_state(a5)                   	; 2337e  state 23: player_corner_run
	clr.l	last_player                           	; 23384
	move.l	a5,corner_player                        	; 2338a
	cmpi.w	#$1c8,ball_out_x                     	; 23390
	blt.w	loc_233a6                           	; 23398
	move.w	#$3bc,pl_target_x(a5)               	; 2339c
	bra.w	loc_233ac                           	; 233a2

loc_233a6:
	move.w	#$ffd4,pl_target_x(a5)              	; 233a6

loc_233ac:
	tst.w	ball_out_y                           	; 233ac
	bgt.w	loc_233c0                           	; 233b2
	move.w	#$ffd4,pl_target_y(a5)              	; 233b6
	bra.w	loc_233c6                           	; 233bc

loc_233c0:
	move.w	#$59c,pl_target_y(a5)               	; 233c0

loc_233c6:
	bra.w	loc_233d0                           	; 233c6

loc_233ca:
	move.w	#$15,pl_state(a5)                   	; 233ca  state 21: player_our_corner

loc_233d0:
	adda.l	#pl_sizeof,a5                       	; 233d0
	dbra	d6,loc_2336e                        	; 233d6
	tst.w	practice_mode                           	; 233da
	bne.w	loc_23404                           	; 233e0
	movea.l	tm_players(a0),a5                   	; 233e4
	move.w	#$a,d6                              	; 233e8

loc_233ec:
	tst.w	pl_state(a5)                        	; 233ec
	beq.w	loc_233fa                           	; 233f0
	move.w	#$16,pl_state(a5)                   	; 233f4  state 22: player_their_corner

loc_233fa:
	adda.l	#pl_sizeof,a5                       	; 233fa
	dbra	d6,loc_233ec                        	; 23400

loc_23404:
	move.w	#$4,match_phase                       	; 23404  phase 4: phase_corner
	rts	                                    	; 2340c

; match clock, then a jump through rule_table on the current phase
rules_update:
	tst.w	clock_running                           	; 2340e
	beq.w	loc_23422                           	; 23414
	addi.l	#$1,match_clock                     	; 23418

loc_23422:
	jsr	panel_update                        	; 23422
	move.l	match_clock,d0                      	; 23428
	cmp.l	match_end_time,d0                        	; 2342e
	blt.w	loc_23476                           	; 23434
	tst.l	injury_time                           	; 23438
	beq.w	loc_23472                           	; 2343e
	move.l	injury_time,d0                        	; 23442
	add.l	d0,match_end_time                        	; 23448
	clr.l	injury_time                           	; 2344e
		; text 24: INJURY TIME
	movea.w	#$18,a4                             	; 23454
	jsr	get_text                           	; 23458
	movea.l	a4,a2                               	; 2345e
	move.l	a2,new_message                        	; 23460
	move.w	#$7530,message_timer                    	; 23466
	bra.w	loc_23476                           	; 2346e

loc_23472:
	jsr	half_over(pc)                       	; 23472

loc_23476:
	move.w	match_phase,d0                        	; 23476
	movea.l	frame_hook,a2                        	; 2347c
	jsr	(a2)                                	; 23482
	move.w	d0,match_phase                        	; 23484
	lsl.w	#$2,d0                              	; 2348a
	lea.l	rule_table,a2                       	; 2348c
	movea.l	(a2,d0.w),a2                        	; 23492
	jmp	(a2)                                	; 23496

; 36 phase handlers, indexed by the current match phase
rule_table:
	dc.l	phase_play                           	; 23498
	dc.l	phase_wait_still                           	; 2349c
	dc.l	phase_kick_off                           	; 234a0
	dc.l	phase_throw_in                           	; 234a4
	dc.l	phase_corner                           	; 234a8
	dc.l	phase_goal_kick                           	; 234ac
	dc.l	phase_foul                           	; 234b0
	dc.l	phase_free_kick_ready                           	; 234b4
	dc.l	phase_free_kick                           	; 234b8
	dc.l	phase_goal_scored                           	; 234bc
	dc.l	phase_walk_on                           	; 234c0
	dc.l	phase_line_up                           	; 234c4
	dc.l	phase_final_whistle                           	; 234c8
	dc.l	phase_walk_off                           	; 234cc
	dc.l	phase_end                           	; 234d0
	dc.l	phase_red_card                           	; 234d4
	dc.l	phase_yellow_card                           	; 234d8
	dc.l	phase_sent_off                           	; 234dc
	dc.l	phase_booked                           	; 234e0
	dc.l	phase_sent_off_wait                           	; 234e4
	dc.l	phase_judge_foul                           	; 234e8
	dc.l	phase_give_throw_in                           	; 234ec
	dc.l	phase_goal_a                           	; 234f0
	dc.l	phase_goal_b                           	; 234f4
	dc.l	phase_give_goal_kick                           	; 234f8
	dc.l	phase_give_corner                           	; 234fc
	dc.l	phase_unused                           	; 23500
	dc.l	phase_unused                           	; 23504
	dc.l	phase_unused                           	; 23508
	dc.l	phase_unused                           	; 2350c
	dc.l	phase_show_scorer                           	; 23510
	dc.l	phase_penalty_wait                           	; 23514
	dc.l	phase_penalty_ready                           	; 23518
	dc.l	phase_give_penalty                           	; 2351c
	dc.l	phase_penalty_kick                           	; 23520
	dc.l	phase_penalty_result                           	; 23524

; Nothing
phase_unused:
	rts	                                    	; 23528

; Phase 1. Before a kick-off: until everybody stands still
phase_wait_still:
	jsr	anyone_moving(pc)                       	; 2352a
	bne.w	loc_23542                           	; 2352e
	move.w	#$2,match_phase                       	; 23532  phase 2: phase_kick_off
	move.w	#$f,phase_timer                       	; 2353a

loc_23542:
	rts	                                    	; 23542

; Phase 2. 15 frames later: everybody to state 1, the nearest player of the side kicks off
phase_kick_off:
	subi.w	#$1,phase_timer                       	; 23544
	bgt.w	loc_2359e                           	; 2354c
	move.w	#$1,d0                              	; 23550  team A: state 1: player_play
	move.w	#$1,d1                              	; 23554  team B: state 1: player_play
	jsr	teams_set_states(pc)                       	; 23558
	move.w	#$0,match_phase                       	; 2355c  phase 0: phase_play
	lea.l	ball_x,a2                           	; 23564
	move.l	a2,camera_target                        	; 2356a
	lea.l	team_a,a2                           	; 23570
	tst.w	kick_off_team                           	; 23576
	beq.w	loc_23586                           	; 2357c
	lea.l	team_b,a2                           	; 23580

loc_23586:
	movea.l	tm_nearest(a2),a5                   	; 23586
	move.w	#$1f,pl_state(a5)                   	; 2358a  state 31: player_kick_off
	move.w	#$1,clock_running                       	; 23590
	jsr	sound_whistle                           	; 23598

loc_2359e:
	rts	                                    	; 2359e

; Phase 3. Until the ball is in play again, then everybody to state 1
phase_throw_in:
	tst.w	ball_out_state                      	; 235a0
	bne.w	loc_235cc                           	; 235a6
	movea.l	throw_in_player,a2                        	; 235aa
	move.w	pl_state(a2),d2                     	; 235b0
	move.w	#$1,d0                              	; 235b4  team A: state 1: player_play
	move.w	#$1,d1                              	; 235b8  team B: state 1: player_play
	jsr	teams_set_states(pc)                       	; 235bc
	move.w	d2,pl_state(a2)                     	; 235c0
	move.w	#$0,match_phase                       	; 235c4  phase 0: phase_play

loc_235cc:
	rts	                                    	; 235cc

; Phase 4. Until the corner has been taken
phase_corner:
	movea.l	corner_player,a2                        	; 235ce
	cmpa.l	last_player,a2                        	; 235d4
	bne.w	loc_235f2                           	; 235da
	move.w	#$1,d0                              	; 235de  team A: state 1: player_play
	move.w	#$1,d1                              	; 235e2  team B: state 1: player_play
	jsr	teams_set_states(pc)                       	; 235e6
	move.w	#$0,match_phase                       	; 235ea  phase 0: phase_play

loc_235f2:
	rts	                                    	; 235f2

; Phase 5. Until the ball rolls out
phase_goal_kick:
	tst.w	ball_out_state                      	; 235f4
	bne.w	loc_23622                           	; 235fa
	move.w	ball_vy,d0                          	; 235fe
	bpl.w	loc_2360a                           	; 23604
	not.w	d0                                  	; 23608

loc_2360a:
	beq.w	loc_23622                           	; 2360a
	move.w	#$1,d0                              	; 2360e  team A: state 1: player_play
	move.w	#$1,d1                              	; 23612  team B: state 1: player_play
	jsr	teams_set_states(pc)                       	; 23616
	move.w	#$0,match_phase                       	; 2361a  phase 0: phase_play

loc_23622:
	rts	                                    	; 23622

; Phase 6. The offender has been shown long enough: puts the ball down and sends everybody to his place
phase_foul:
	subi.w	#$1,phase_timer                       	; 23624
	bgt.w	loc_236a0                           	; 2362c
	movea.l	fouled_team,a0                        	; 23630
	movea.l	fouling_team,a1                        	; 23636
	movea.l	fouled_player,a2                        	; 2363c
	move.w	pl_state(a2),d2                     	; 23642
	move.w	#$1a,d0                             	; 23646  team A0: state 26: player_our_free_kick
	move.w	#$1b,d1                             	; 2364a  team A1: state 27: player_their_free_kick
	jsr	teams_set_states_2(pc)                       	; 2364e
	move.w	d2,pl_state(a2)                     	; 23652
	move.w	foul_x,ball_x                    	; 23656
	move.w	foul_y,ball_y                    	; 23660
	clr.w	ball_z                              	; 2366a
	clr.l	ball_vx                             	; 23670
	clr.l	ball_vy                             	; 23676
	clr.l	ball_vz                             	; 2367c
	clr.w	ball_out_state                      	; 23682
	tst.w	ball_visible                           	; 23688
	bne.w	loc_23698                           	; 2368e
	jsr	ball_draw                           	; 23692

loc_23698:
	move.w	#$7,match_phase                       	; 23698  phase 7: phase_free_kick_ready

loc_236a0:
	rts	                                    	; 236a0

; Phase 7. Until the player is there. In the penalty area: a penalty instead
phase_free_kick_ready:
	jsr	foul_in_area                           	; 236a2
	bne.w	loc_236cc                           	; 236a8
	movea.l	fouled_player,a4                        	; 236ac
	cmpi.w	#$1,pl_state(a4)                    	; 236b2  state 1: player_play
	bne.w	loc_236ca                           	; 236b8
	move.w	#$1c,pl_state(a4)                   	; 236bc  state 28: player_free_kick_run
	move.w	#$8,match_phase                       	; 236c2  phase 8: phase_free_kick

loc_236ca:
	rts	                                    	; 236ca

loc_236cc:
	move.w	#$21,match_phase                      	; 236cc  phase 33: phase_give_penalty
	rts	                                    	; 236d4

; Phase 8. Until the kick is taken. The time lost becomes injury time
phase_free_kick:
	movea.l	fouled_player,a2                        	; 236d6
	cmpa.l	last_player,a2                        	; 236dc
	bne.w	loc_23724                           	; 236e2
	move.w	pl_state(a2),d2                     	; 236e6
	move.w	#$1,d0                              	; 236ea  team A: state 1: player_play
	move.w	#$1,d1                              	; 236ee  team B: state 1: player_play
	jsr	teams_set_states(pc)                       	; 236f2
	move.w	d2,pl_state(a2)                     	; 236f6
	lea.l	ball_x,a2                           	; 236fa
	move.l	a2,camera_target                        	; 23700
	clr.w	foul_flag                           	; 23706
	clr.w	match_phase                           	; 2370c
	move.l	match_clock,d0                      	; 23712
	sub.l	stopped_at,d0                        	; 23718
	add.l	d0,injury_time                        	; 2371e

loc_23724:
	rts	                                    	; 23724

; Phase 9. The celebration, then back to the middle
phase_goal_scored:
	subi.w	#$1,phase_timer                       	; 23726
	bgt.w	loc_2373e                           	; 2372e
	move.w	#$1,match_phase                       	; 23732  phase 1: phase_wait_still
	jsr	ball_to_centre(pc)                       	; 2373a

loc_2373e:
	rts	                                    	; 2373e

; Phase 10. Until everybody is at his place in the line-up. The camera follows the side that kicks off
phase_walk_on:
	jsr	anyone_moving(pc)                       	; 23740
	bne.w	loc_2375a                           	; 23744
	move.w	#$b,match_phase                       	; 23748  phase 11: phase_line_up
	move.w	#$64,phase_timer                      	; 23750
	rts	                                    	; 23758

loc_2375a:
	tst.w	kick_off_team                           	; 2375a
	beq.w	loc_2376e                           	; 23760
	movea.l	team_b,a2                           	; 23764
	bra.w	loc_23774                           	; 2376a

loc_2376e:
	movea.l	team_a,a2                           	; 2376e

loc_23774:
	adda.l	#5*pl_sizeof,a2                     	; 23774
	move.l	camera_target,d0                        	; 2377a
	cmp.l	pl_x(a2),d0                         	; 23780
	bgt.w	loc_2378e                           	; 23784
	move.l	a2,camera_target                        	; 23788

loc_2378e:
	rts	                                    	; 2378e

; Phase 11. 100 frames in line, then off to the kick-off places
phase_line_up:
	subi.w	#$1,phase_timer                       	; 23790
	bgt.w	loc_237e8                           	; 23798
	move.w	#$2,d0                              	; 2379c
	move.w	#$3,d1                              	; 237a0
	tst.w	kick_off_team                           	; 237a4
	beq.w	loc_237b6                           	; 237aa
	move.w	#$3,d0                              	; 237ae  team A: state 3: player_their_kick_off
	move.w	#$2,d1                              	; 237b2  team B: state 2: player_our_kick_off

loc_237b6:
	jsr	teams_set_states(pc)                       	; 237b6
	move.w	#$1,match_phase                       	; 237ba  phase 1: phase_wait_still
	movea.l	team_a,a2                           	; 237c2
	tst.w	kick_off_team                           	; 237c8
	beq.w	loc_237d8                           	; 237ce
	movea.l	team_b,a2                           	; 237d2

loc_237d8:
	adda.l	#9*pl_sizeof,a2                     	; 237d8
	lea.l	pl_x(a2),a2                         	; 237de
	move.l	a2,camera_target                        	; 237e2

loc_237e8:
	rts	                                    	; 237e8

; Phase 12. Moves the camera to the tunnel
phase_final_whistle:
	subi.w	#$1,phase_timer                       	; 237ea
	bgt.w	loc_23826                           	; 237f2
	move.l	#$700000,camera_point                  	; 237f6
	move.l	#$2b80000,camera_point_y                 	; 23800
	lea.l	camera_point,a2                        	; 2380a
	move.l	a2,camera_target                        	; 23810
	move.w	#$d,match_phase                       	; 23816  phase 13: phase_walk_off
	move.w	#$64,phase_timer                      	; 2381e

loc_23826:
	rts	                                    	; 23826

; Phase 13. Everybody walks off
phase_walk_off:
	subi.w	#$1,phase_timer                       	; 23828
	bgt.w	loc_23850                           	; 23830
	move.w	#$4,d0                              	; 23834  team A: state 4: player_walk_off
	move.w	#$4,d1                              	; 23838  team B: state 4: player_walk_off
	jsr	teams_set_states(pc)                       	; 2383c
	move.w	#$e,match_phase                       	; 23840  phase 14: phase_end
	move.w	#$64,phase_timer                      	; 23848

loc_23850:
	rts	                                    	; 23850

; Phase 14. 100 frames later: leaves the match loop
phase_end:
	subi.w	#$1,phase_timer                       	; 23852
	bgt.w	loc_23866                           	; 2385a
	move.w	#$1,match_over                      	; 2385e

loc_23866:
	rts	                                    	; 23866

; Phase 15. Shows the card, puts the ball down, and sends him off
phase_red_card:
	subi.w	#$1,phase_timer                       	; 23868
	bgt.w	loc_23966                           	; 23870
	movea.l	fouled_team,a0                        	; 23874
	movea.l	fouling_team,a1                        	; 2387a
	movea.l	fouled_player,a2                        	; 23880
	move.w	pl_state(a2),d2                     	; 23886
	move.w	#$1a,d0                             	; 2388a  team A0: state 26: player_our_free_kick
	move.w	#$1b,d1                             	; 2388e  team A1: state 27: player_their_free_kick
	jsr	teams_set_states_2(pc)                       	; 23892
	move.w	d2,pl_state(a2)                     	; 23896
	move.w	foul_x,ball_x                    	; 2389a
	move.w	foul_y,ball_y                    	; 238a4
	clr.w	ball_z                              	; 238ae
	tst.w	ball_visible                           	; 238b4
	bne.w	loc_238c4                           	; 238ba
	jsr	ball_draw                           	; 238be

loc_238c4:
	clr.l	ball_vx                             	; 238c4
	clr.l	ball_vy                             	; 238ca
	clr.l	ball_vz                             	; 238d0
	clr.w	ball_out_state                      	; 238d6
	move.l	fouling_player,camera_target                 	; 238dc
	move.w	#$400,print_style                     	; 238e6
	lea.l	message_buffer,a3                        	; 238ee
		; text 29: RED CARD!
	movea.w	#$1d,a4                             	; 238f4
	jsr	get_text                           	; 238f8
	jsr	print_string                        	; 238fe
	movea.l	fouling_player,a4                        	; 23904
	move.w	#$22,pl_state(a4)                   	; 2390a  state 34: player_booked
	adda.l	#pl_name,a4                         	; 23910
	jsr	print_string                        	; 23916
	move.b	#$0,(a3)                            	; 2391c
	lea.l	message_buffer,a3                        	; 23920
	move.l	a3,new_message                        	; 23926
	move.w	#$7530,message_timer                    	; 2392c
	move.w	#$13,match_phase                      	; 23934  phase 19: phase_sent_off_wait
	move.w	#$96,phase_timer                      	; 2393c
	lea.l	script_red_card,a2                        	; 23944
	jsr	sound_whistle_a2                           	; 2394a
	tst.w	crowd_off                           	; 23950
	bne.w	loc_23966                           	; 23956
	lea.l	script_red_card_crowd,a2                        	; 2395a
	jsr	sound_crowd_a2                           	; 23960

loc_23966:
	rts	                                    	; 23966

; Phase 16. Shows the card and puts the ball down
phase_yellow_card:
	subi.w	#$1,phase_timer                       	; 23968
	bgt.w	loc_23a66                           	; 23970
	movea.l	fouled_team,a0                        	; 23974
	movea.l	fouling_team,a1                        	; 2397a
	movea.l	fouled_player,a2                        	; 23980
	move.w	pl_state(a2),d2                     	; 23986
	move.w	#$1a,d0                             	; 2398a  team A0: state 26: player_our_free_kick
	move.w	#$1b,d1                             	; 2398e  team A1: state 27: player_their_free_kick
	jsr	teams_set_states_2(pc)                       	; 23992
	move.w	d2,pl_state(a2)                     	; 23996
	move.w	foul_x,ball_x                    	; 2399a
	move.w	foul_y,ball_y                    	; 239a4
	clr.w	ball_z                              	; 239ae
	tst.w	ball_visible                           	; 239b4
	bne.w	loc_239c4                           	; 239ba
	jsr	ball_draw                           	; 239be

loc_239c4:
	clr.l	ball_vx                             	; 239c4
	clr.l	ball_vy                             	; 239ca
	clr.l	ball_vz                             	; 239d0
	clr.w	ball_out_state                      	; 239d6
	move.l	fouling_player,camera_target                 	; 239dc
	move.w	#$400,print_style                     	; 239e6
	lea.l	message_buffer,a3                        	; 239ee
		; text 28: YELLOW CARD!
	movea.w	#$1c,a4                             	; 239f4
	jsr	get_text                           	; 239f8
	jsr	print_string                        	; 239fe
	movea.l	fouling_player,a4                        	; 23a04
	move.w	#$22,pl_state(a4)                   	; 23a0a  state 34: player_booked
	adda.l	#pl_name,a4                         	; 23a10
	jsr	print_string                        	; 23a16
	move.b	#$0,(a3)                            	; 23a1c
	lea.l	message_buffer,a3                        	; 23a20
	move.l	a3,new_message                        	; 23a26
	move.w	#$12c,message_timer                     	; 23a2c
	move.w	#$96,phase_timer                      	; 23a34
	move.w	#$12,match_phase                      	; 23a3c  phase 18: phase_booked
	lea.l	script_yellow_card,a2                        	; 23a44
	jsr	sound_whistle_a2                           	; 23a4a
	tst.w	crowd_off                           	; 23a50
	bne.w	loc_23a66                           	; 23a56
	lea.l	script_yellow_card_crowd,a2                        	; 23a5a
	jsr	sound_crowd_a2                           	; 23a60

loc_23a66:
	rts	                                    	; 23a66

; Phase 17. The camera follows him to the side line, where he disappears
phase_sent_off:
	movea.l	fouled_player,a3                        	; 23a68
	move.w	#$e,pl_state(a3)                    	; 23a6e  state 14: player_fall
	move.w	#$a00,pl_frame(a3)                  	; 23a74
	movea.l	fouling_player,a4                        	; 23a7a
	cmpi.w	#$8c,pl_x(a4)                       	; 23a80
	bgt.w	loc_23aca                           	; 23a86
	lea.l	sent_off_camera,a2                        	; 23a8a
	move.l	a2,camera_target                        	; 23a90
	cmpi.w	#$ffc4,pl_x(a4)                     	; 23a96
	bge.w	loc_23ac8                           	; 23a9c
	jsr	player_remove                           	; 23aa0
	move.l	fouled_player,camera_target                 	; 23aa6
	move.w	#$32,phase_timer                      	; 23ab0
	move.w	#$7,match_phase                       	; 23ab8  phase 7: phase_free_kick_ready
	move.w	#$1,message_timer                       	; 23ac0

loc_23ac8:
	rts	                                    	; 23ac8

loc_23aca:
	move.l	pl_x(a4),sent_off_camera            	; 23aca
	move.l	pl_y(a4),sent_off_camera_y          	; 23ad2
	rts	                                    	; 23ada

; Phase 18. 50 frames, then on with the free kick
phase_booked:
	subi.w	#$1,phase_timer                       	; 23adc
	bgt.w	loc_23b02                           	; 23ae4
	move.l	fouled_player,camera_target                 	; 23ae8
	move.w	#$32,phase_timer                      	; 23af2
	move.w	#$7,match_phase                       	; 23afa  phase 7: phase_free_kick_ready

loc_23b02:
	rts	                                    	; 23b02

; Phase 19. He starts to walk off
phase_sent_off_wait:
	subi.w	#$1,phase_timer                       	; 23b04
	bgt.w	loc_23b24                           	; 23b0c
	move.w	#$11,match_phase                      	; 23b10  phase 17: phase_sent_off
	movea.l	fouling_player,a4                        	; 23b18
	move.w	#$4,pl_state(a4)                    	; 23b1e  state 4: player_walk_off

loc_23b24:
	rts	                                    	; 23b24

; Phase 30. SCORER and the name, 150 frames after the goal
phase_show_scorer:
	subi.w	#$1,phase_timer                       	; 23b26
	bgt.w	loc_23b8e                           	; 23b2e
	lea.l	message_buffer,a3                        	; 23b32
	move.w	#$400,print_style                     	; 23b38
		; text 56: SCORER -
	movea.w	#$38,a4                             	; 23b40
	jsr	get_text                           	; 23b44
	jsr	print_string                        	; 23b4a
	movea.l	last_kicker,a2                        	; 23b50
	move.l	a2,camera_target                        	; 23b56
	lea.l	pl_name(a2),a4                      	; 23b5c
	jsr	print_string                        	; 23b60
	move.b	#$0,(a3)                            	; 23b66
	lea.l	message_buffer,a3                        	; 23b6a
	move.l	a3,new_message                        	; 23b70
	move.w	#$96,message_timer                      	; 23b76
	move.w	#$9,match_phase                       	; 23b7e  phase 9: phase_goal_scored
	move.w	#$96,phase_timer                      	; 23b86

loc_23b8e:
	rts	                                    	; 23b8e

; Phase 31. PENALTY! Until the player is behind the ball
phase_penalty_wait:
	movea.l	fouled_player,a4                        	; 23b90
	cmpi.w	#$1,pl_state(a4)                    	; 23b96  state 1: player_play
	bne.w	loc_23c4c                           	; 23b9c
	move.w	#$29,pl_state(a4)                   	; 23ba0  state 41: player_penalty_wait
	move.w	#$20,match_phase                      	; 23ba6  phase 32: phase_penalty_ready
	move.l	#$1c80000,camera_point                 	; 23bae
	move.l	#$500000,camera_point_y                  	; 23bb8
	cmpi.w	#$2b8,ball_y                        	; 23bc2
	blt.w	loc_23bd8                           	; 23bca
	move.l	#$5200000,camera_point_y                 	; 23bce

loc_23bd8:
	lea.l	camera_point,a2                        	; 23bd8
	move.l	a2,camera_target                        	; 23bde
	lea.l	message_buffer,a3                        	; 23be4
	move.w	#$400,print_style                     	; 23bea
		; text 31: PENALTY!
	movea.w	#$1f,a4                             	; 23bf2
	jsr	get_text                           	; 23bf6
	jsr	print_string                        	; 23bfc
	move.b	#$0,(a3)                            	; 23c02
	move.w	#$1,clock_running                       	; 23c06
	lea.l	message_buffer,a3                        	; 23c0e
	move.l	a3,new_message                        	; 23c14
	move.w	#$1388,message_timer                    	; 23c1a
	move.w	#$64,phase_timer                      	; 23c22
	lea.l	script_penalty,a2                        	; 23c2a
	jsr	sound_whistle_a2                           	; 23c30
	tst.w	crowd_off                           	; 23c36
	bne.w	loc_23c4c                           	; 23c3c
	lea.l	script_penalty_crowd,a2                        	; 23c40
	jsr	sound_crowd_a2                           	; 23c46

loc_23c4c:
	rts	                                    	; 23c4c

; Phase 32. Until everybody stands still, then he may shoot
phase_penalty_ready:
	jsr	anyone_moving(pc)                       	; 23c4e
	bne.w	loc_23c82                           	; 23c52
	subi.w	#$1,phase_timer                       	; 23c56
	bge.w	loc_23c82                           	; 23c5e
	movea.l	fouled_player,a2                        	; 23c62
	move.w	#$2a,pl_state(a2)                   	; 23c68  state 42: player_penalty_run
	clr.w	foul_flag                           	; 23c6e
	move.w	#$22,match_phase                      	; 23c74  phase 34: phase_penalty_kick
	clr.w	clock_running                           	; 23c7c

loc_23c82:
	rts	                                    	; 23c82

; Phase 33. Puts the ball on the spot and sends everybody but two out of the area
phase_give_penalty:
	movea.l	fouled_team,a0                        	; 23c84
	movea.l	fouling_team,a1                        	; 23c8a
	movea.l	fouled_player,a2                        	; 23c90
	move.w	pl_state(a2),d2                     	; 23c96
	move.w	#$2b,d0                             	; 23c9a  team A0: state 43: player_leave_area
	move.w	#$2b,d1                             	; 23c9e  team A1: state 43: player_leave_area
	jsr	teams_set_states_2(pc)                       	; 23ca2
	move.w	d2,pl_state(a2)                     	; 23ca6
	move.w	#$1c8,ball_x                        	; 23caa
	move.w	#$8c,ball_y                         	; 23cb2
	clr.l	ball_z                              	; 23cba
	tst.w	tm_end(a0)                          	; 23cc0
	bne.w	loc_23cd0                           	; 23cc4
	move.w	#$4e4,ball_y                        	; 23cc8

loc_23cd0:
	clr.l	ball_vx                             	; 23cd0
	clr.l	ball_vy                             	; 23cd6
	clr.l	ball_vz                             	; 23cdc
	clr.w	ball_out_state                      	; 23ce2
	move.w	#$1f,match_phase                      	; 23ce8  phase 31: phase_penalty_wait
	tst.w	ball_visible                           	; 23cf0
	bne.w	loc_23d00                           	; 23cf6
	jsr	ball_draw                           	; 23cfa

loc_23d00:
	rts	                                    	; 23d00

; Phase 34. Until the ball has left the spot
phase_penalty_kick:
	move.w	camera_point_y,d0                        	; 23d02
	cmpi.w	#$2b8,d0                            	; 23d08
	blt.w	loc_23d18                           	; 23d0c
	move.w	#$570,d1                            	; 23d10
	sub.w	d0,d1                               	; 23d14
	move.w	d1,d0                               	; 23d16

loc_23d18:
	move.w	ball_y,d1                           	; 23d18
	cmpi.w	#$2b8,d1                            	; 23d1e
	blt.w	loc_23d2e                           	; 23d22
	move.w	#$570,d2                            	; 23d26
	sub.w	d1,d2                               	; 23d2a
	move.w	d2,d1                               	; 23d2c

loc_23d2e:
	sub.w	d0,d1                               	; 23d2e
	bpl.w	loc_23d60                           	; 23d30
	clr.w	match_phase                           	; 23d34
	lea.l	ball_x,a2                           	; 23d3a
	move.l	a2,camera_target                        	; 23d40
	tst.w	practice_penalties                           	; 23d46
	beq.w	loc_23d60                           	; 23d4c
	move.w	#$23,match_phase                      	; 23d50  phase 35: phase_penalty_result
	move.w	#$c8,phase_timer                      	; 23d58

loc_23d60:
	move.w	#$1,clock_running                       	; 23d60
	rts	                                    	; 23d68

; Phase 35. Practice only: 4 seconds to see if it goes in, then the next one, five in all
phase_penalty_result:
	subi.w	#$1,phase_timer                       	; 23d6a
	ble.w	loc_23d8e                           	; 23d72
	cmpi.w	#$3,ball_out_state                  	; 23d76
	blt.w	loc_23dca                           	; 23d7e
	move.w	#$1,practice_scored                       	; 23d82
	bra.w	loc_23dca                           	; 23d8a

loc_23d8e:
	tst.w	practice_scored                           	; 23d8e
	beq.w	loc_23da6                           	; 23d94
	addi.w	#$1,score_b                       	; 23d98
	jsr	panel_update                        	; 23da0

loc_23da6:
	jsr	practice_round_draw(pc)                       	; 23da6
	cmpi.w	#$5,practice_round                       	; 23daa
	beq.w	loc_23dba                           	; 23db2
	jmp	practice_penalty_next(pc)                       	; 23db6

loc_23dba:
	move.w	#$e,match_phase                       	; 23dba  phase 14: phase_end
	move.w	#$64,phase_timer                      	; 23dc2

loc_23dca:
	rts	                                    	; 23dca

; Takes player A4 off the pitch: far away and state 0
player_remove:
	lea.l	pl_blit(a4),a3                      	; 23dcc
	jsr	xor_erase                           	; 23dd0
	move.w	#$ec78,pl_x(a4)                     	; 23dd6
	move.w	#$ec78,pl_y(a4)                     	; 23ddc
	move.w	#$0,pl_state(a4)                    	; 23de2  absent
	move.w	#$0,pl_speed(a4)                    	; 23de8
	rts	                                    	; 23dee

; D0 = -1 (NZ) if the foul was in the offender's own penalty area, else 0
foul_in_area:
	cmpi.w	#$d8,foul_y                      	; 23df0
	blt.w	loc_23e08                           	; 23df8
	cmpi.w	#$498,foul_y                     	; 23dfc
	blt.w	loc_23e50                           	; 23e04

loc_23e08:
	cmpi.w	#$c0,foul_x                      	; 23e08
	blt.w	loc_23e50                           	; 23e10
	cmpi.w	#$2d0,foul_x                     	; 23e14
	bgt.w	loc_23e50                           	; 23e1c
	movea.l	fouled_team,a2                        	; 23e20
	tst.w	tm_end(a2)                          	; 23e26
	bne.w	loc_23e3e                           	; 23e2a
	cmpi.w	#$2b8,foul_y                     	; 23e2e
	bgt.w	loc_23e4a                           	; 23e36
	bra.w	loc_23e50                           	; 23e3a

loc_23e3e:
	cmpi.w	#$2b8,foul_y                     	; 23e3e
	bgt.w	loc_23e50                           	; 23e46

loc_23e4a:
	move.w	#$ffff,d0                           	; 23e4a
	rts	                                    	; 23e4e

loc_23e50:
	move.w	#$0,d0                              	; 23e50
	rts	                                    	; 23e54

; Crowd at the kick-off. None of these play in practice mode
sound_kick_off:
	tst.w	practice_mode                           	; 23e56
	bne.w	loc_23e76                           	; 23e5c
	tst.w	crowd_off                           	; 23e60
	bne.w	loc_23e76                           	; 23e66
	lea.l	script_kick_off,a2                        	; 23e6a
	jsr	sfx_ch2                             	; 23e70

loc_23e76:
	rts	                                    	; 23e76

; One blow
sound_whistle:
	tst.w	practice_mode                           	; 23e78
	bne.w	loc_23e8e                           	; 23e7e
	lea.l	script_whistle,a2                        	; 23e82
	jsr	sfx_ch1                             	; 23e88

loc_23e8e:
	rts	                                    	; 23e8e

; Two blows
sound_final_whistle:
	tst.w	practice_mode                           	; 23e90
	bne.w	loc_23ea6                           	; 23e96
	lea.l	script_final_whistle,a2                        	; 23e9a
	jsr	sfx_ch1                             	; 23ea0

loc_23ea6:
	rts	                                    	; 23ea6

; Not used. Plays script_penalty
sound_penalty:
	lea.l	script_penalty,a2                        	; 23ea8
	jsr	sfx_ch1                             	; 23eae
	rts	                                    	; 23eb4

; Not used. Plays script_foul
sound_foul:
	lea.l	script_foul,a2                        	; 23eb6
	jsr	sfx_ch1                             	; 23ebc
	rts	                                    	; 23ec2

; Script A2 on the whistle's channel
sound_whistle_a2:
	tst.w	practice_mode                           	; 23ec4
	bne.w	loc_23ed4                           	; 23eca
	jsr	sfx_ch1                             	; 23ece

loc_23ed4:
	rts	                                    	; 23ed4

; Script A2 on the crowd's channel
sound_crowd_a2:
	tst.w	practice_mode                           	; 23ed6
	bne.w	loc_23ee6                           	; 23edc
	jsr	sfx_ch2                             	; 23ee0

loc_23ee6:
	rts	                                    	; 23ee6

; Start of a half: nothing shown yet
panel_init:
	clr.l	panel_player                           	; 23ee8
	clr.l	new_message                           	; 23eee
	clr.b	shown_message                           	; 23ef4
	clr.w	message_timer                           	; 23efa
	rts	                                    	; 23f00
