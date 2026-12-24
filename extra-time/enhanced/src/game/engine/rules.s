; rules.s - match phases: kick-off, goals, fouls, cards, throw-ins, corners, half time

	move.w	corner_picture_y,d1
	jsr	corner_selector_draw(pc)
	jsr	ball_hide
	clr.l	corner_cursor_blit
	move.w	#$ffff,d4

corner_selector_loop:
	jsr	joystick_read(pc)
	move.w	corner_picture_x,d0
	move.w	corner_picture_y,d1
	movea.l	$12(a0),a2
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

corner_chosen:
	tst.w	$2(a2)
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

teams_set_states:
	lea.l	team_a,a0
	lea.l	team_b,a1

; D0 = state for team A0, D1 = state for team A1
teams_set_states_2:
	movea.l	0(a0),a5
	move.w	#$a,d6

loc_2336e:
	tst.w	$c(a5)
	beq.w	loc_23380
	move.w	d0,$c(a5)
	move.w	#$ffff,$12(a5)

loc_23380:
	adda.l	#$172,a5
	dbra	d6,loc_2336e
	movea.l	0(a1),a5
	move.w	#$a,d6

loc_23392:
	tst.w	$c(a5)
	beq.w	loc_233a4
	move.w	d1,$c(a5)
	move.w	#$ffff,$12(a5)

loc_233a4:
	adda.l	#$172,a5
	dbra	d6,loc_23392
	rts

anyone_moving:
	movea.l	team_a,a2
	move.w	#$15,d6

loc_233ba:
	tst.w	$c(a2)
	beq.w	loc_233c6
	tst.w	$a(a2)

loc_233c6:
	adda.l	#$172,a2
	dbne	d6,loc_233ba
	rts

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
	adda.l	#$172,a5

loc_23432:
	clr.w	$c(a5)
	adda.l	#$172,a5
	dbra	d0,loc_23432
	movea.l	team_b,a5
	clr.w	$c(a5)
	adda.l	#$172,a5
	adda.l	#$172,a5
	move.w	#$8,d0

loc_2345a:
	clr.w	$c(a5)
	adda.l	#$172,a5
	dbra	d0,loc_2345a

loc_23468:
	rts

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
	cmpi.w	#$2,$9e(a4)
	blt.w	loc_234e8
	jsr	player_remove

loc_234e8:
	adda.l	#$172,a4
	dbra	d7,loc_234d8
	rts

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

practice_penalty_next:
	addi.w	#$1,practice_round
	jsr	practice_round_draw(pc)
	clr.w	match_over
	clr.w	second_half
	clr.w	practice_scored
	movea.l	team_b,a5
	adda.l	#$172,a5
	move.w	#$1c8,0(a5)
	move.w	#$f0,$4(a5)
	clr.w	$10(a5)
	clr.w	$a(a5)
	movea.l	team_a,a4
	move.w	#$1c8,0(a4)
	move.w	#$20,$4(a4)
	move.w	#$2b,$c(a4)
	clr.w	$a4(a4)
	clr.w	$10(a4)
	clr.w	$a(a4)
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
	tst.l	$12(a0)
	beq.w	loc_235de
	move.l	team_a,$16(a0)

loc_235de:
	tst.w	$8(a0)
	beq.w	loc_235fa
	move.w	#$480,$4(a5)
	move.w	#$550,$4(a4)
	move.w	#$4e4,ball_y

loc_235fa:
	move.w	#$29,$c(a5)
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

goal_kick_or_corner:
	movea.l	last_team,a0
	movea.l	other_team,a1
	tst.l	other_team
	beq.w	loc_237b2
	tst.w	practice_mode
	bne.w	loc_237c2
	tst.l	last_team
	beq.w	loc_237b2
	tst.w	$8(a0)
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

; the offender's running total goes up; if a random number below the referee's limit is less, it is a card, the second one red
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
	addi.w	#$1,$9c(a4)
	cmp.w	$9c(a4),d0
	bge.w	loc_238c2
	addi.w	#$1,$9e(a4)
	cmpi.w	#$c8,referee_after_card
	bge.w	loc_2384c
	cmpi.w	#$1,$9e(a4)
	beq.w	loc_238ac
	cmpi.w	#$2,$9e(a4)
	bne.w	loc_238c2

loc_2384c:
	lea.l	team_b,a1
	move.l	0(a1),d0
	cmp.l	a4,d0
	blt.w	loc_23862
	lea.l	team_a,a1

loc_23862:
	movea.l	0(a1),a3
	moveq	#0,d0
	moveq	#10,d1

loc_2386a:
	tst.w	$c(a3)
	bne.w	loc_23874
	addq.w	#$1,d0

loc_23874:
	adda.l	#$172,a3
	dbra	d1,loc_2386a
	cmpi.w	#$5,d0
	blt.w	loc_2389a
	cmpi.w	#$1,$9e(a4)
	bne.w	loc_238cc
	move.w	#$3,$9e(a4)
	bra.w	loc_238ac

loc_2389a:
	move.w	#$2,$9e(a4)
	move.w	#$f,match_phase
	bra.w	loc_238de

loc_238ac:
	move.w	referee_after_card,d0
	add.w	d0,$9c(a4)
	move.w	#$10,match_phase
	bra.w	loc_238de

loc_238c2:
	move.w	referee_after_letoff,d0
	add.w	d0,$9c(a4)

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
	adda.l	#$36,a4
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
	lea.l	$2a(a0),a4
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
	lea.l	$2a(a0),a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$96,message_timer
	movea.l	last_kicker,a2
	cmpa.l	team_b,a2
	bge.w	celebrate_goal
	rts

celebrate_goal:
	move.w	#$23,$c(a2)
	clr.w	$10(a2)
	lea.l	script_final_whistle,a2
	jsr	sound_whistle_a2
	tst.w	crowd_off
	bne.w	loc_23ab8
	lea.l	script_goal_crowd,a2
	jsr	sound_crowd_a2

loc_23ab8:
	rts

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
	movea.l	0(a0),a5
	move.w	#$a,d6

loc_23b1a:
	tst.w	$c(a5)
	beq.w	loc_23b62
	cmpa.l	$a(a0),a5
	bne.w	loc_23b3c
	move.w	#$9,$c(a5)
	move.l	a5,throw_in_player
	jmp	loc_23b62

loc_23b3c:
	cmpi.l	#$1fa40,$16(a5)
	blt.w	loc_23b50
	cmpa.l	$e(a0),a5
	bne.w	loc_23b5c

loc_23b50:
	move.w	#$7,$c(a5)
	jmp	loc_23b62

loc_23b5c:
	move.w	#$5,$c(a5)

loc_23b62:
	adda.l	#$172,a5
	dbra	d6,loc_23b1a
	tst.w	practice_mode
	bne.w	loc_23bce
	movea.l	last_team,a1
	tst.l	last_team
	beq.w	loc_23bce
	movea.l	0(a1),a5
	move.w	#$a,d6

loc_23b8e:
	tst.w	$c(a5)
	beq.w	loc_23bc4
	cmpi.l	#$1fa40,$16(a5)
	blt.w	loc_23bb2
	cmpa.l	$a(a1),a5
	beq.w	loc_23bb2
	cmpa.l	$e(a1),a5
	bne.w	loc_23bbe

loc_23bb2:
	move.w	#$8,$c(a5)
	jmp	loc_23bc4

loc_23bbe:
	move.w	#$6,$c(a5)

loc_23bc4:
	adda.l	#$172,a5
	dbra	d6,loc_23b8e

loc_23bce:
	move.w	#$3,match_phase
	move.w	#$190,phase_timer
	rts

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

phase_give_corner:
	jsr	sound_whistle
	movea.w	#$36,a4
	jsr	get_text
	movea.l	a4,a2
	move.l	a2,new_message
	move.w	#$15e,message_timer
	movea.l	0(a1),a5
	move.w	#$a,d6

loc_23c44:
	tst.w	$c(a5)
	beq.w	loc_23ca6
	cmpa.l	$a(a1),a5
	bne.w	loc_23ca0
	move.w	#$17,$c(a5)
	clr.l	last_player
	move.l	a5,corner_player
	cmpi.w	#$1c8,ball_out_x
	blt.w	loc_23c7c
	move.w	#$3bc,$88(a5)
	bra.w	loc_23c82

loc_23c7c:
	move.w	#$ffd4,$88(a5)

loc_23c82:
	tst.w	ball_out_y
	bgt.w	loc_23c96
	move.w	#$ffd4,$98(a5)
	bra.w	loc_23c9c

loc_23c96:
	move.w	#$59c,$98(a5)

loc_23c9c:
	bra.w	loc_23ca6

loc_23ca0:
	move.w	#$15,$c(a5)

loc_23ca6:
	adda.l	#$172,a5
	dbra	d6,loc_23c44
	tst.w	practice_mode
	bne.w	loc_23cda
	movea.l	0(a0),a5
	move.w	#$a,d6

loc_23cc2:
	tst.w	$c(a5)
	beq.w	loc_23cd0
	move.w	#$16,$c(a5)

loc_23cd0:
	adda.l	#$172,a5
	dbra	d6,loc_23cc2

loc_23cda:
	move.w	#$4,match_phase
	rts

; match clock, then a jump through rule_table on the current phase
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

; 36 phase handlers, indexed by the current match phase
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

phase_unused:
	rts

phase_wait_still:
	jsr	anyone_moving(pc)
	bne.w	loc_23e36
	move.w	#$2,match_phase
	move.w	#$f,phase_timer
	clr.l	last_player

loc_23e36:
	rts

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
	movea.l	$a(a2),a5
	move.w	#$1f,$c(a5)
	move.w	#$1,clock_running
	jsr	sound_whistle

loc_23e92:
	rts

phase_wait_kick_off:
	tst.l	last_player
	beq.w	loc_23eb0
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	clr.w	match_phase

loc_23eb0:
	rts

phase_throw_in:
	subq.w	#$1,phase_timer
	blt.w	loc_23ec6
	tst.w	ball_out_state
	bne.w	loc_23ee8

loc_23ec6:
	movea.l	throw_in_player,a2
	move.w	$c(a2),d2
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	move.w	d2,$c(a2)
	move.w	#$0,match_phase

loc_23ee8:
	rts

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

phase_goal_kick:
	tst.l	last_player
	beq.w	loc_23f2e
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	move.w	#$0,match_phase

loc_23f2e:
	rts

phase_foul:
	subi.w	#$1,phase_timer
	bgt.w	loc_23fac
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	$c(a2),d2
	move.w	#$1a,d0
	move.w	#$1b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,$c(a2)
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

phase_free_kick_ready:
	jsr	foul_in_area
	bne.w	loc_23fd8
	movea.l	fouled_player,a4
	cmpi.w	#$1,$c(a4)
	bne.w	loc_23fd6
	move.w	#$1c,$c(a4)
	move.w	#$8,match_phase

loc_23fd6:
	rts

loc_23fd8:
	move.w	#$21,match_phase
	rts

phase_free_kick:
	movea.l	fouled_player,a2
	cmpa.l	last_player,a2
	bne.w	loc_24036
	move.w	$c(a2),d2
	move.w	#$1,d0
	move.w	#$1,d1
	jsr	teams_set_states(pc)
	move.w	d2,$c(a2)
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

phase_goal_scored:
	subi.w	#$1,phase_timer
	bgt.w	loc_24050
	move.w	#$1,match_phase
	jsr	ball_to_centre(pc)

loc_24050:
	rts

phase_walk_on:
	jsr	anyone_moving(pc)
	bne.w	loc_2406a
	move.w	#$b,match_phase
	move.w	#$64,phase_timer

loc_2406a:
	rts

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
	adda.l	#$d02,a2

loc_240ba:
	tst.w	$c(a2)
	bne.w	loc_240ca
	suba.l	#$172,a2
	bra.s	loc_240ba

loc_240ca:
	lea.l	0(a2),a2
	move.l	a2,camera_target

loc_240d4:
	rts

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

phase_end:
	subi.w	#$1,phase_timer
	bgt.w	loc_24152
	move.w	#$1,match_over

loc_24152:
	rts

phase_red_card:
	subi.w	#$1,phase_timer
	bgt.w	loc_24252
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	$c(a2),d2
	move.w	#$1a,d0
	move.w	#$1b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,$c(a2)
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
	move.w	#$22,$c(a4)
	adda.l	#$36,a4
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

phase_yellow_card:
	subi.w	#$1,phase_timer
	bgt.w	loc_24352
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	$c(a2),d2
	move.w	#$1a,d0
	move.w	#$1b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,$c(a2)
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
	move.w	#$22,$c(a4)
	adda.l	#$36,a4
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

phase_sent_off:
	movea.l	fouled_player,a3
	move.w	#$e,$c(a3)
	move.w	#$a00,$10(a3)
	movea.l	fouling_player,a4
	cmpi.w	#$8c,0(a4)
	bgt.w	loc_243b6
	lea.l	sent_off_camera,a2
	move.l	a2,camera_target
	cmpi.w	#$ffc4,0(a4)
	bge.w	loc_243b4
	jsr	player_remove
	move.l	fouled_player,camera_target
	move.w	#$32,phase_timer
	move.w	#$7,match_phase
	move.w	#$1,message_timer

loc_243b4:
	rts

loc_243b6:
	move.l	0(a4),sent_off_camera
	move.l	$4(a4),sent_off_camera_y
	rts

phase_booked:
	subi.w	#$1,phase_timer
	bgt.w	loc_243ee
	move.l	fouled_player,camera_target
	move.w	#$32,phase_timer
	move.w	#$7,match_phase

loc_243ee:
	rts

phase_sent_off_wait:
	subi.w	#$1,phase_timer
	bgt.w	loc_24410
	move.w	#$11,match_phase
	movea.l	fouling_player,a4
	move.w	#$4,$c(a4)

loc_24410:
	rts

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
	lea.l	$36(a2),a4
	jsr	print_string
	move.b	#$0,(a3)
	lea.l	message_buffer,a3
	move.l	a3,new_message
	move.w	#$96,message_timer
	move.w	#$9,match_phase
	move.w	#$96,phase_timer

loc_2447a:
	rts

phase_penalty_wait:
	movea.l	fouled_player,a4
	cmpi.w	#$1,$c(a4)
	bne.w	loc_24530
	move.w	#$29,$c(a4)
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

phase_penalty_ready:
	jsr	anyone_moving(pc)
	bne.w	loc_24560
	subi.w	#$1,phase_timer
	bge.w	loc_24560
	movea.l	fouled_player,a2
	move.w	#$2a,$c(a2)
	clr.w	foul_flag
	move.w	#$22,match_phase

loc_24560:
	rts

phase_give_penalty:
	clr.w	clock_running
	movea.l	fouled_team,a0
	movea.l	fouling_team,a1
	movea.l	fouled_player,a2
	move.w	$c(a2),d2
	move.w	#$2b,d0
	move.w	#$2b,d1
	jsr	teams_set_states_2(pc)
	move.w	d2,$c(a2)
	move.w	#$1c8,ball_x
	move.w	#$8c,ball_y
	clr.l	ball_z
	tst.w	$8(a0)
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

player_remove:
	lea.l	$a6(a4),a3
	jsr	xor_erase
	move.w	#$ec78,0(a4)
	move.w	#$ec78,$4(a4)
	move.w	#$0,$c(a4)
	move.w	#$0,$a(a4)
	rts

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
	tst.w	$8(a2)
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

sound_kick_off:
	tst.w	practice_mode
	bne.w	loc_2475a
	tst.w	crowd_off
	bne.w	loc_2475a
	lea.l	script_kick_off,a2
	jsr	sfx_ch2

loc_2475a:
	rts

sound_whistle:
	tst.w	practice_mode
	bne.w	loc_24772
	lea.l	script_whistle,a2
	jsr	sfx_ch1

loc_24772:
	rts

sound_final_whistle:
	tst.w	practice_mode
	bne.w	loc_2478a
	lea.l	script_final_whistle,a2
	jsr	sfx_ch1

loc_2478a:
	rts
	lea.l	script_penalty,a2
	jsr	sfx_ch1
	rts
	lea.l	script_foul,a2
	jsr	sfx_ch1
	rts

sound_whistle_a2:
	tst.w	practice_mode
	bne.w	loc_247b8
	jsr	sfx_ch1

loc_247b8:
	rts

sound_crowd_a2:
	tst.w	practice_mode
	bne.w	loc_247ca
	jsr	sfx_ch2

loc_247ca:
	rts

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
