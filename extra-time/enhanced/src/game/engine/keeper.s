; keeper.s - goalkeeper states

keeper_update:
	move.w	$a4(a5),d0
	bne.w	loc_26a08
	move.w	$c(a5),d0

loc_26a08:
	lea.l	keeper_state_table,a2
	lsl.w	#$2,d0
	movea.l	(a2,d0.w),a2
	jsr	(a2)
	jsr	ball_distance_sq
	move.l	d0,$16(a5)
	tst.w	$1c(a5)
	ble.w	loc_26a2e
	subi.w	#$1,$1c(a5)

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

keeper_bad_state:
	move.w	#$1,$c(a5)
	clr.w	$a4(a5)
	rts

keeper_absent:
	rts

; returns 0 if he holds the ball. Two rolls against his accuracy: miss the first and it goes past or loops off him, miss the second and he parries it
keeper_save_roll:
	jsr	note_ball_owner
	tst.w	$1c(a5)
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
	cmp.w	$28(a5),d0
	blt.w	loc_26c0c
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmp.w	$2e(a5),d0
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
	move.w	#$f,$1c(a5)

loc_26c08:
	moveq	#1,d0
	rts

loc_26c0c:
	moveq	#0,d0
	rts

keeper_has_ball:
	move.l	a5,$4(a0)
	clr.l	$4(a1)
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	ball_z
	move.w	0(a5),ball_x
	move.w	$4(a5),ball_y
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
	move.w	d0,$88(a5)
	move.w	#$be,$98(a5)
	tst.w	$8(a0)
	beq.w	loc_26c90
	move.w	#$4b2,$98(a5)

loc_26c90:
	jsr	ball_hide
	move.w	#$ffff,$12(a5)
	move.w	#$32,keeper_timer
	move.w	#$0,keeper_steps
	rts

; if the ball is within 120 and coming, works out where it will cross and dives, jumps or crouches; otherwise stands on the line between ball and goal, or comes out for a ball within 80 in his area
keeper_guard:
	cmpi.l	#$3840,$16(a5)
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
	tst.w	$8(a0)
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
	sub.w	0(a5),d1
	move.w	d1,keeper_slide_speed
	cmpi.w	#$18c,d0
	blt.w	loc_26eee
	cmpi.w	#$204,d0
	bgt.w	loc_26eee
	move.w	$4(a5),d0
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
	sub.w	0(a5),d0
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
	move.w	#$1,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_26e20
	move.w	#$3,$8(a5)
	bra.w	loc_26e20

loc_26e0c:
	move.w	#$7,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_26e20
	move.w	#$5,$8(a5)

loc_26e20:
	move.w	#$2d,$a4(a5)
	move.w	#$1,$c(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jmp	keeper_dive_low_draw

loc_26e40:
	move.w	#$33,$c(a5)
	move.w	#$0,$a4(a5)
	move.w	#$32,keeper_timer
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jsr	face_ball
	jmp	keeper_run_draw

loc_26e6e:
	move.w	keeper_slide_speed,d0
	beq.w	loc_26ec8
	bmi.w	loc_26e94
	move.w	#$1,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_26ea8
	move.w	#$3,$8(a5)
	bra.w	loc_26ea8

loc_26e94:
	move.w	#$7,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_26ea8
	move.w	#$5,$8(a5)

loc_26ea8:
	move.w	#$30,$a4(a5)
	move.w	#$1,$c(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jmp	keeper_dive_high_draw

loc_26ec8:
	move.w	#$25,$a4(a5)
	move.w	#$1,$c(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jsr	face_ball
	jmp	keeper_jump_draw

loc_26eee:
	cmpi.l	#$6400,$16(a5)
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
	tst.w	$8(a0)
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
	tst.w	$8(a0)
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
	clr.w	$a(a5)
	cmpi.l	#$90,$16(a5)
	bgt.w	loc_27070
	cmpi.w	#$8,ball_z
	bgt.w	loc_27058
	tst.w	$1c(a5)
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
	move.w	#$2c,$c(a5)
	clr.w	$a4(a5)

loc_27058:
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	goal_direction_zone
	jmp	keeper_run_draw

loc_27070:
	move.w	$24(a5),$a(a5)
	jsr	run_at_ball
	jmp	keeper_run_draw

keeper_our_kick_off:
	move.w	$76(a5),d0
	move.w	$78(a5),d1
	jsr	run_to
	jmp	keeper_run_draw

keeper_their_kick_off:
	move.w	$7a(a5),d0
	move.w	$7c(a5),d1
	jsr	run_to
	jmp	keeper_run_draw

keeper_walk_off:
	move.w	#$fe70,d0
	move.w	#$2a8,d1
	tst.w	$8(a0)
	bne.w	loc_270be
	move.w	#$2c8,d1

loc_270be:
	move.w	#$64,$a(a5)
	jsr	run_to
	jmp	keeper_run_draw

keeper_our_throw:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

keeper_their_throw:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

keeper_goal_kick:
	move.w	#$64,keeper_timer
	move.w	#$35,$c(a5)
	move.w	#$0,$a4(a5)

keeper_place_ball:
	move.w	#$15c,d0
	cmpi.w	#$1c8,ball_out_x
	blt.w	loc_27110
	move.w	#$234,d0

loc_27110:
	move.w	#$c,d1
	tst.w	$8(a0)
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
	tst.w	$8(a0)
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
	move.w	#$12,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)
	jsr	keeper_time_wasting
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$96,d0
	swap	d0
	addi.w	#$64,d0
	sub.w	$a(a5),d0
	cmpi.w	#$19,d0
	bgt.w	loc_271c6
	move.w	#$19,d0

loc_271c6:
	move.w	d0,keeper_timer
	clr.w	$10(a5)
	jsr	face_ball
	clr.w	$a(a5)
	jmp	keeper_run_draw

loc_271e0:
	jsr	keeper_time_wasting
	jmp	keeper_run_draw

keeper_stand:
	clr.w	$a(a5)
	jmp	keeper_run_draw

keeper_goal_kick_run:
	move.l	$12(a0),d0
	beq.w	loc_27208
	movea.l	d0,a2
	tst.w	$2(a2)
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
	clr.l	$4(a1)
	clr.l	$4(a0)
	jsr	note_ball_owner
	move.l	a5,last_kicker
	jsr	face_goal
	move.b	(a6),d0
	ext.w	d0
	move.w	d0,$8(a5)
	jsr	keeper_kick
	move.l	$12(a0),d0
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
	move.w	#$d00,$10(a5)
	move.w	#$1,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)

loc_272ae:
	jmp	keeper_run_draw

keeper_thrown:
	tst.w	$10(a5)
	bpl.w	loc_272dc
	move.w	#$1,$c(a5)
	clr.w	$a4(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	jsr	ball_draw
	jmp	keeper_run_draw

loc_272dc:
	jmp	keeper_throw_draw

keeper_carry_ball:
	cmpi.w	#$2,keeper_steps
	blt.w	loc_272f6
	clr.w	$a(a5)
	bra.w	loc_27322

loc_272f6:
	move.l	$12(a0),d0
	beq.w	loc_27308
	movea.l	d0,a2
	tst.w	$2(a2)
	bmi.w	loc_27344

loc_27308:
	move.l	0(a5),ball_x
	move.l	$4(a5),ball_y
	jsr	run_to_own_target
	bne.w	loc_27420

loc_27322:
	jsr	face_goal
	move.b	(a6),d0
	ext.w	d0
	move.w	d0,$8(a5)
	jsr	scan_neighbours
	jsr	keeper_choose_throw
	cmpi.w	#$8,d5
	blt.w	loc_273c8

loc_27344:
	jsr	keeper_kick
	move.l	$12(a0),d0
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
	move.w	#$d00,$10(a5)
	move.w	#$1,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)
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
	move.w	#$13,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$10(a5)
	jsr	note_ball_owner
	move.l	a5,last_kicker
	jmp	keeper_throw_draw

loc_27420:
	jsr	keeper_time_wasting
	jmp	keeper_carry_draw

keeper_our_corner:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

keeper_their_corner:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

keeper_our_free_kick:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

keeper_their_free_kick:
	jsr	run_to_formation_place
	jmp	keeper_run_draw

keeper_line_up:
	move.w	$8c(a5),d0
	move.w	$8e(a5),d1
	move.w	#$64,$a(a5)
	jsr	run_to
	bne.w	loc_2748c
	clr.w	$a(a5)
	move.w	#$4,$8(a5)
	tst.w	$8(a0)
	beq.w	loc_2748c
	move.w	#$0,$8(a5)

loc_2748c:
	jmp	keeper_run_draw

keeper_jump:
	jsr	keeper_slide
	move.w	$10(a5),d0
	bmi.w	loc_274ea
	cmpi.l	#$90,$16(a5)
	bgt.w	loc_27500
	cmpi.w	#$20,ball_z
	bgt.w	loc_27500
	cmpi.w	#$a,ball_z
	blt.w	loc_27500
	jsr	keeper_save_roll(pc)
	bne.w	loc_27500
	jsr	keeper_has_ball(pc)
	move.w	#$27,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$10(a5)
	jmp	keeper_land_ball_draw

loc_274ea:
	move.w	#$26,$a4(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$10(a5)
	jmp	keeper_land_draw

loc_27500:
	jmp	keeper_jump_draw

keeper_land:
	jsr	keeper_slide
	move.w	$10(a5),d0
	bmi.w	loc_2755a
	cmpi.l	#$90,$16(a5)
	bgt.w	loc_2756e
	cmpi.w	#$20,ball_z
	bgt.w	loc_2756e
	cmpi.w	#$a,ball_z
	blt.w	loc_2756e
	jsr	keeper_save_roll(pc)
	bne.w	loc_2756e
	jsr	keeper_has_ball(pc)
	move.w	#$27,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)
	jmp	keeper_land_ball_draw

loc_2755a:
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$10(a5)
	jmp	keeper_run_draw

loc_2756e:
	jmp	keeper_land_draw

keeper_land_ball:
	jsr	keeper_slide
	move.w	$10(a5),d0
	bmi.w	loc_27598
	move.l	0(a5),ball_x
	move.l	$4(a5),ball_y
	jmp	keeper_land_ball_draw

loc_27598:
	clr.w	$a4(a5)
	move.w	#$2c,$c(a5)
	move.w	#$32,keeper_timer
	move.w	#$ffff,$12(a5)
	clr.w	$10(a5)
	jmp	keeper_carry_draw

keeper_penalty_line:
	tst.w	$8(a0)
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
	clr.w	$10(a5)
	tst.l	$12(a0)
	beq.w	loc_275f0
	move.l	a5,$16(a0)

loc_275f0:
	jmp	keeper_run_draw

keeper_hold_ball:
	subi.w	#$1,keeper_timer
	bgt.w	loc_27616
	tst.w	practice_penalties
	bne.w	loc_27616
	move.w	#$14,$c(a5)
	clr.w	$a4(a5)

loc_27616:
	move.w	#$0,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_2762a
	move.w	#$4,$8(a5)

loc_2762a:
	clr.w	$a(a5)
	move.l	0(a5),ball_x
	move.l	$4(a5),ball_y
	jmp	keeper_carry_draw

keeper_dive_low:
	move.w	$10(a5),d0
	bmi.w	loc_2768c
	jsr	keeper_slide
	cmpi.l	#$90,$16(a5)
	bgt.w	loc_27686
	cmpi.w	#$12,ball_z
	bgt.w	loc_27686
	jsr	keeper_save_roll(pc)
	bne.w	loc_27686
	jsr	keeper_has_ball(pc)
	move.w	#$2f,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)

loc_27686:
	jmp	keeper_dive_low_draw

loc_2768c:
	move.w	#$2e,$a4(a5)
	move.w	#$19,keeper_timer
	jmp	keeper_dive_low_draw

keeper_lie:
	jsr	keeper_slide
	cmpi.l	#$90,$16(a5)
	bgt.w	loc_276da
	cmpi.w	#$8,ball_z
	bgt.w	loc_276da
	jsr	keeper_save_roll(pc)
	bne.w	loc_276da
	jsr	keeper_has_ball(pc)
	move.w	#$32,$c(a5)
	clr.w	$a4(a5)
	jmp	keeper_dive_low_ball_draw

loc_276da:
	subi.w	#$1,keeper_timer
	bgt.w	loc_27704
	tst.w	practice_penalties
	bne.w	loc_27704
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$10(a5)
	jmp	keeper_run_draw

loc_27704:
	jmp	keeper_dive_low_draw

keeper_dive_low_ball:
	jsr	keeper_slide
	move.w	$10(a5),d0
	bmi.w	loc_2772e
	move.l	0(a5),ball_x
	move.l	$4(a5),ball_y
	jmp	keeper_dive_low_ball_draw

loc_2772e:
	move.w	#$32,$c(a5)
	clr.w	$a4(a5)
	move.w	#$64,keeper_timer
	jmp	keeper_dive_low_ball_draw

keeper_dive_high:
	move.w	$10(a5),d0
	bmi.w	loc_2779e
	move.l	keeper_slide_speed,d0
	add.l	d0,0(a5)
	cmpi.l	#$90,$16(a5)
	bgt.w	loc_27798
	cmpi.w	#$20,ball_z
	bgt.w	loc_27798
	cmpi.w	#$a,ball_z
	blt.w	loc_27798
	jsr	keeper_save_roll(pc)
	bne.w	loc_27798
	jsr	keeper_has_ball(pc)
	move.w	#$31,$c(a5)
	clr.w	$a4(a5)
	move.w	#$ffff,$12(a5)

loc_27798:
	jmp	keeper_dive_high_draw

loc_2779e:
	move.w	#$2e,$a4(a5)
	move.w	#$19,keeper_timer
	jmp	keeper_dive_high_draw

keeper_dive_high_ball:
	move.w	$10(a5),d0
	bmi.w	loc_277da
	move.l	keeper_slide_speed,d0
	add.l	d0,0(a5)
	move.l	0(a5),ball_x
	move.l	$4(a5),ball_y
	jmp	keeper_dive_high_ball_draw

loc_277da:
	move.w	#$32,$c(a5)
	clr.w	$a4(a5)
	move.w	#$64,keeper_timer
	jmp	keeper_dive_high_ball_draw

keeper_lie_ball:
	jsr	keeper_slide
	subi.w	#$1,keeper_timer
	bgt.w	loc_27826
	move.w	#$2c,$c(a5)
	clr.w	$a4(a5)
	move.w	#$32,keeper_timer
	move.w	#$ffff,$12(a5)
	clr.w	$10(a5)
	jmp	keeper_carry_draw

loc_27826:
	jmp	keeper_dive_low_ball_draw

keeper_crouch:
	jsr	keeper_slide
	cmpi.l	#$90,$16(a5)
	bgt.w	loc_2786e
	cmpi.w	#$12,ball_z
	bgt.w	loc_2786e
	jsr	keeper_save_roll(pc)
	bne.w	loc_2786e
	jsr	keeper_has_ball(pc)
	move.w	#$2c,$c(a5)
	clr.w	$a4(a5)
	move.w	#$64,keeper_timer
	jmp	keeper_carry_draw

loc_2786e:
	subq.w	#$1,keeper_timer
	bgt.w	loc_27882
	clr.w	$a4(a5)
	move.w	#$1,$c(a5)

loc_27882:
	jmp	keeper_run_draw

keeper_slide:
	move.l	keeper_slide_speed,d0
	add.l	d0,0(a5)
	asr.l	#$4,d0
	sub.l	d0,keeper_slide_speed
	rts

; the computer picks one of six at random; a joystick keeper picks with stick and fire
keeper_penalty_guess:
	move.l	$12(a0),d2
	beq.w	keeper_guess_random
	movea.l	d2,a2
	tst.w	$2(a2)
	bpl.w	loc_278b4
	move.w	(a2),d0
	bra.w	loc_278e4

loc_278b4:
	clr.w	$a(a5)
	jmp	keeper_run_draw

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
	move.w	#$1,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_27952
	move.w	#$3,$8(a5)
	bra.w	loc_27952

loc_2793e:
	move.w	#$7,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_27952
	move.w	#$5,$8(a5)

loc_27952:
	move.w	#$2d,$a4(a5)
	move.w	#$1,$c(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jmp	keeper_dive_low_draw

keeper_guess_crouch:
	move.w	#$33,$c(a5)
	move.w	#$0,$a4(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jsr	face_ball
	jmp	keeper_run_draw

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
	move.w	#$1,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_279f2
	move.w	#$3,$8(a5)
	bra.w	loc_279f2

loc_279de:
	move.w	#$7,$8(a5)
	tst.w	$8(a0)
	bne.w	loc_279f2
	move.w	#$5,$8(a5)

loc_279f2:
	move.w	#$30,$a4(a5)
	move.w	#$1,$c(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jmp	keeper_dive_high_draw

keeper_guess_jump:
	move.w	#$25,$a4(a5)
	move.w	#$1,$c(a5)
	clr.w	$10(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$a(a5)
	jsr	face_ball
	jmp	keeper_jump_draw
