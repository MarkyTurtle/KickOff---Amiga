; rules.s - match phases: kick-off, goals, fouls, cards, throw-ins, corners, half time

	move.w	corner_picture_y,d1
	jsr	corner_selector_draw(pc)
	jsr	ball_hide
	clr.l	corner_cursor_blit
	move.w	#$ffff,d4

; Loop until FIRE. Moves the cursor when the stick moves
corner_selector_loop:
	jsr	joystick_read(pc)
	move.w	corner_picture_x,d0
	move.w	corner_picture_y,d1
	movea.l	tm_joystick(a0),a2
	move.w	(a2),d2
	addi.w	#$1,d2
	cmp.w	d2,d4
	beq.w	corner_chosen
	lea.l	corner_cursor_blit,a3
	jsr	xor_erase
	move.w	d2,d4
	lsl.w	#$2,d2
	lea.l	corner_cursor_offsets,a3
	add.w	(a3,d2.w),d0
	add.w	$2(a3,d2.w),d1
	lea.l	corner_cursor_blit,a3
	move.w	#$27c,d3
	jsr	ball_draw_xor

; FIRE: removes the pictures and returns D0 = corner type 0-8: 0 for the stick centred, else its direction + 1
corner_chosen:
	tst.w	js_fire(a2)
	bpl.s	corner_selector_loop
	lea.l	corner_cursor_blit,a3
	jsr	xor_erase
	move.w	corner_picture_x,d0
	move.w	corner_picture_y,d1
	jsr	corner_selector_draw(pc)
	move.w	(a2),d0
	addi.w	#$1,d0
	move.w	d0,-(a7)
	jsr	ball_draw
	move.w	(a7)+,d0
	movem.l	(a7)+,d1-d7/a0-a6
	rts

loc_232aa:
	jmp	fatal_exit

; Start of a half: no foul, normal play, no injury time
rules_init:
	clr.w	foul_flag
	clr.w	match_phase
	clr.l	injury_time
	clr.l	stopped_at
	rts

; with a tiny random push, so the first bounce differs
ball_to_centre:
	move.l	#$1c80000,ball_x
	move.l	#$2b80000,ball_y
	move.l	#$20,ball_z
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$7d0,d0
	swap	d0
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	#$7d0,d1
	swap	d1
	subi.w	#$3e8,d0
	subi.w	#$3e8,d1
	ext.l	d0
	ext.l	d1
	move.l	d0,ball_vx
	move.l	d1,ball_vy
	clr.l	ball_vz
	clr.w	ball_out_state
	lea.l	ball_x,a2
	move.l	a2,camera_target
	tst.w	ball_visible
	bne.w	loc_23358
	jsr	ball_draw

loc_23358:
	rts

; D0 = state for team A, D1 = state for team B
teams_set_states:
	lea.l	team_a,a0
	lea.l	team_b,a1

; D0 = state for team A0, D1 = state for team A1
teams_set_states_2:
	movea.l	tm_players(a0),a5
	move.w	#$a,d6

loc_2336e:
	tst.w	pl_state(a5)
	beq.w	loc_23380
	move.w	d0,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_23380:
	adda.l	#pl_sizeof,a5
	dbra	d6,loc_2336e
	movea.l	tm_players(a1),a5
	move.w	#$a,d6

loc_23392:
	tst.w	pl_state(a5)
	beq.w	loc_233a4
	move.w	d1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_233a4:
	adda.l	#pl_sizeof,a5
	dbra	d6,loc_23392
	rts

; Z set when nobody on the pitch has any speed
anyone_moving:
	movea.l	team_a,a2
	move.w	#$15,d6

loc_233ba:
	tst.w	pl_state(a2)
	beq.w	loc_233c6
	tst.w	pl_speed(a2)

loc_233c6:
	adda.l	#pl_sizeof,a2
	dbne	d6,loc_233ba
	rts

; Both teams for this half: side, joystick, formation. For practice removes the players who are not needed
halves_setup:
	move.w	ends_swapped,d1
	eori.w	#$1,d1
	move.w	#$0,d2
	move.l	joystick_a,d3
	move.w	formation_a,d4
	jsr	team_prepare_half
	tst.w	practice_mode
	bne.w	loc_23418
	move.w	ends_swapped,d1
	move.w	#$1,d2
	move.l	joystick_b,d3
	move.w	formation_b,d4
	jsr	team_prepare_half

loc_23418:
	tst.w	practice_penalties
	beq.w	loc_23468
	movea.l	team_a,a5
	move.w	#$9,d0
	adda.l	#pl_sizeof,a5

loc_23432:
	clr.w	pl_state(a5)
	adda.l	#pl_sizeof,a5
	dbra	d0,loc_23432
	movea.l	team_b,a5
	clr.w	pl_state(a5)
	adda.l	#pl_sizeof,a5
	adda.l	#pl_sizeof,a5
	move.w	#$8,d0

loc_2345a:
	clr.w	pl_state(a5)
	adda.l	#pl_sizeof,a5
	dbra	d0,loc_2345a

loc_23468:
	rts

; Start of a half: the ball, the camera, the walk-on, the clock. Practice penalties go their own way
match_setup:
	tst.w	practice_penalties
	bne.w	loc_23518
	jsr	sound_kick_off
	jsr	ball_to_centre(pc)
	move.l	#$940000,camera_point
	move.l	#$2b80000,camera_point_y
	lea.l	camera_point,a2
	move.l	a2,camera_target
	jsr	halves_setup(pc)
	move.w	#$a,match_phase
	clr.w	match_over
	clr.w	second_half
	tst.l	match_clock
	beq.w	loc_234c8
	move.w	#$1,second_half

loc_234c8:
	clr.w	time_is_up
	movea.l	team_a,a4
	move.w	#$15,d7

loc_234d8:
	cmpi.w	#$2,pl_cards(a4)
	blt.w	loc_234e8
	jsr	player_remove

loc_234e8:
	adda.l	#pl_sizeof,a4
	dbra	d7,loc_234d8
	rts

; Prints (XOR) the number of the penalty
practice_round_draw:
	move.w	#$28,print_x
	move.w	#$be,print_y
	move.w	#$1,print_style
	move.w	practice_round,d0
	jmp	print_number

loc_23518:
	move.w	#$0,practice_round
	jsr	halves_setup(pc)
	jsr	practice_penalty_next
	rts

; Next penalty: puts the keeper, the player and the ball in place
practice_penalty_next:
	addi.w	#$1,practice_round
	jsr	practice_round_draw(pc)
	clr.w	match_over
	clr.w	second_half
	clr.w	practice_scored
	movea.l	team_b,a5
	adda.l	#pl_sizeof,a5
	move.w	#$1c8,pl_x(a5)
	move.w	#$f0,pl_y(a5)
	clr.w	pl_frame(a5)
	clr.w	pl_speed(a5)
	movea.l	team_a,a4
	move.w	#$1c8,pl_x(a4)
	move.w	#$20,pl_y(a4)
	move.w	#$2b,pl_state(a4)
	clr.w	pl_action(a4)
	clr.w	pl_frame(a4)
	clr.w	pl_speed(a4)
	move.l	a5,fouled_player
	move.w	#$1c8,ball_x
	move.w	#$8c,ball_y
	clr.w	ball_z
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	jsr	ball_draw
	clr.w	ball_out_state
	lea.l	team_a,a0
	tst.l	tm_joystick(a0)
	beq.w	loc_235de
	move.l	team_a,tm_controlled(a0)

loc_235de:
	tst.w	tm_end(a0)
	beq.w	loc_235fa
	move.w	#$480,pl_y(a5)
	move.w	#$550,pl_y(a4)
	move.w	#$4e4,ball_y

loc_235fa:
	move.w	#$29,pl_state(a5)
	move.w	#$20,match_phase
	move.l	#$1c80000,camera_point
	move.l	#$500000,camera_point_y
	cmpi.w	#$2b8,ball_y
	blt.w	loc_23632
	move.l	#$5200000,camera_point_y

loc_23632:
	lea.l	camera_point,a2
	move.l	a2,camera_target
	lea.l	message_buffer,a3
	move.w	#$400,print_style
	movea.w	#$2,a4
	jsr	get_text
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$2710,message_timer
	move.w	#$64,phase_timer
	rts

; The clock has run out: whistle, message, and phase 12
half_over:
	tst.w	time_is_up
	bne.w	loc_236e8
	jsr	sound_final_whistle
	move.w	#$1,time_is_up
	move.w	#$4,d0
	move.w	#$4,d1
	jsr	teams_set_states(pc)
	move.w	#$c,match_phase
	clr.w	clock_running
	move.w	#$64,phase_timer
	movea.w	#$1a,a4
	jsr	get_text
	movea.l	a4,a2
	tst.w	second_half
	beq.w	loc_236da
	movea.w	#$19,a4
	jsr	get_text
	movea.l	a4,a2

loc_236da:
	move.l	a2,new_message
	move.w	#$2710,message_timer

loc_236e8:
	rts

; Phase 0. Play goes on. Looks for a foul, the ball out, or a goal, and starts the phase for it
phase_play:
	tst.w	foul_flag
	beq.w	loc_23702
	move.w	#$14,match_phase
	jmp	loc_23d60

loc_23702:
	tst.w	ball_out_state
	beq.w	loc_23762
	cmpi.w	#$1,ball_out_state
	beq.w	loc_23754
	cmpi.w	#$2,ball_out_state
	beq.w	loc_2374c
	cmpi.w	#$3,ball_out_state
	beq.w	loc_2373e
	move.w	#$17,match_phase
	jmp	loc_23d60

loc_2373e:
	move.w	#$16,match_phase
	jmp	loc_23d60

loc_2374c:
	jsr	goal_kick_or_corner
	rts

loc_23754:
	move.w	#$15,match_phase
	jmp	loc_23d60

loc_23762:
	rts

; Over the goal line: the side that touched it last decides
goal_kick_or_corner:
	movea.l	last_team,a0
	movea.l	other_team,a1
	tst.l	other_team
	beq.w	loc_237b2
	tst.w	practice_mode
	bne.w	loc_237c2
	tst.l	last_team
	beq.w	loc_237b2
	tst.w	tm_end(a0)
	beq.w	loc_237a4
	tst.w	ball_out_y
	ble.w	loc_237b4
	bra.w	loc_237c2

loc_237a4:
	tst.w	ball_out_y
	bgt.w	loc_237b4
	bra.w	loc_237c2

loc_237b2:
	rts

loc_237b4:
	move.w	#$18,match_phase
	jmp	loc_23d60

loc_237c2:
	move.w	#$19,match_phase
	jmp	loc_23d60

; Phase 20. The offender's running total goes up; if a random number below the referee's limit is less, it is a card, the second one red. A team that has lost five players gets no more red cards
phase_judge_foul:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$19,d0
	swap	d0
	addi.w	#$32,d0
	move.w	d0,phase_timer
	movea.l	fouling_player,a4
	move.l	a4,last_player
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	referee_limit,d0
	swap	d0
	addi.w	#$1,pl_fouls(a4)
	cmp.w	pl_fouls(a4),d0
	bge.w	loc_238c2
	addi.w	#$1,pl_cards(a4)
	cmpi.w	#$c8,referee_after_card
	bge.w	loc_2384c
	cmpi.w	#$1,pl_cards(a4)
	beq.w	loc_238ac
	cmpi.w	#$2,pl_cards(a4)
	bne.w	loc_238c2

loc_2384c:
	lea.l	team_b,a1
	move.l	tm_players(a1),d0
	cmp.l	a4,d0
	blt.w	loc_23862
	lea.l	team_a,a1

loc_23862:
	movea.l	tm_players(a1),a3
	moveq	#0,d0
	moveq	#10,d1

loc_2386a:
	tst.w	pl_state(a3)
	bne.w	loc_23874
	addq.w	#$1,d0

loc_23874:
	adda.l	#pl_sizeof,a3
	dbra	d1,loc_2386a
	cmpi.w	#$5,d0
	blt.w	loc_2389a
	cmpi.w	#$1,pl_cards(a4)
	bne.w	loc_238cc
	move.w	#$3,pl_cards(a4)
	bra.w	loc_238ac

loc_2389a:
	move.w	#$2,pl_cards(a4)
	move.w	#$f,match_phase
	bra.w	loc_238de

loc_238ac:
	move.w	referee_after_card,d0
	add.w	d0,pl_fouls(a4)
	move.w	#$10,match_phase
	bra.w	loc_238de

loc_238c2:
	move.w	referee_after_letoff,d0
	add.w	d0,pl_fouls(a4)

loc_238cc:
	move.l	fouled_player,camera_target
	move.w	#$6,match_phase

loc_238de:
	move.l	match_clock,stopped_at
	move.w	#$400,print_style
	lea.l	message_buffer,a3
	movea.w	#$16,a4
	jsr	get_text
	jsr	print_string
	movea.l	fouling_player,a4
	adda.l	#pl_name,a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$190,message_timer
	lea.l	script_foul,a2
	jsr	sound_whistle_a2
	tst.w	crowd_off
	bne.w	loc_23952
	lea.l	script_foul_crowd,a2
	jsr	sound_crowd_a2

loc_23952:
	rts

; Phase 22. Goal for team A: score, message, celebration, kick-off to B
phase_goal_a:
	addi.w	#$1,score_a
	tst.w	practice_mode
	bne.w	loc_239e2
	move.w	#$1,kick_off_team
	move.w	#$2,d1
	move.w	#$3,d0
	jsr	teams_set_states(pc)
	move.w	#$96,phase_timer
	move.w	#$1e,match_phase
	lea.l	message_buffer,a3
	move.w	#$400,print_style
	movea.w	#$35,a4
	jsr	get_text
	jsr	print_string
	lea.l	team_a,a0
	lea.l	tm_name(a0),a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$96,message_timer
	movea.l	last_kicker,a2
	cmpa.l	team_b,a2
	blt.w	celebrate_goal
	rts

loc_239e2:
	move.w	#$0,kick_off_team
	move.w	#$2,d0
	move.w	#$3,d1
	jsr	teams_set_states(pc)
	move.w	#$12c,phase_timer
	move.w	#$9,match_phase
	rts

; Phase 23. Goal for team B
phase_goal_b:
	addi.w	#$1,score_b
	move.w	#$0,kick_off_team
	move.w	#$2,d0
	move.w	#$3,d1
	jsr	teams_set_states(pc)
	move.w	#$96,phase_timer
	move.w	#$1e,match_phase
	lea.l	message_buffer,a3
	move.w	#$400,print_style
	movea.w	#$35,a4
	jsr	get_text
	jsr	print_string
	lea.l	team_b,a0
	lea.l	tm_name(a0),a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$96,message_timer
	movea.l	last_kicker,a2
	cmpa.l	team_b,a2
	bge.w	celebrate_goal
	rts

; The scorer A2 celebrates: state 35, whistle and crowd
celebrate_goal:
	move.w	#$23,pl_state(a2)
	clr.w	pl_frame(a2)
	lea.l	script_final_whistle,a2
	jsr	sound_whistle_a2
	tst.w	crowd_off
	bne.w	loc_23ab8
	lea.l	script_goal_crowd,a2
	jsr	sound_crowd_a2

loc_23ab8:
	rts

; Phase 21. Whistle, message, and the nearest player of the other side goes to fetch the ball
phase_give_throw_in:
	jsr	sound_whistle
	cmpi.w	#$10,ball_out_y
	bge.w	loc_23ad4
	move.w	#$10,ball_out_y

loc_23ad4:
	cmpi.w	#$560,ball_out_y
	ble.w	loc_23ae8
	move.w	#$560,ball_out_y

loc_23ae8:
	movea.w	#$37,a4
	jsr	get_text
	movea.l	a4,a2
	move.l	a2,new_message
	move.w	#$96,message_timer
	movea.l	other_team,a0
	tst.l	other_team
	beq.w	loc_23bce
	movea.l	tm_players(a0),a5
	move.w	#$a,d6

loc_23b1a:
	tst.w	pl_state(a5)
	beq.w	loc_23b62
	cmpa.l	tm_nearest(a0),a5
	bne.w	loc_23b3c
	move.w	#$9,pl_state(a5)
	move.l	a5,throw_in_player
	jmp	loc_23b62

loc_23b3c:
	cmpi.l	#$1fa40,pl_ball_distance(a5)
	blt.w	loc_23b50
	cmpa.l	tm_second_nearest(a0),a5
	bne.w	loc_23b5c

loc_23b50:
	move.w	#$7,pl_state(a5)
	jmp	loc_23b62

loc_23b5c:
	move.w	#$5,pl_state(a5)

loc_23b62:
	adda.l	#pl_sizeof,a5
	dbra	d6,loc_23b1a
	tst.w	practice_mode
	bne.w	loc_23bce
	movea.l	last_team,a1
	tst.l	last_team
	beq.w	loc_23bce
	movea.l	tm_players(a1),a5
	move.w	#$a,d6

loc_23b8e:
	tst.w	pl_state(a5)
	beq.w	loc_23bc4
	cmpi.l	#$1fa40,pl_ball_distance(a5)
	blt.w	loc_23bb2
	cmpa.l	tm_nearest(a1),a5
	beq.w	loc_23bb2
	cmpa.l	tm_second_nearest(a1),a5
	bne.w	loc_23bbe

loc_23bb2:
	move.w	#$8,pl_state(a5)
	jmp	loc_23bc4

loc_23bbe:
	move.w	#$6,pl_state(a5)

loc_23bc4:
	adda.l	#pl_sizeof,a5
	dbra	d6,loc_23b8e

loc_23bce:
	move.w	#$3,match_phase
	move.w	#$190,phase_timer
	rts

; Phase 24. Whistle, message, everybody to his goal-kick place
phase_give_goal_kick:
	jsr	sound_whistle
	movea.w	#$17,a4
	jsr	get_text
	movea.l	a4,a2
	move.l	a2,new_message
	move.w	#$15e,message_timer
	move.w	#$11,d0
	move.w	#$10,d1
	jsr	teams_set_states_2(pc)
	move.w	#$5,match_phase
	clr.l	last_player
	rts

; Phase 25. Whistle, message, and the nearest player goes to the corner
phase_give_corner:
	jsr	sound_whistle
	movea.w	#$36,a4
	jsr	get_text
	movea.l	a4,a2
	move.l	a2,new_message
	move.w	#$15e,message_timer
	movea.l	tm_players(a1),a5
	move.w	#$a,d6

loc_23c44:
	tst.w	pl_state(a5)
	beq.w	loc_23ca6
	cmpa.l	tm_nearest(a1),a5
	bne.w	loc_23ca0
	move.w	#$17,pl_state(a5)
	clr.l	last_player
	move.l	a5,corner_player
	cmpi.w	#$1c8,ball_out_x
	blt.w	loc_23c7c
	move.w	#$3bc,pl_target_x(a5)
	bra.w	loc_23c82

loc_23c7c:
	move.w	#$ffd4,pl_target_x(a5)

loc_23c82:
	tst.w	ball_out_y
	bgt.w	loc_23c96
	move.w	#$ffd4,pl_target_y(a5)
	bra.w	loc_23c9c

loc_23c96:
	move.w	#$59c,pl_target_y(a5)

loc_23c9c:
	bra.w	loc_23ca6

loc_23ca0:
	move.w	#$15,pl_state(a5)

loc_23ca6:
	adda.l	#pl_sizeof,a5
	dbra	d6,loc_23c44
	tst.w	practice_mode
	bne.w	loc_23cda
	movea.l	tm_players(a0),a5
	move.w	#$a,d6

loc_23cc2:
	tst.w	pl_state(a5)
	beq.w	loc_23cd0
	move.w	#$16,pl_state(a5)

loc_23cd0:
	adda.l	#pl_sizeof,a5
	dbra	d6,loc_23cc2

loc_23cda:
	move.w	#$4,match_phase
	rts

; Match clock, which stands still after a foul, then a jump through rule_table on the current phase
rules_update:
	tst.w	clock_running
	beq.w	loc_23cf8
	addi.l	#$1,match_clock

loc_23cf8:
	jsr	panel_update
	move.l	match_clock,d0
	cmp.l	match_end_time,d0
	blt.w	loc_23d60
	tst.l	stopped_at
	bne.w	loc_23d38
	tst.l	injury_time
	beq.w	loc_23d5c
	move.l	injury_time,d0
	add.l	d0,match_end_time
	clr.l	injury_time
	bra.w	loc_23d46

loc_23d38:
	move.l	match_end_time,match_clock
	bra.w	loc_23d60

loc_23d46:
	movea.w	#$18,a4
	jsr	get_text
	movea.l	a4,a2
	jsr	panel_set_standing_message
	bra.w	loc_23d60

loc_23d5c:
	jsr	half_over(pc)

loc_23d60:
	move.w	match_phase,d0
	movea.l	frame_hook,a2
	jsr	(a2)
	move.w	d0,match_phase
	lsl.w	#$2,d0
	lea.l	rule_table,a2
	movea.l	(a2,d0.w),a2
	jmp	(a2)

; 37 phase handlers, indexed by the current match phase
rule_table:
	dc.l	phase_play
	dc.l	phase_wait_still
	dc.l	phase_kick_off
	dc.l	phase_throw_in
	dc.l	phase_corner
	dc.l	phase_goal_kick
	dc.l	phase_foul
	dc.l	phase_free_kick_ready
	dc.l	phase_free_kick
	dc.l	phase_goal_scored
	dc.l	phase_walk_on
	dc.l	phase_line_up
	dc.l	phase_final_whistle
	dc.l	phase_walk_off
	dc.l	phase_end
	dc.l	phase_red_card
	dc.l	phase_yellow_card
	dc.l	phase_sent_off
	dc.l	phase_booked
	dc.l	phase_sent_off_wait
	dc.l	phase_judge_foul
	dc.l	phase_give_throw_in
	dc.l	phase_goal_a
	dc.l	phase_goal_b
	dc.l	phase_give_goal_kick
	dc.l	phase_give_corner
	dc.l	phase_unused
	dc.l	phase_unused
	dc.l	phase_unused
	dc.l	phase_unused
	dc.l	phase_show_scorer
	dc.l	phase_penalty_wait
	dc.l	phase_penalty_ready
	dc.l	phase_give_penalty
	dc.l	phase_penalty_kick
	dc.l	phase_penalty_result
	dc.l	phase_wait_kick_off

; Nothing
phase_unused:
	rts

; Phase 1. Before a kick-off: until everybody stands still
phase_wait_still:
	jsr	anyone_moving(pc)
	bne.w	loc_23e36
	move.w	#$2,match_phase
	move.w	#$f,phase_timer
	clr.l	last_player

loc_23e36:
	rts

; Phase 2. 15 frames later: the nearest player of the side kicks off
phase_kick_off:
	subi.w	#$1,phase_timer
	bgt.w	loc_23e92
	move.w	#$1,d0
	move.w	#$3,d1
	jsr	teams_set_states(pc)
	move.w	#$24,match_phase
	lea.l	ball_x,a2
	move.l	a2,camera_target
	lea.l	team_a,a2
	tst.w	kick_off_team
	beq.w	loc_23e7a
	lea.l	team_b,a2

loc_23e7a:
	movea.l	tm_nearest(a2),a5
	move.w	#$1f,pl_state(a5)
	move.w	#$1,clock_running
	jsr	sound_whistle

loc_23e92:
	rts

; Phase 36. New: the side that does not kick off stays back until the ball has been touched
phase_wait_kick_off:
	tst.l	last_player
	beq.w	loc_23eb0
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	clr.w	match_phase

loc_23eb0:
	rts

; Phase 3. Until the ball is in play again or 8 seconds are over, then everybody to state 1
phase_throw_in:
	subq.w	#$1,phase_timer
	blt.w	loc_23ec6
	tst.w	ball_out_state
	bne.w	loc_23ee8

loc_23ec6:
	movea.l	throw_in_player,a2
	move.w	pl_state(a2),d2
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	move.w	d2,pl_state(a2)
	move.w	#$0,match_phase

loc_23ee8:
	rts

; Phase 4. Until the corner has been taken
phase_corner:
	movea.l	corner_player,a2
	cmpa.l	last_player,a2
	bne.w	loc_23f0e
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	move.w	#$0,match_phase

loc_23f0e:
	rts

; Phase 5. Until somebody has touched the ball
phase_goal_kick:
	tst.l	last_player
	beq.w	loc_23f2e
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	move.w	#$0,match_phase

loc_23f2e:
	rts

; Phase 6. The offender has been shown long enough: puts the ball down and sends everybody to his place
phase_foul:
	subi.w	#$1,phase_timer
	bgt.w	loc_23fac
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	pl_state(a2),d2
	move.w	#$1a,d0
	move.w	#$1b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,pl_state(a2)
	move.w	foul_x,ball_x
	move.w	foul_y,ball_y
	clr.l	ball_z
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	ball_out_state
	tst.w	ball_visible
	bne.w	loc_23fa4
	jsr	ball_draw

loc_23fa4:
	move.w	#$7,match_phase

loc_23fac:
	rts

; Phase 7. Until the player is there. In the penalty area: a penalty instead
phase_free_kick_ready:
	jsr	foul_in_area
	bne.w	loc_23fd8
	movea.l	fouled_player,a4
	cmpi.w	#$1,pl_state(a4)
	bne.w	loc_23fd6
	move.w	#$1c,pl_state(a4)
	move.w	#$8,match_phase

loc_23fd6:
	rts

loc_23fd8:
	move.w	#$21,match_phase
	rts

; Phase 8. Until the kick is taken. The time lost becomes injury time
phase_free_kick:
	movea.l	fouled_player,a2
	cmpa.l	last_player,a2
	bne.w	loc_24036
	move.w	pl_state(a2),d2
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	move.w	d2,pl_state(a2)
	lea.l	ball_x,a2
	move.l	a2,camera_target
	clr.w	foul_flag
	clr.w	match_phase
	move.l	match_clock,d0
	sub.l	stopped_at,d0
	add.l	d0,injury_time
	clr.l	stopped_at

loc_24036:
	rts

; Phase 9. The celebration, then back to the middle
phase_goal_scored:
	subi.w	#$1,phase_timer
	bgt.w	loc_24050
	move.w	#$1,match_phase
	jsr	ball_to_centre(pc)

loc_24050:
	rts

; Phase 10. Until everybody is at his place in the line-up
phase_walk_on:
	jsr	anyone_moving(pc)
	bne.w	loc_2406a
	move.w	#$b,match_phase
	move.w	#$64,phase_timer

loc_2406a:
	rts

; Phase 11. 100 frames in line, then off to the kick-off places
phase_line_up:
	subi.w	#$1,phase_timer
	bgt.w	loc_240d4
	move.w	#$2,d0
	move.w	#$3,d1
	tst.w	kick_off_team
	beq.w	loc_24092
	move.w	#$3,d0
	move.w	#$2,d1

loc_24092:
	jsr	teams_set_states(pc)
	move.w	#$1,match_phase
	movea.l	team_a,a2
	tst.w	kick_off_team
	beq.w	loc_240b4
	movea.l	team_b,a2

loc_240b4:
	adda.l	#9*pl_sizeof,a2

loc_240ba:
	tst.w	pl_state(a2)
	bne.w	loc_240ca
	suba.l	#pl_sizeof,a2
	bra.s	loc_240ba

loc_240ca:
	lea.l	pl_x(a2),a2
	move.l	a2,camera_target

loc_240d4:
	rts

; Phase 12. Moves the camera to the tunnel
phase_final_whistle:
	subi.w	#$1,phase_timer
	bgt.w	loc_24112
	move.l	#$700000,camera_point
	move.l	#$2b80000,camera_point_y
	lea.l	camera_point,a2
	move.l	a2,camera_target
	move.w	#$d,match_phase
	move.w	#$64,phase_timer

loc_24112:
	rts

; Phase 13. Everybody walks off
phase_walk_off:
	subi.w	#$1,phase_timer
	bgt.w	loc_2413c
	move.w	#$4,d0
	move.w	#$4,d1
	jsr	teams_set_states(pc)
	move.w	#$e,match_phase
	move.w	#$64,phase_timer

loc_2413c:
	rts

; Phase 14. 100 frames later: leaves the match loop
phase_end:
	subi.w	#$1,phase_timer
	bgt.w	loc_24152
	move.w	#$1,match_over

loc_24152:
	rts

; Phase 15. Shows the card, puts the ball down, and sends him off
phase_red_card:
	subi.w	#$1,phase_timer
	bgt.w	loc_24252
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	pl_state(a2),d2
	move.w	#$1a,d0
	move.w	#$1b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,pl_state(a2)
	move.w	foul_x,ball_x
	move.w	foul_y,ball_y
	clr.w	ball_z
	tst.w	ball_visible
	bne.w	loc_241b0
	jsr	ball_draw

loc_241b0:
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	ball_out_state
	move.l	fouling_player,camera_target
	move.w	#$400,print_style
	lea.l	message_buffer,a3
	movea.w	#$1d,a4
	jsr	get_text
	jsr	print_string
	movea.l	fouling_player,a4
	move.w	#$22,pl_state(a4)
	adda.l	#pl_name,a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$7530,message_timer
	move.w	#$13,match_phase
	move.w	#$96,phase_timer
	lea.l	script_red_card,a2
	jsr	sound_whistle_a2
	tst.w	crowd_off
	bne.w	loc_24252
	lea.l	script_red_card_crowd,a2
	jsr	sound_crowd_a2

loc_24252:
	rts

; Phase 16. Shows the card and puts the ball down
phase_yellow_card:
	subi.w	#$1,phase_timer
	bgt.w	loc_24352
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	pl_state(a2),d2
	move.w	#$1a,d0
	move.w	#$1b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,pl_state(a2)
	move.w	foul_x,ball_x
	move.w	foul_y,ball_y
	clr.w	ball_z
	tst.w	ball_visible
	bne.w	loc_242b0
	jsr	ball_draw

loc_242b0:
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	ball_out_state
	move.l	fouling_player,camera_target
	move.w	#$400,print_style
	lea.l	message_buffer,a3
	movea.w	#$1c,a4
	jsr	get_text
	jsr	print_string
	movea.l	fouling_player,a4
	move.w	#$22,pl_state(a4)
	adda.l	#pl_name,a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$12c,message_timer
	move.w	#$96,phase_timer
	move.w	#$12,match_phase
	lea.l	script_yellow_card,a2
	jsr	sound_whistle_a2
	tst.w	crowd_off
	bne.w	loc_24352
	lea.l	script_yellow_card_crowd,a2
	jsr	sound_crowd_a2

loc_24352:
	rts

; Phase 17. The camera follows him to the side line, where he disappears
phase_sent_off:
	movea.l	fouled_player,a3
	move.w	#$e,pl_state(a3)
	move.w	#$a00,pl_frame(a3)
	movea.l	fouling_player,a4
	cmpi.w	#$8c,pl_x(a4)
	bgt.w	loc_243b6
	lea.l	sent_off_camera,a2
	move.l	a2,camera_target
	cmpi.w	#$ffc4,pl_x(a4)
	bge.w	loc_243b4
	jsr	player_remove
	move.l	fouled_player,camera_target
	move.w	#$32,phase_timer
	move.w	#$7,match_phase
	move.w	#$1,message_timer

loc_243b4:
	rts

loc_243b6:
	move.l	pl_x(a4),sent_off_camera
	move.l	pl_y(a4),sent_off_camera_y
	rts

; Phase 18. 50 frames, then on with the free kick
phase_booked:
	subi.w	#$1,phase_timer
	bgt.w	loc_243ee
	move.l	fouled_player,camera_target
	move.w	#$32,phase_timer
	move.w	#$7,match_phase

loc_243ee:
	rts

; Phase 19. He starts to walk off
phase_sent_off_wait:
	subi.w	#$1,phase_timer
	bgt.w	loc_24410
	move.w	#$11,match_phase
	movea.l	fouling_player,a4
	move.w	#$4,pl_state(a4)

loc_24410:
	rts

; Phase 30. SCORER and the name, 150 frames after the goal
phase_show_scorer:
	subi.w	#$1,phase_timer
	bgt.w	loc_2447a
	lea.l	message_buffer,a3
	move.w	#$400,print_style
	movea.w	#$38,a4
	jsr	get_text
	jsr	print_string
	movea.l	last_kicker,a2
	move.l	a2,camera_target
	lea.l	pl_name(a2),a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$96,message_timer
	move.w	#$9,match_phase
	move.w	#$96,phase_timer

loc_2447a:
	rts

; Phase 31. PENALTY! Until the player is behind the ball
phase_penalty_wait:
	movea.l	fouled_player,a4
	cmpi.w	#$1,pl_state(a4)
	bne.w	loc_24530
	move.w	#$29,pl_state(a4)
	move.w	#$20,match_phase
	move.l	#$1c80000,camera_point
	move.l	#$500000,camera_point_y
	cmpi.w	#$2b8,ball_y
	blt.w	loc_244c4
	move.l	#$5200000,camera_point_y

loc_244c4:
	lea.l	camera_point,a2
	move.l	a2,camera_target
	lea.l	message_buffer,a3
	move.w	#$400,print_style
	movea.w	#$1f,a4
	jsr	get_text
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$1388,message_timer
	move.w	#$64,phase_timer
	lea.l	script_penalty,a2
	jsr	sound_whistle_a2
	tst.w	crowd_off
	bne.w	loc_24530
	lea.l	script_penalty_crowd,a2
	jsr	sound_crowd_a2

loc_24530:
	rts

; Phase 32. Until everybody stands still, then he may shoot
phase_penalty_ready:
	jsr	anyone_moving(pc)
	bne.w	loc_24560
	subi.w	#$1,phase_timer
	bge.w	loc_24560
	movea.l	fouled_player,a2
	move.w	#$2a,pl_state(a2)
	clr.w	foul_flag
	move.w	#$22,match_phase

loc_24560:
	rts

; Phase 33. Stops the clock, puts the ball on the spot and sends everybody but two out of the area
phase_give_penalty:
	clr.w	clock_running
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	pl_state(a2),d2
	move.w	#$2b,d0
	move.w	#$2b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,pl_state(a2)
	move.w	#$1c8,ball_x
	move.w	#$8c,ball_y
	clr.l	ball_z
	tst.w	tm_end(a0)
	bne.w	loc_245b4
	move.w	#$4e4,ball_y

loc_245b4:
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	ball_out_state
	move.w	#$1f,match_phase
	tst.w	ball_visible
	bne.w	loc_245e4
	jsr	ball_draw

loc_245e4:
	rts

; Phase 34. Until the ball has left the spot
phase_penalty_kick:
	move.w	camera_point_y,d0
	cmpi.w	#$2b8,d0
	blt.w	loc_245fc
	move.w	#$570,d1
	sub.w	d0,d1
	move.w	d1,d0

loc_245fc:
	move.w	ball_y,d1
	cmpi.w	#$2b8,d1
	blt.w	loc_24612
	move.w	#$570,d2
	sub.w	d1,d2
	move.w	d2,d1

loc_24612:
	sub.w	d0,d1
	bpl.w	loc_2464c
	clr.w	match_phase
	move.w	#$1,clock_running
	lea.l	ball_x,a2
	move.l	a2,camera_target
	tst.w	practice_penalties
	beq.w	loc_2464c
	move.w	#$23,match_phase
	move.w	#$c8,phase_timer

loc_2464c:
	rts

; Phase 35. Practice only: 4 seconds to see if it goes in, then the next one, five in all
phase_penalty_result:
	subi.w	#$1,phase_timer
	ble.w	loc_24672
	cmpi.w	#$3,ball_out_state
	blt.w	loc_246ae
	move.w	#$1,practice_scored
	bra.w	loc_246ae

loc_24672:
	tst.w	practice_scored
	beq.w	loc_2468a
	addi.w	#$1,score_b
	jsr	panel_update

loc_2468a:
	jsr	practice_round_draw(pc)
	cmpi.w	#$5,practice_round
	beq.w	loc_2469e
	jmp	practice_penalty_next(pc)

loc_2469e:
	move.w	#$e,match_phase
	move.w	#$64,phase_timer

loc_246ae:
	rts

; Takes player A4 off the pitch: far away and state 0
player_remove:
	lea.l	pl_blit(a4),a3
	jsr	xor_erase
	move.w	#$ec78,pl_x(a4)
	move.w	#$ec78,pl_y(a4)
	move.w	#$0,pl_state(a4)
	move.w	#$0,pl_speed(a4)
	rts

; D0 = -1 (NZ) if the foul was in the offender's own penalty area, else 0
foul_in_area:
	cmpi.w	#$d8,foul_y
	blt.w	loc_246ec
	cmpi.w	#$498,foul_y
	blt.w	loc_24734

loc_246ec:
	cmpi.w	#$c0,foul_x
	blt.w	loc_24734
	cmpi.w	#$2d0,foul_x
	bgt.w	loc_24734
	movea.l	fouled_team,a2
	tst.w	tm_end(a2)
	bne.w	loc_24722
	cmpi.w	#$2b8,foul_y
	bgt.w	loc_2472e
	bra.w	loc_24734

loc_24722:
	cmpi.w	#$2b8,foul_y
	bgt.w	loc_24734

loc_2472e:
	move.w	#$ffff,d0
	rts

loc_24734:
	move.w	#$0,d0
	rts

; Crowd at the kick-off. None of these play in practice mode
sound_kick_off:
	tst.w	practice_mode
	bne.w	loc_2475a
	tst.w	crowd_off
	bne.w	loc_2475a
	lea.l	script_kick_off,a2
	jsr	sfx_ch2

loc_2475a:
	rts

; One blow
sound_whistle:
	tst.w	practice_mode
	bne.w	loc_24772
	lea.l	script_whistle,a2
	jsr	sfx_ch1

loc_24772:
	rts

; Two blows
sound_final_whistle:
	tst.w	practice_mode
	bne.w	loc_2478a
	lea.l	script_final_whistle,a2
	jsr	sfx_ch1

loc_2478a:
	rts

; Not used. Plays script_penalty
sound_penalty:
	lea.l	script_penalty,a2
	jsr	sfx_ch1
	rts

; Not used. Plays script_foul
sound_foul:
	lea.l	script_foul,a2
	jsr	sfx_ch1
	rts

; Script A2 on the whistle's channel
sound_whistle_a2:
	tst.w	practice_mode
	bne.w	loc_247b8
	jsr	sfx_ch1

loc_247b8:
	rts

; Script A2 on the crowd's channel
sound_crowd_a2:
	tst.w	practice_mode
	bne.w	loc_247ca
	jsr	sfx_ch2

loc_247ca:
	rts

; Start of a half: nothing shown yet. PRACTICE SKILLS as standing message when practising
panel_init:
	clr.l	panel_player
	clr.l	new_message
	clr.b	shown_message
	clr.w	message_timer
	clr.l	standing_message
	tst.w	practice_mode
	beq.w	loc_24806
	movea.w	#$1,a4
	jsr	get_text
	movea.l	a4,a2
	move.l	a2,standing_message

loc_24806:
	rts
