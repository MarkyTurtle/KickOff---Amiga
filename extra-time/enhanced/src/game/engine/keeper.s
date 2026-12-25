; keeper.s - goalkeeper states

keeper_update:
	move.w	pl_action(a5),d0
	bne.w	loc_26a08
	move.w	pl_state(a5),d0

loc_26a08:
	lea.l	keeper_state_table,a2
	lsl.w	#$2,d0
	movea.l	(a2,d0.w),a2
	jsr	(a2)
	jsr	ball_distance_sq
	move.l	d0,pl_ball_distance(a5)
	tst.w	pl_no_touch(a5)
	ble.w	loc_26a2e
	subi.w	#$1,pl_no_touch(a5)

loc_26a2e:
	rts

; 54 goalkeeper states
keeper_state_table:
	dc.l	keeper_absent
	dc.l	keeper_guard
	dc.l	keeper_our_kick_off
	dc.l	keeper_their_kick_off
	dc.l	keeper_walk_off
	dc.l	keeper_our_throw
	dc.l	keeper_their_throw
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_goal_kick
	dc.l	keeper_stand
	dc.l	keeper_goal_kick_run
	dc.l	keeper_thrown
	dc.l	keeper_carry_ball
	dc.l	keeper_our_corner
	dc.l	keeper_their_corner
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_our_free_kick
	dc.l	keeper_their_free_kick
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_line_up
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_jump
	dc.l	keeper_land
	dc.l	keeper_land_ball
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_bad_state
	dc.l	keeper_penalty_line
	dc.l	keeper_hold_ball
	dc.l	keeper_dive_low
	dc.l	keeper_lie
	dc.l	keeper_dive_low_ball
	dc.l	keeper_dive_high
	dc.l	keeper_dive_high_ball
	dc.l	keeper_lie_ball
	dc.l	keeper_crouch
	dc.l	keeper_penalty_guess
	dc.l	keeper_place_ball

; Not a state for the keeper: stops the program
keeper_bad_state:
	move.w	#$1,pl_state(a5)
	clr.w	pl_action(a5)
	rts

; State 0. Not on the pitch
keeper_absent:
	rts

; Returns 0 if he holds the ball. Two rolls: against his accuracy to reach it, then against his ball control: if that is higher he parries it, else it goes past or loops off him
keeper_save_roll:
	jsr	note_ball_owner
	tst.w	pl_no_touch(a5)
	bgt.w	loc_26c08
	tst.w	foul_flag
	bne.w	loc_26c08
	tst.w	ball_out_state
	bne.w	loc_26c08
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$82,d0
	swap	d0
	cmp.w	pl_skill_accuracy(a5),d0
	blt.w	loc_26c0c
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmp.w	pl_skill_control(a5),d0
	bgt.w	loc_26b94
	lea.l	sound_parry,a2
	jsr	sfx_ch0_if_free
	neg.l	ball_vy
	asr.w	ball_vy
	bra.w	loc_26ba0

loc_26b94:
	lea.l	sound_beaten,a2
	jsr	sfx_ch0_if_free

loc_26ba0:
	move.l	ball_vy,d0
	bpl.w	loc_26bac
	neg.l	d0

loc_26bac:
	asl.l	#$8,d0
	swap	d0
	tst.w	d0
	beq.w	loc_26c08
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d0,d1
	swap	d1
	asr.w	#$1,d0
	sub.w	d0,d1
	muls.w	#$100,d1
	add.l	d1,ball_vx
	asr.w	ball_vy
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$3e8,d0
	swap	d0
	muls.w	#$64,d0
	add.l	d0,ball_vz
	move.w	#$f,pl_no_touch(a5)

loc_26c08:
	moveq	#1,d0
	rts

loc_26c0c:
	moveq	#0,d0
	rts

; He has it: everybody else goes to states 16 and 17, and he picks a place to carry it to
keeper_has_ball:
	move.l	a5,tm_owner(a0)
	clr.l	tm_owner(a1)
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	ball_z
	move.w	pl_x(a5),ball_x
	move.w	pl_y(a5),ball_y
	move.w	#$10,d0
	movea.l	a0,a2
	jsr	team_set_state
	move.w	#$11,d0
	movea.l	a1,a2
	jsr	team_set_state
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$3,d0
	swap	d0
	muls.w	#$b4,d0
	addi.w	#$114,d0
	move.w	d0,pl_target_x(a5)
	move.w	#$be,pl_target_y(a5)
	tst.w	tm_end(a0)
	beq.w	loc_26c90
	move.w	#$4b2,pl_target_y(a5)

loc_26c90:
	jsr	ball_hide
	move.w	#$ffff,pl_half_heading(a5)
	move.w	#$32,keeper_timer
	move.w	#$0,keeper_steps
	rts

; State 1. If the ball is within 120 and coming, works out where it will cross and dives, jumps or crouches; otherwise stands on the line between ball and goal, or comes out for a ball within 160 in his area
keeper_guard:
	cmpi.l	#$3840,pl_ball_distance(a5)
	bgt.w	loc_26eee
	move.w	ball_direction,d2
	eori.w	#$4,d2
	jsr	direction_to_ball
	cmp.w	d4,d2
	bne.w	loc_26eee
	cmpi.w	#$8,ball_z
	ble.w	loc_26cf8
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	distance_sq
	cmpi.l	#$384,d0
	blt.w	loc_26d12

loc_26cf8:
	move.w	ball_vx,d0
	muls.w	d0,d0
	move.w	ball_vy,d1
	muls.w	d1,d1
	add.w	d1,d0
	cmpi.w	#$19,d0
	blt.w	loc_26eee

loc_26d12:
	cmpi.w	#$38,ball_z
	bgt.w	loc_26eee
	moveq	#0,d0
	tst.w	tm_end(a0)
	beq.w	loc_26d2c
	move.w	#$570,d0

loc_26d2c:
	sub.w	ball_y,d0
	move.l	ball_vx,d1
	asl.l	#$8,d1
	swap	d1
	muls.w	d1,d0
	move.l	ball_vy,d1
	asl.l	#$8,d1
	swap	d1
	tst.w	d1
	beq.w	loc_26eee
	divs.w	d1,d0
	bvs.w	loc_26eee
	add.w	ball_x,d0
	move.w	d0,d1
	sub.w	pl_x(a5),d1
	move.w	d1,keeper_slide_speed
	cmpi.w	#$18c,d0
	blt.w	loc_26eee
	cmpi.w	#$204,d0
	bgt.w	loc_26eee
	move.w	pl_y(a5),d0
	sub.w	ball_y,d0
	move.l	ball_vx,d1
	asl.l	#$8,d1
	swap	d1
	muls.w	d1,d0
	move.l	ball_vy,d1
	asl.l	#$8,d1
	swap	d1
	tst.w	d1
	beq.w	loc_26eee
	divs.w	d1,d0
	bvs.w	loc_26eee
	add.w	ball_x,d0
	sub.w	pl_x(a5),d0
	cmpi.w	#$30,d0
	ble.w	loc_26db8
	move.w	#$30,d0

loc_26db8:
	cmpi.w	#$ffd0,d0
	bge.w	loc_26dc4
	move.w	#$ffd0,d0

loc_26dc4:
	muls.w	#$1388,d0
	move.l	d0,keeper_slide_speed
	move.l	ball_vz,d0
	asl.l	#$4,d0
	add.l	ball_z,d0
	swap	d0
	cmpi.w	#$12,d0
	bgt.w	loc_26e6e
	move.w	keeper_slide_speed,d0
	beq.w	loc_26e40
	bmi.w	loc_26e0c
	move.w	#$1,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_26e20
	move.w	#$3,pl_heading(a5)
	bra.w	loc_26e20

loc_26e0c:
	move.w	#$7,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_26e20
	move.w	#$5,pl_heading(a5)

loc_26e20:
	move.w	#$2d,pl_action(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jmp	keeper_dive_low_draw

loc_26e40:
	move.w	#$33,pl_state(a5)
	move.w	#$0,pl_action(a5)
	move.w	#$32,keeper_timer
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jsr	face_ball
	jmp	keeper_run_draw

loc_26e6e:
	move.w	keeper_slide_speed,d0
	beq.w	loc_26ec8
	bmi.w	loc_26e94
	move.w	#$1,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_26ea8
	move.w	#$3,pl_heading(a5)
	bra.w	loc_26ea8

loc_26e94:
	move.w	#$7,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_26ea8
	move.w	#$5,pl_heading(a5)

loc_26ea8:
	move.w	#$30,pl_action(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jmp	keeper_dive_high_draw

loc_26ec8:
	move.w	#$25,pl_action(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jsr	face_ball
	jmp	keeper_jump_draw

loc_26eee:
	cmpi.l	#$6400,pl_ball_distance(a5)
	blt.w	loc_26f98

loc_26efa:
	move.w	ball_line_x1,d0
	subi.w	#$1c8,d0
	bpl.w	loc_26f0a
	neg.w	d0

loc_26f0a:
	move.w	ball_line_x2,d1
	subi.w	#$1c8,d1
	bpl.w	loc_26f1a
	neg.w	d1

loc_26f1a:
	move.w	ball_line_x3,d2
	subi.w	#$1c8,d2
	bpl.w	loc_26f2a
	neg.w	d2

loc_26f2a:
	cmp.w	d1,d0
	blt.w	loc_26f3a
	cmp.w	d2,d1
	blt.w	loc_26f4a
	bra.w	loc_26f54

loc_26f3a:
	cmp.w	d0,d2
	blt.w	loc_26f54
	move.w	ball_line_x1,d0
	bra.w	loc_26f5a

loc_26f4a:
	move.w	ball_line_x2,d0
	bra.w	loc_26f5a

loc_26f54:
	move.w	ball_line_x3,d0

loc_26f5a:
	move.w	#$56a,d1
	tst.w	tm_end(a0)
	bne.w	loc_26f6a
	move.w	#$6,d1

loc_26f6a:
	cmpi.w	#$198,d0
	bgt.w	loc_26f76
	move.w	#$198,d0

loc_26f76:
	cmpi.w	#$1f8,d0
	blt.w	loc_26f82
	move.w	#$1f8,d0

loc_26f82:
	jsr	run_to
	jmp	keeper_run_draw
	dc.w	$426d,$000a
	jmp	keeper_run_draw

loc_26f98:
	tst.w	tm_end(a0)
	beq.w	loc_26fc0
	move.w	#$564,d1
	cmpi.w	#$498,ball_y
	blt.w	loc_26efa
	cmpi.w	#$570,ball_y
	bgt.w	loc_26efa
	bra.w	loc_26fda

loc_26fc0:
	move.w	#$c,d1
	cmpi.w	#$d8,ball_y
	bgt.w	loc_26efa
	tst.w	ball_y
	blt.w	loc_26efa

loc_26fda:
	cmpi.w	#$c0,ball_x
	blt.w	loc_26efa
	cmpi.w	#$2d0,ball_x
	bgt.w	loc_26efa
	clr.w	pl_speed(a5)
	cmpi.l	#$90,pl_ball_distance(a5)
	bgt.w	loc_27070
	cmpi.w	#$8,ball_z
	bgt.w	loc_27058
	tst.w	pl_no_touch(a5)
	bgt.w	loc_27058
	cmpa.l	last_player,a5
	bne.w	loc_2702a
	addq.w	#$1,keeper_collects
	bra.w	loc_27030

loc_2702a:
	clr.w	keeper_collects

loc_27030:
	jsr	note_ball_owner
	tst.w	ball_out_state
	bne.w	loc_27058
	tst.w	foul_flag
	bne.w	loc_27058
	jsr	keeper_has_ball(pc)
	move.w	#$2c,pl_state(a5)
	clr.w	pl_action(a5)

loc_27058:
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	goal_direction_zone
	jmp	keeper_run_draw

loc_27070:
	move.w	pl_skill_speed(a5),pl_speed(a5)
	jsr	run_at_ball
	jmp	keeper_run_draw

; State 2. To his kick-off place
keeper_our_kick_off:
	move.w	pl_our_kick_off_x(a5),d0
	move.w	pl_our_kick_off_y(a5),d1
	jsr	run_to
	jmp	keeper_run_draw

; State 3. The same
keeper_their_kick_off:
	move.w	pl_their_kick_off_x(a5),d0
	move.w	pl_their_kick_off_y(a5),d1
	jsr	run_to
	jmp	keeper_run_draw

; State 4. Walks to the tunnel
keeper_walk_off:
	move.w	#$fe70,d0
	move.w	#$2a8,d1
	tst.w	tm_end(a0)
	bne.w	loc_270be
	move.w	#$2c8,d1

loc_270be:
	move.w	#$64,pl_speed(a5)
	jsr	run_to
	jmp	keeper_run_draw

; State 5. Formation place during a throw-in
keeper_our_throw:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

; State 6. The same
keeper_their_throw:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

; State 16. Our goal kick: waits first
keeper_goal_kick:
	move.w	#$64,keeper_timer
	move.w	#$35,pl_state(a5)
	move.w	#$0,pl_action(a5)

; State 53. Walks to the ball and puts it on the corner of the goal area
keeper_place_ball:
	move.w	#$15c,d0
	cmpi.w	#$1c8,ball_out_x
	blt.w	loc_27110
	move.w	#$234,d0

loc_27110:
	move.w	#$c,d1
	tst.w	tm_end(a0)
	beq.w	loc_27120
	move.w	#$564,d1

loc_27120:
	jsr	run_to
	bne.w	loc_271e0
	subi.w	#$1,keeper_timer
	bgt.w	loc_271e0
	move.w	#$15c,d0
	cmpi.w	#$1c8,ball_out_x
	blt.w	loc_2714a
	move.w	#$234,d0

loc_2714a:
	move.w	#$42,d1
	tst.w	tm_end(a0)
	beq.w	loc_2715a
	move.w	#$52e,d1

loc_2715a:
	move.w	d0,ball_x
	move.w	d1,ball_y
	clr.l	ball_z
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	jsr	ball_draw
	move.w	#$12,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jsr	keeper_time_wasting
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$96,d0
	swap	d0
	addi.w	#$64,d0
	sub.w	pl_speed(a5),d0
	cmpi.w	#$19,d0
	bgt.w	loc_271c6
	move.w	#$19,d0

loc_271c6:
	move.w	d0,keeper_timer
	clr.w	pl_frame(a5)
	jsr	face_ball
	clr.w	pl_speed(a5)
	jmp	keeper_run_draw

loc_271e0:
	jsr	keeper_time_wasting
	jmp	keeper_run_draw

; State 17. Stands
keeper_stand:
	clr.w	pl_speed(a5)
	jmp	keeper_run_draw

; State 18. Runs up and kicks it far. With a joystick: FIRE kicks at once, the stick steers it a little
keeper_goal_kick_run:
	move.l	tm_joystick(a0),d0
	beq.w	loc_27208
	movea.l	d0,a2
	tst.w	js_fire(a2)
	bmi.w	loc_27214

loc_27208:
	subi.w	#$1,keeper_timer
	bpl.w	loc_272ae

loc_27214:
	move.w	#$ffff,keeper_timer
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	run_to
	bne.w	loc_272ae
	clr.l	tm_owner(a1)
	clr.l	tm_owner(a0)
	jsr	note_ball_owner
	move.l	a5,last_kicker
	jsr	face_goal
	move.b	(a6),d0
	ext.w	d0
	move.w	d0,pl_heading(a5)
	jsr	keeper_kick
	move.l	tm_joystick(a0),d0
	beq.w	loc_27298
	movea.l	d0,a2
	move.w	(a2),d0
	addq.w	#$1,d0
	tst.l	ball_vy
	blt.w	loc_2727c
	lea.l	keeper_kick_steer_down,a2
	bra.w	loc_27282

loc_2727c:
	lea.l	keeper_kick_steer_up,a2

loc_27282:
	lsl.w	#$2,d0
	move.w	$2(a2,d0.w),d1
	move.w	(a2,d0.w),d0
	add.w	d0,ball_vx
	add.w	d1,ball_vy

loc_27298:
	move.w	#$d00,pl_frame(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_272ae:
	jmp	keeper_run_draw

; State 19. The throw is over: back to state 1
keeper_thrown:
	tst.w	pl_frame(a5)
	bpl.w	loc_272dc
	move.w	#$1,pl_state(a5)
	clr.w	pl_action(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jsr	ball_draw
	jmp	keeper_run_draw

loc_272dc:
	jmp	keeper_throw_draw

; State 20. Two strides, or as far as his place, then throws to a free man, else kicks. With a joystick: FIRE does it at once, the stick steers the kick a little
keeper_carry_ball:
	cmpi.w	#$2,keeper_steps
	blt.w	loc_272f6
	clr.w	pl_speed(a5)
	bra.w	loc_27322

loc_272f6:
	move.l	tm_joystick(a0),d0
	beq.w	loc_27308
	movea.l	d0,a2
	tst.w	js_fire(a2)
	bmi.w	loc_27344

loc_27308:
	move.l	pl_x(a5),ball_x
	move.l	pl_y(a5),ball_y
	jsr	run_to_own_target
	bne.w	loc_27420

loc_27322:
	jsr	face_goal
	move.b	(a6),d0
	ext.w	d0
	move.w	d0,pl_heading(a5)
	jsr	scan_neighbours
	jsr	keeper_choose_throw
	cmpi.w	#$8,d5
	blt.w	loc_273c8

loc_27344:
	jsr	keeper_kick
	move.l	tm_joystick(a0),d0
	beq.w	loc_27388
	movea.l	d0,a2
	move.w	(a2),d0
	addq.w	#$1,d0
	tst.l	ball_vy
	blt.w	loc_2736c
	lea.l	keeper_kick_steer_down,a2
	bra.w	loc_27372

loc_2736c:
	lea.l	keeper_kick_steer_up,a2

loc_27372:
	lsl.w	#$2,d0
	move.w	$2(a2,d0.w),d1
	move.w	(a2,d0.w),d0
	add.w	d0,ball_vx
	add.w	d1,ball_vy

loc_27388:
	move.w	#$d00,pl_frame(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jsr	ball_draw
	movea.l	a0,a2
	move.w	#$1,d0
	jsr	team_set_state
	movea.l	a1,a2
	move.w	#$1,d0
	jsr	team_set_state
	jsr	note_ball_owner
	jmp	keeper_run_draw

loc_273c8:
	cmpi.w	#$3,keeper_collects
	bge.w	loc_27344
	jsr	keeper_throw
	move.w	#$8,ball_z
	movea.l	a0,a2
	move.w	#$1,d0
	jsr	team_set_state
	movea.l	a1,a2
	move.w	#$1,d0
	jsr	team_set_state
	move.w	#$13,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jsr	note_ball_owner
	move.l	a5,last_kicker
	jmp	keeper_throw_draw

loc_27420:
	jsr	keeper_time_wasting
	jmp	keeper_carry_draw

; State 21. Formation place
keeper_our_corner:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

; State 22. Formation place
keeper_their_corner:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

; State 26. Formation place
keeper_our_free_kick:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

; State 27. Formation place
keeper_their_free_kick:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

; State 33. Walks to his place in the line-up
keeper_line_up:
	move.w	pl_line_up_x(a5),d0
	move.w	pl_line_up_y(a5),d1
	move.w	#$64,pl_speed(a5)
	jsr	run_to
	bne.w	loc_2748c
	clr.w	pl_speed(a5)
	move.w	#$4,pl_heading(a5)
	tst.w	tm_end(a0)
	beq.w	loc_2748c
	move.w	#$0,pl_heading(a5)

loc_2748c:
	jmp	keeper_run_draw

; State 37. Jumping: catches the ball between heights 10 and 32
keeper_jump:
	jsr	keeper_slide
	move.w	pl_frame(a5),d0
	bmi.w	loc_274ea
	cmpi.l	#$90,pl_ball_distance(a5)
	bgt.w	loc_27500
	cmpi.w	#$20,ball_z
	bgt.w	loc_27500
	cmpi.w	#$a,ball_z
	blt.w	loc_27500
	jsr	keeper_save_roll(pc)
	bne.w	loc_27500
	jsr	keeper_has_ball(pc)
	move.w	#$27,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	keeper_land_ball_draw

loc_274ea:
	move.w	#$26,pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	keeper_land_draw

loc_27500:
	jmp	keeper_jump_draw

; State 38. Coming down: may still catch it
keeper_land:
	jsr	keeper_slide
	move.w	pl_frame(a5),d0
	bmi.w	loc_2755a
	cmpi.l	#$90,pl_ball_distance(a5)
	bgt.w	loc_2756e
	cmpi.w	#$20,ball_z
	bgt.w	loc_2756e
	cmpi.w	#$a,ball_z
	blt.w	loc_2756e
	jsr	keeper_save_roll(pc)
	bne.w	loc_2756e
	jsr	keeper_has_ball(pc)
	move.w	#$27,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	keeper_land_ball_draw

loc_2755a:
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	keeper_run_draw

loc_2756e:
	jmp	keeper_land_draw

; State 39. Coming down with the ball
keeper_land_ball:
	jsr	keeper_slide
	move.w	pl_frame(a5),d0
	bmi.w	loc_27598
	move.l	pl_x(a5),ball_x
	move.l	pl_y(a5),ball_y
	jmp	keeper_land_ball_draw

loc_27598:
	clr.w	pl_action(a5)
	move.w	#$2c,pl_state(a5)
	move.w	#$32,keeper_timer
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	keeper_carry_draw

; State 43. To the middle of his line
keeper_penalty_line:
	tst.w	tm_end(a0)
	bne.w	loc_275ce
	move.w	#$1c8,d0
	move.w	#$2,d1
	bra.w	loc_275d6

loc_275ce:
	move.w	#$1c8,d0
	move.w	#$56e,d1

loc_275d6:
	jsr	run_to
	bne.w	loc_275f0
	clr.w	pl_frame(a5)
	tst.l	tm_joystick(a0)
	beq.w	loc_275f0
	move.l	a5,tm_controlled(a0)

loc_275f0:
	jmp	keeper_run_draw

; State 44. Holds it a moment, then state 20 to get rid of it
keeper_hold_ball:
	subi.w	#$1,keeper_timer
	bgt.w	loc_27616
	tst.w	practice_penalties
	bne.w	loc_27616
	move.w	#$14,pl_state(a5)
	clr.w	pl_action(a5)

loc_27616:
	move.w	#$0,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_2762a
	move.w	#$4,pl_heading(a5)

loc_2762a:
	clr.w	pl_speed(a5)
	move.l	pl_x(a5),ball_x
	move.l	pl_y(a5),ball_y
	jmp	keeper_carry_draw

; State 45. Diving low: catches the ball below height 18
keeper_dive_low:
	move.w	pl_frame(a5),d0
	bmi.w	loc_2768c
	jsr	keeper_slide
	cmpi.l	#$90,pl_ball_distance(a5)
	bgt.w	loc_27686
	cmpi.w	#$12,ball_z
	bgt.w	loc_27686
	jsr	keeper_save_roll(pc)
	bne.w	loc_27686
	jsr	keeper_has_ball(pc)
	move.w	#$2f,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_27686:
	jmp	keeper_dive_low_draw

loc_2768c:
	move.w	#$2e,pl_action(a5)
	move.w	#$19,keeper_timer
	jmp	keeper_dive_low_draw

; State 46. On the ground after a dive
keeper_lie:
	jsr	keeper_slide
	cmpi.l	#$90,pl_ball_distance(a5)
	bgt.w	loc_276da
	cmpi.w	#$8,ball_z
	bgt.w	loc_276da
	jsr	keeper_save_roll(pc)
	bne.w	loc_276da
	jsr	keeper_has_ball(pc)
	move.w	#$32,pl_state(a5)
	clr.w	pl_action(a5)
	jmp	keeper_dive_low_ball_draw

loc_276da:
	subi.w	#$1,keeper_timer
	bgt.w	loc_27704
	tst.w	practice_penalties
	bne.w	loc_27704
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	keeper_run_draw

loc_27704:
	jmp	keeper_dive_low_draw

; State 47. Diving low with the ball
keeper_dive_low_ball:
	jsr	keeper_slide
	move.w	pl_frame(a5),d0
	bmi.w	loc_2772e
	move.l	pl_x(a5),ball_x
	move.l	pl_y(a5),ball_y
	jmp	keeper_dive_low_ball_draw

loc_2772e:
	move.w	#$32,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$64,keeper_timer
	jmp	keeper_dive_low_ball_draw

; State 48. Diving high: catches it between heights 10 and 32
keeper_dive_high:
	move.w	pl_frame(a5),d0
	bmi.w	loc_2779e
	move.l	keeper_slide_speed,d0
	add.l	d0,pl_x(a5)
	cmpi.l	#$90,pl_ball_distance(a5)
	bgt.w	loc_27798
	cmpi.w	#$20,ball_z
	bgt.w	loc_27798
	cmpi.w	#$a,ball_z
	blt.w	loc_27798
	jsr	keeper_save_roll(pc)
	bne.w	loc_27798
	jsr	keeper_has_ball(pc)
	move.w	#$31,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_27798:
	jmp	keeper_dive_high_draw

loc_2779e:
	move.w	#$2e,pl_action(a5)
	move.w	#$19,keeper_timer
	jmp	keeper_dive_high_draw

; State 49. Diving high with the ball
keeper_dive_high_ball:
	move.w	pl_frame(a5),d0
	bmi.w	loc_277da
	move.l	keeper_slide_speed,d0
	add.l	d0,pl_x(a5)
	move.l	pl_x(a5),ball_x
	move.l	pl_y(a5),ball_y
	jmp	keeper_dive_high_ball_draw

loc_277da:
	move.w	#$32,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$64,keeper_timer
	jmp	keeper_dive_high_ball_draw

; State 50. On the ground with the ball, then gets up
keeper_lie_ball:
	jsr	keeper_slide
	subi.w	#$1,keeper_timer
	bgt.w	loc_27826
	move.w	#$2c,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$32,keeper_timer
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	keeper_carry_draw

loc_27826:
	jmp	keeper_dive_low_ball_draw

; State 51. Crouches for a ball straight at him, at most a second
keeper_crouch:
	jsr	keeper_slide
	cmpi.l	#$90,pl_ball_distance(a5)
	bgt.w	loc_2786e
	cmpi.w	#$12,ball_z
	bgt.w	loc_2786e
	jsr	keeper_save_roll(pc)
	bne.w	loc_2786e
	jsr	keeper_has_ball(pc)
	move.w	#$2c,pl_state(a5)
	clr.w	pl_action(a5)
	move.w	#$64,keeper_timer
	jmp	keeper_carry_draw

loc_2786e:
	subq.w	#$1,keeper_timer
	bgt.w	loc_27882
	clr.w	pl_action(a5)
	move.w	#$1,pl_state(a5)

loc_27882:
	jmp	keeper_run_draw

; Moves sideways by keeper_slide_speed, which loses 1/16 a frame
keeper_slide:
	move.l	keeper_slide_speed,d0
	add.l	d0,pl_x(a5)
	asr.l	#$4,d0
	sub.l	d0,keeper_slide_speed
	rts

; State 52. The computer picks one of six at random; a joystick keeper picks with stick and fire
keeper_penalty_guess:
	move.l	tm_joystick(a0),d2
	beq.w	keeper_guess_random
	movea.l	d2,a2
	tst.w	js_fire(a2)
	bpl.w	loc_278b4
	move.w	(a2),d0
	bra.w	loc_278e4

loc_278b4:
	clr.w	pl_speed(a5)
	jmp	keeper_run_draw

; The computer: one of six, all equally likely
keeper_guess_random:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$6,d0
	swap	d0
	subq.w	#$1,d0
	cmpi.w	#$3,d0
	blt.w	loc_278e4
	addi.w	#$3,d0

loc_278e4:
	jmp	keeper_guess_dive

; D0 = direction 0-7 or -1: starts the dive, jump or crouch for it
keeper_guess_dive:
	moveq	#0,d2
	move.w	d0,d1
	bmi.w	loc_2790e
	addq.w	#$1,d1
	andi.w	#$7,d1
	cmpi.w	#$3,d1
	blt.w	keeper_guess_high
	move.w	#$20,d2
	btst	#$2,d0
	beq.w	loc_2790e
	neg.w	d2

loc_2790e:
	muls.w	#$1388,d2
	move.l	d2,keeper_slide_speed
	move.w	keeper_slide_speed,d0
	beq.w	keeper_guess_crouch
	bmi.w	loc_2793e
	move.w	#$1,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_27952
	move.w	#$3,pl_heading(a5)
	bra.w	loc_27952

loc_2793e:
	move.w	#$7,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_27952
	move.w	#$5,pl_heading(a5)

loc_27952:
	move.w	#$2d,pl_action(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jmp	keeper_dive_low_draw

; Stays in the middle, low
keeper_guess_crouch:
	move.w	#$33,pl_state(a5)
	move.w	#$0,pl_action(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jsr	face_ball
	jmp	keeper_run_draw

; Dives high
keeper_guess_high:
	moveq	#0,d2
	tst.w	d0
	beq.w	loc_279ae
	move.w	#$20,d2
	btst	#$2,d0
	beq.w	loc_279ae
	neg.w	d2

loc_279ae:
	muls.w	#$1388,d2
	move.l	d2,keeper_slide_speed
	move.w	keeper_slide_speed,d0
	beq.w	keeper_guess_jump
	bmi.w	loc_279de
	move.w	#$1,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_279f2
	move.w	#$3,pl_heading(a5)
	bra.w	loc_279f2

loc_279de:
	move.w	#$7,pl_heading(a5)
	tst.w	tm_end(a0)
	bne.w	loc_279f2
	move.w	#$5,pl_heading(a5)

loc_279f2:
	move.w	#$30,pl_action(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jmp	keeper_dive_high_draw

; Stays in the middle, high
keeper_guess_jump:
	move.w	#$25,pl_action(a5)
	move.w	#$1,pl_state(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jsr	face_ball
	jmp	keeper_jump_draw
