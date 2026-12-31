; kicks.s - directions, choosing and making passes, shots, throws, corners, player selection

team_set_state:
	movea.l	tm_players(a2),a2
	move.w	#$a,d1

loc_21c18:
	tst.w	pl_state(a2)
	beq.w	loc_21c24
	move.w	d0,pl_state(a2)

loc_21c24:
	adda.l	#pl_sizeof,a2
	dbra	d1,loc_21c18
	rts

; Turns A5 towards the ball
face_ball:
	move.w	ball_x,d0
	move.w	ball_y,d1

; like direction_to, and also works out one of 16 half-directions. Keeps the old direction until the new one is 2 half-steps away, so players do not flicker between two
goal_direction_zone:
	moveq	#0,d4
	moveq	#0,d5
	sub.w	pl_x(a5),d0
	sub.w	pl_y(a5),d1
	move.w	d0,d2
	move.w	d1,d3
	tst.w	d2
	bpl.w	loc_21c54
	neg.w	d2

loc_21c54:
	tst.w	d3
	bpl.w	loc_21c5c
	neg.w	d3

loc_21c5c:
	cmp.w	d3,d2
	ble.w	loc_21c64
	moveq	#1,d5

loc_21c64:
	tst.w	d0
	bge.w	loc_21c6e
	eori.w	#$7,d5

loc_21c6e:
	tst.w	d1
	ble.w	loc_21c78
	eori.w	#$3,d5

loc_21c78:
	asl.w	#$1,d2
	cmp.w	d3,d2
	bge.w	loc_21c8e
	tst.w	d1
	ble.w	loc_21cbc
	moveq	#4,d4
	jmp	loc_21cbc

loc_21c8e:
	asr.w	#$1,d2
	asl.w	#$1,d3
	cmp.w	d2,d3
	bge.w	loc_21ca8
	moveq	#2,d4
	tst.w	d0
	bge.w	loc_21cbc
	moveq	#6,d4
	jmp	loc_21cbc

loc_21ca8:
	moveq	#1,d4
	tst.w	d0
	bge.w	loc_21cb2
	moveq	#7,d4

loc_21cb2:
	tst.w	d1
	ble.w	loc_21cbc
	eori.w	#$2,d4

loc_21cbc:
	move.w	d4,d2
	move.w	d5,d3
	sub.w	d3,d2
	andi.w	#$7,d2
	lsl.w	#$1,d3
	add.w	d2,d3
	move.w	d3,d2
	tst.w	pl_half_heading(a5)
	bmi.w	loc_21cee
	sub.w	pl_half_heading(a5),d2
	cmpi.w	#$8,d2
	blt.w	loc_21ce2
	neg.w	d2

loc_21ce2:
	andi.w	#$f,d2
	cmpi.w	#$2,d2
	blt.w	loc_21cf6

loc_21cee:
	move.w	d4,pl_heading(a5)
	move.w	d3,pl_half_heading(a5)

loc_21cf6:
	rts

; D0,D1 = target -> D4 = compass direction 0-7
direction_to:
	movem.w	d2-d3,-(a7)
	moveq	#0,d4
	sub.w	pl_x(a5),d0
	sub.w	pl_y(a5),d1
	move.w	d0,d2
	move.w	d1,d3
	tst.w	d2
	bpl.w	loc_21d12
	neg.w	d2

loc_21d12:
	tst.w	d3
	bpl.w	loc_21d1a
	neg.w	d3

loc_21d1a:
	asl.w	#$1,d2
	cmp.w	d3,d2
	bge.w	loc_21d30
	tst.w	d1
	ble.w	loc_21d5e
	moveq	#4,d4
	jmp	loc_21d5e

loc_21d30:
	asr.w	#$1,d2
	asl.w	#$1,d3
	cmp.w	d2,d3
	bge.w	loc_21d4a
	moveq	#2,d4
	tst.w	d0
	bge.w	loc_21d5e
	moveq	#6,d4
	jmp	loc_21d5e

loc_21d4a:
	moveq	#1,d4
	tst.w	d0
	bge.w	loc_21d54
	moveq	#7,d4

loc_21d54:
	tst.w	d1
	ble.w	loc_21d5e
	eori.w	#$2,d4

loc_21d5e:
	movem.w	(a7)+,d2-d3
	rts

; D4 = direction from A5 to the ball
direction_to_ball:
	movem.w	d2-d3,-(a7)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	moveq	#0,d4
	sub.w	ball_x,d0
	sub.w	ball_y,d1
	move.w	d0,d2
	move.w	d1,d3
	tst.w	d2
	bpl.w	loc_21d8a
	neg.w	d2

loc_21d8a:
	tst.w	d3
	bpl.w	loc_21d92
	neg.w	d3

loc_21d92:
	asl.w	#$1,d2
	cmp.w	d3,d2
	bge.w	loc_21da8
	tst.w	d1
	ble.w	loc_21dd6
	moveq	#4,d4
	jmp	loc_21dd6

loc_21da8:
	asr.w	#$1,d2
	asl.w	#$1,d3
	cmp.w	d2,d3
	bge.w	loc_21dc2
	moveq	#2,d4
	tst.w	d0
	bge.w	loc_21dd6
	moveq	#6,d4
	jmp	loc_21dd6

loc_21dc2:
	moveq	#1,d4
	tst.w	d0
	bge.w	loc_21dcc
	moveq	#7,d4

loc_21dcc:
	tst.w	d1
	ble.w	loc_21dd6
	eori.w	#$2,d4

loc_21dd6:
	addi.w	#$4,d4
	andi.w	#$7,d4
	movem.w	(a7)+,d2-d3
	rts

; steers ahead of a fast ball using intercept_table
run_at_ball:
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	goal_direction_zone(pc)
	cmpi.l	#$7530,ball_speed_sq
	ble.w	loc_21e20
	cmpi.w	#$2,d2
	blt.w	loc_21e20
	lsl.w	#$3,d3
	lea.l	intercept_table(pc,d3.w),a6
	move.w	ball_direction,d0
	move.b	(a6,d0.w),d0
	ext.w	d0
	move.w	d0,pl_heading(a5)

loc_21e20:
	rts

; [half-direction to the ball][direction the ball moves] -> direction to run
intercept_table:
	dc.w	$0000,$0101,$0000,$0700,$0101,$0102,$0101,$0000
	dc.w	$0101,$0102,$0201,$0100,$0102,$0202,$0302,$0201
	dc.w	$0102,$0202,$0303,$0202,$0202,$0303,$0304,$0303
	dc.w	$0302,$0303,$0304,$0403,$0403,$0304,$0404,$0504
	dc.w	$0404,$0304,$0404,$0505,$0505,$0404,$0505,$0506
	dc.w	$0605,$0504,$0505,$0506,$0706,$0605,$0506,$0606
	dc.w	$0707,$0606,$0506,$0606,$0700,$0707,$0606,$0707
	dc.w	$0700,$0007,$0706,$0707,$0000,$0100,$0007,$0700

; rank_directions for the goal he attacks. A6 = directions, best first
face_goal:
	tst.w	tm_end(a0)
	beq.w	loc_21eb6
	move.w	#$1c8,d0
	move.w	#$0,d1
	bra.w	rank_directions

loc_21eb6:
	move.w	#$1c8,d0
	move.w	#$570,d1

; A6 = the eight directions, best first, for the half-direction to the target
rank_directions:
	jsr	goal_direction_zone(pc)
	lsl.w	#$3,d3
	lea.l	direction_ranking(pc,d3.w),a6
	rts

; For each of 16 half-directions to the target, the eight directions from best to worst, 8 bytes
direction_ranking:
	dc.w	$0001,$0702,$0603,$0504,$0100,$0207,$0306,$0405
	dc.w	$0102,$0003,$0704,$0605,$0201,$0300,$0407,$0506
	dc.w	$0203,$0104,$0005,$0706,$0302,$0401,$0500,$0607
	dc.w	$0304,$0205,$0106,$0007,$0403,$0502,$0601,$0700
	dc.w	$0405,$0306,$0207,$0100,$0504,$0603,$0702,$0001
	dc.w	$0506,$0407,$0300,$0201,$0605,$0704,$0003,$0102
	dc.w	$0607,$0500,$0401,$0302,$0706,$0005,$0104,$0203
	dc.w	$0700,$0601,$0502,$0403,$0007,$0106,$0205,$0304

; D6 = directions that would take the ball off the pitch
blocked_directions:
	moveq	#0,d6
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	cmpi.w	#$64,d0
	bgt.w	loc_21f66
	ori.b	#$e0,d6
	jmp	loc_21f72

loc_21f66:
	cmpi.w	#$32c,d0
	blt.w	loc_21f72
	ori.b	#$7,d6

loc_21f72:
	cmpi.w	#$5a,d1
	bgt.w	loc_21f84
	ori.b	#$83,d6
	jmp	loc_21f90

loc_21f84:
	cmpi.w	#$516,d1
	blt.w	loc_21f90
	ori.b	#$38,d6

loc_21f90:
	rts

; nearest player of each team in each of the 8 directions round the ball carrier
scan_neighbours:
	movea.l	tm_players(a0),a4
	lea.l	near_team_distance,a2
	jsr	scan_team
	move.w	d3,d2
	movea.l	tm_players(a1),a4
	lea.l	near_other_distance,a2

; One team for scan_neighbours. A4 = first player, A2 = table. D3 = one bit for each direction that has somebody nearer than 400 pixels
scan_team:
	movea.l	a2,a3
	move.w	#$7,d5

loc_21fb4:
	move.l	#$7fffffff,(a3)+
	dbra	d5,loc_21fb4
	moveq	#0,d3
	move.w	#$a,d5

loc_21fc4:
	tst.w	pl_state(a4)
	beq.w	loc_22002
	cmpi.l	#$27100,pl_ball_distance(a4)
	bgt.w	loc_22002
	cmpa.l	a4,a5
	beq.w	loc_22002
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	direction_to(pc)
	bset	d4,d3
	lsl.w	#$2,d4
	move.l	pl_ball_distance(a4),d0
	cmp.l	(a2,d4.w),d0
	bgt.w	loc_22002
	move.l	d0,(a2,d4.w)
	move.l	a4,$20(a2,d4.w)

loc_22002:
	adda.l	#pl_sizeof,a4
	dbra	d5,loc_21fc4
	rts

; like scan_neighbours, but only players 50 to 900 pixels away
scan_for_pass:
	movea.l	tm_players(a0),a4
	lea.l	near_team_distance,a2
	jsr	scan_team_for_pass
	move.w	d3,d2
	movea.l	tm_players(a1),a4
	lea.l	near_other_distance,a2

; The same for scan_for_pass
scan_team_for_pass:
	movea.l	a2,a3
	move.w	#$7,d5

loc_22030:
	move.l	#$7fffffff,(a3)+
	dbra	d5,loc_22030
	moveq	#0,d3
	move.w	#$a,d5

loc_22040:
	tst.w	pl_state(a4)
	beq.w	loc_2208a
	cmpi.l	#$9c4,pl_ball_distance(a4)
	blt.w	loc_2208a
	cmpi.l	#$c5c10,pl_ball_distance(a4)
	bgt.w	loc_2208a
	cmpa.l	a4,a5
	beq.w	loc_2208a
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	direction_to(pc)
	bset	d4,d3
	lsl.w	#$2,d4
	move.l	pl_ball_distance(a4),d0
	cmp.l	(a2,d4.w),d0
	bgt.w	loc_2208a
	move.l	d0,(a2,d4.w)
	move.l	a4,$20(a2,d4.w)

loc_2208a:
	adda.l	#pl_sizeof,a4
	dbra	d5,loc_22040
	rts

; The same for team A0, but seen from the ball
scan_from_ball:
	movea.l	tm_players(a0),a5
	lea.l	near_team_distance,a2
	movea.l	a2,a3
	move.w	#$7,d5

loc_220a6:
	move.l	#$7fffffff,(a3)+
	dbra	d5,loc_220a6
	moveq	#0,d3
	move.w	#$a,d5

loc_220b6:
	tst.w	pl_state(a5)
	beq.w	loc_220e6
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	direction_to(pc)
	bset	d4,d3
	lsl.w	#$2,d4
	move.l	pl_ball_distance(a5),d0
	cmp.l	(a2,d4.w),d0
	bgt.w	loc_220e6
	move.l	d0,(a2,d4.w)
	move.l	a5,$20(a2,d4.w)

loc_220e6:
	adda.l	#pl_sizeof,a5
	dbra	d5,loc_220b6
	move.w	d3,d2
	rts

; D0 = distance from A5 to the ball, squared
ball_distance_sq:
	move.w	ball_x,d0
	move.w	ball_y,d1

; D0 = distance from A5 to the point D0, D1, squared
distance_sq:
	sub.w	pl_x(a5),d0
	sub.w	pl_y(a5),d1
	muls.w	d0,d0
	muls.w	d1,d1
	add.l	d1,d0
	rts

; Newton square root, about 1 DIVU per step
isqrt:
	movea.l	d2,a3
	move.l	#$ffff,d2

loc_22118:
	move.l	d2,d1
	move.l	d0,d2
	divu.w	d1,d2
	ext.l	d2
	add.l	d1,d2
	lsr.l	#$1,d2
	sub.l	d2,d1
	cmpi.w	#$ffff,d1
	blt.s	loc_22118
	cmpi.w	#$1,d1
	bgt.s	loc_22118
	move.l	d2,d0
	move.l	a3,d2
	rts

; Not used. Z set if A5 is one of his team's two players nearest the ball
is_one_of_nearest:
	cmpa.l	tm_nearest(a0),a5
	beq.w	loc_22144
	cmpa.l	tm_second_nearest(a0),a5

loc_22144:
	rts

; first direction in A6 order with a team mate at least 70 away and nearer than any opponent. D5 = its rank, 8 = none
choose_pass_open_play:
	lea.l	near_team_distance,a2
	moveq	#0,d5

loc_2214e:
	move.b	(a6,d5.w),d0
	ext.w	d0
	btst	d0,d2
	beq.w	loc_22176
	btst	d0,d3
	beq.w	loc_22180
	move.w	d0,d1
	lsl.w	#$2,d1
	lea.l	near_other_distance,a3
	move.l	(a2,d1.w),d4
	cmp.l	(a3,d1.w),d4
	blt.w	loc_22180

loc_22176:
	addq.w	#$1,d5
	cmpi.w	#$8,d5
	bne.s	loc_2214e
	rts

loc_22180:
	move.w	d0,d1
	lsl.w	#$2,d1
	cmpi.l	#$1324,(a2,d1.w)
	blt.s	loc_22176
	movea.l	$20(a2,d1.w),a4
	move.w	d0,pl_heading(a5)
	rts

; the same, 20 to 200 away
choose_pass_kick_off:
	lea.l	near_team_distance,a2
	moveq	#0,d5

loc_221a0:
	move.b	(a6,d5.w),d0
	ext.w	d0
	btst	d0,d2
	beq.w	loc_221c8
	btst	d0,d3
	beq.w	loc_221d2
	move.w	d0,d1
	lsl.w	#$2,d1
	lea.l	near_other_distance,a3
	move.l	(a2,d1.w),d4
	cmp.l	(a3,d1.w),d4
	blt.w	loc_221d2

loc_221c8:
	addq.w	#$1,d5
	cmpi.w	#$8,d5
	bne.s	loc_221a0
	rts

loc_221d2:
	move.w	d0,d1
	lsl.w	#$2,d1
	cmpi.l	#$190,(a2,d1.w)
	blt.s	loc_221c8
	cmpi.l	#$9c40,(a2,d1.w)
	bgt.s	loc_221c8
	movea.l	$20(a2,d1.w),a4
	move.w	d0,pl_heading(a5)
	rts

; The first direction in A6 order with no opponent (D3) and not off the pitch (D6). D5 = its rank, 8 = none
choose_dribble:
	moveq	#0,d5

loc_221f6:
	move.b	(a6,d5.w),d0
	btst	d0,d6
	bne.w	loc_22206
	btst	d0,d3
	beq.w	loc_22210

loc_22206:
	addq.w	#$1,d5
	cmpi.w	#$8,d5
	bne.s	loc_221f6
	rts

loc_22210:
	ext.w	d0
	move.w	d0,pl_heading(a5)
	rts

; new: D0 = component of a pass, D4 = error by ball control skill $2E
pass_error:
	movem.l	d1-d2,-(a7)
	move.w	#$64,d3
	sub.w	pl_skill_control(a5),d3
	lsl.w	#$6,d3
	addq.w	#$1,d3
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d3,d4
	swap	d4
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d3,d1
	swap	d1
	add.w	d1,d4
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d3,d1
	swap	d1
	add.w	d1,d4
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d3,d1
	swap	d1
	add.w	d1,d4
	subq.w	#$1,d3
	lsl.w	#$1,d3
	sub.w	d3,d4
	muls.w	d0,d4
	asl.l	#$2,d4
	movem.l	(a7)+,d1-d2
	rts

; Speed comes from the distance (Newton square root), with an error by ball control skill. The receiver becomes the owner
pass_to_player:
	move.l	pl_ball_distance(a4),d0
	jsr	isqrt(pc)
	move.l	pl_x(a4),d1
	jsr	pass_error(pc)
	add.l	d4,d1
	move.l	pl_y(a4),d2
	jsr	pass_error(pc)
	add.l	d4,d2
	sub.l	pl_x(a5),d1
	sub.l	pl_y(a5),d2
	move.l	d1,d3
	move.l	d2,d4
	asr.l	#$4,d1
	asr.l	#$4,d2
	divs.w	d0,d1
	divs.w	d0,d2
	ext.l	d1
	ext.l	d2
	asl.l	#$6,d1
	asl.l	#$6,d2
	swap	d3
	swap	d4
	muls.w	#$1f4,d3
	muls.w	#$1f4,d4
	add.l	d1,d3
	add.l	d2,d4
	move.l	d3,ball_vx
	move.l	d4,ball_vy
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$c8,d0
	swap	d0
	addi.w	#$c8,d0
	muls.w	#$c8,d0
	move.l	d0,ball_vz
	move.l	a4,tm_owner(a0)
	clr.w	pl_speed(a5)
	move.w	#$f,pl_no_touch(a5)
	move.w	#$1e,pl_state(a5)
	clr.w	pl_no_touch(a4)
	move.w	#$64,pl_hold(a4)
	lea.l	sound_kick_soft,a2
	jsr	sfx_ch0_if_free
	rts

; Passes to the player scan_neighbours found in direction D0
pass_in_direction:
	lea.l	near_team_player,a3
	lsl.w	#$2,d0
	movea.l	(a3,d0.w),a4
	jmp	pass_to_player(pc)

; the same, 40 to 300 away
choose_pass:
	lea.l	near_team_distance,a2
	moveq	#0,d5

loc_22354:
	move.b	(a6,d5.w),d0
	ext.w	d0
	btst	d0,d2
	beq.w	loc_2237c
	btst	d0,d3
	beq.w	loc_22386
	move.w	d0,d1
	lsl.w	#$2,d1
	lea.l	near_other_distance,a3
	move.l	(a2,d1.w),d4
	cmp.l	(a3,d1.w),d4
	blt.w	loc_22386

loc_2237c:
	addq.w	#$1,d5
	cmpi.w	#$8,d5
	bne.s	loc_22354
	rts

loc_22386:
	move.w	d0,d1
	lsl.w	#$2,d1
	cmpi.l	#$640,(a2,d1.w)
	blt.s	loc_2237c
	cmpi.l	#$15f90,(a2,d1.w)
	bgt.s	loc_2237c
	movea.l	$20(a2,d1.w),a4
	move.w	d0,pl_heading(a5)
	rts

; The first direction in A6 order with a team mate 40 to 300 away, nearer than any opponent there, and nobody marking him. D5 = its rank, 8 = none
keeper_choose_throw:
	lea.l	near_team_distance,a2
	moveq	#0,d5

loc_223b0:
	move.b	(a6,d5.w),d0
	ext.w	d0
	btst	d0,d2
	beq.w	loc_223d8
	btst	d0,d3
	beq.w	loc_223e2
	move.w	d0,d1
	lsl.w	#$2,d1
	lea.l	near_other_distance,a3
	move.l	(a2,d1.w),d4
	cmp.l	(a3,d1.w),d4
	blt.w	loc_223e2

loc_223d8:
	addq.w	#$1,d5
	cmpi.w	#$8,d5
	bne.s	loc_223b0
	rts

loc_223e2:
	move.w	d0,d1
	lsl.w	#$2,d1
	cmpi.l	#$640,(a2,d1.w)
	blt.s	loc_223d8
	cmpi.l	#$15f90,(a2,d1.w)
	bgt.s	loc_223d8
	movea.l	$20(a2,d1.w),a4
	jsr	receiver_marked
	bne.s	loc_223d8
	move.w	d0,pl_heading(a5)
	rts

; new: is an opponent within 120 of the receiver A4?
receiver_marked:
	movem.l	d0-d2/a3,-(a7)
	tst.w	practice_mode
	bne.w	loc_2244c
	movea.l	tm_players(a1),a3
	move.w	#$a,d2

loc_22422:
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	sub.w	pl_x(a3),d0
	sub.w	pl_y(a3),d1
	muls.w	d0,d0
	muls.w	d1,d1
	add.l	d1,d0
	cmpi.l	#$3840,d0
	blt.w	loc_22454
	adda.l	#pl_sizeof,a3
	dbra	d2,loc_22422

loc_2244c:
	move.w	#$0,d0
	bra.w	loc_22458

loc_22454:
	move.w	#$ffff,d0

loc_22458:
	movem.l	(a7)+,d0-d2/a3
	rts

; Throws to player A4, harder if he is further away. A4 becomes the owner
throw_in:
	move.l	pl_ball_distance(a4),d0
	jsr	isqrt(pc)
	addi.w	#$3c,d0
	move.w	pl_heading(a5),d1
	lsl.w	#$2,d1
	ext.l	d1
	lea.l	throw_vectors_left,a2
	tst.w	pl_x(a5)
	ble.w	loc_22486
	lea.l	throw_vectors_right,a2

loc_22486:
	adda.l	d1,a2
	move.w	0(a2),d1
	muls.w	d0,d1
	move.l	d1,ball_vx
	move.w	$2(a2),d1
	muls.w	d0,d1
	move.l	d1,ball_vy
	move.l	#$7530,ball_vz
	move.w	#$f,ball_z
	asr.w	#$1,d0
	move.w	d0,pl_speed(a5)
	move.l	a4,tm_owner(a0)
	move.w	#$f,pl_no_touch(a5)
	clr.w	pl_no_touch(a4)
	move.w	#$64,pl_hold(a4)
	lea.l	sound_kick_soft,a2
	jsr	sfx_ch0_if_free
	rts

; The keeper throws to A4, with a little chance in the direction
keeper_throw:
	move.l	pl_ball_distance(a4),d0
	jsr	isqrt(pc)
	move.l	pl_x(a4),d1
	move.l	pl_y(a4),d2
	sub.l	pl_x(a5),d1
	sub.l	pl_y(a5),d2
	move.l	d1,d3
	move.l	d2,d4
	asr.l	#$4,d1
	asr.l	#$4,d2
	divs.w	d0,d1
	divs.w	d0,d2
	ext.l	d1
	ext.l	d2
	asl.l	#$6,d1
	asl.l	#$6,d2
	swap	d3
	swap	d4
	muls.w	#$1f4,d3
	muls.w	#$1f4,d4
	add.l	d1,d3
	add.l	d2,d4
	move.l	d3,ball_vx
	move.l	d4,ball_vy
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$c8,d0
	swap	d0
	addi.w	#$c8,d0
	muls.w	#$64,d0
	move.l	d0,ball_vz
	move.l	a4,tm_owner(a0)
	move.w	#$f,pl_no_touch(a5)
	clr.w	pl_no_touch(a4)
	move.w	#$64,pl_hold(a4)
	rts

; The keeper kicks far up the pitch, with chance in the power and swerve
keeper_kick:
	tst.w	tm_end(a0)
	beq.w	loc_22574
	move.w	#$1c8,d0
	move.w	#$28,d1
	jmp	loc_2257c

loc_22574:
	move.w	#$1c8,d0
	move.w	#$548,d1

loc_2257c:
	movem.w	d0-d1,-(a7)
	jsr	direction_to(pc)
	move.w	d4,pl_heading(a5)
	movem.w	(a7)+,d0-d1
	jsr	distance_sq(pc)
	jsr	isqrt(pc)
	asr.w	#$2,d0
	addi.w	#$3c,d0
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	#$64,d1
	swap	d1
	add.w	d1,d0
	lsl.w	#$2,d4
	ext.l	d4
	lea.l	kick_vectors,a2
	adda.l	d4,a2
	move.w	0(a2),d1
	muls.w	d0,d1
	move.l	d1,ball_vx
	move.w	$2(a2),d1
	muls.w	d0,d1
	move.l	d1,ball_vy
	muls.w	#$2bc,d0
	move.l	d0,ball_vz
	clr.l	tm_owner(a0)
	move.w	#$f,pl_no_touch(a5)
	lea.l	sound_kick_hard,a2
	jsr	sfx_ch0_if_free
	rts

; Kicks it high towards the other goal
clear_ball:
	tst.w	tm_end(a0)
	beq.w	loc_22610
	move.w	#$1c8,d0
	move.w	#$28,d1
	jmp	loc_22618

loc_22610:
	move.w	#$1c8,d0
	move.w	#$548,d1

loc_22618:
	jsr	direction_to(pc)

; The stick pulled right back just after a touch: a lob, with shot power on the harder the sooner
chip:
	btst	#$0,ball_control_bits
	beq.w	loc_22630
	move.w	pl_no_touch(a5),d3
	bgt.w	loc_22638

loc_22630:
	move.w	#$15e,d3
	bra.w	lob

loc_22638:
	mulu.w	#$23,d3

; The high kick itself: D4 = direction, D3 = power. Nobody owns the ball
lob:
	move.w	d4,pl_heading(a5)
	lsl.w	#$2,d4
	ext.l	d4
	lea.l	kick_vectors,a2
	adda.l	d4,a2
	move.w	0(a2),d1
	muls.w	d3,d1
	move.l	d1,ball_vx
	move.w	$2(a2),d1
	muls.w	d3,d1
	move.l	d1,ball_vy
	move.l	#$2bf20,ball_vz
	clr.l	tm_owner(a0)
	move.w	#$f,pl_no_touch(a5)
	lea.l	sound_kick_soft,a2
	jsr	sfx_ch0_if_free
	rts

; Pushes the ball ahead, a little faster than he runs
dribble:
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	lea.l	kick_vectors,a2
	move.w	pl_speed(a5),d3
	asr.w	#$3,d3
	add.w	pl_speed(a5),d3
	addi.w	#$1e,d3
	move.w	(a2,d0.w),d1
	muls.w	d3,d1
	move.w	$2(a2,d0.w),d2
	muls.w	d3,d2
	move.l	d1,ball_vx
	move.l	d2,ball_vy
	move.l	#$9c40,ball_vz
	move.w	#$f,pl_no_touch(a5)
	lea.l	sound_kick_soft,a2
	jsr	sfx_ch0_if_free
	rts

; A sliding tackle has reached the ball: knocks it on with his own speed. Nobody owns it
tackle_kick:
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	lea.l	kick_vectors,a2
	move.w	pl_speed(a5),d3
	move.w	(a2,d0.w),d1
	muls.w	d3,d1
	move.w	$2(a2,d0.w),d2
	muls.w	d3,d2
	move.l	d1,ball_vx
	move.l	d2,ball_vy
	move.l	#$13880,ball_vz
	move.w	#$f,pl_no_touch(a5)
	clr.l	tm_owner(a1)
	clr.l	tm_owner(a0)
	lea.l	sound_kick_hard,a2
	jsr	sfx_ch0_if_free
	rts

; Heads towards the other goal
head_at_goal:
	tst.w	tm_end(a0)
	beq.w	loc_2273a
	move.w	#$1c8,d0
	move.w	#$28,d1
	jmp	loc_22742

loc_2273a:
	move.w	#$1c8,d0
	move.w	#$548,d1

loc_22742:
	jsr	direction_to(pc)
	move.w	d4,d0
	bra.w	loc_22750

; Heads the way he faces
head_ball:
	move.w	pl_heading(a5),d0

loc_22750:
	lsl.w	#$2,d0
	lea.l	kick_vectors,a2
	move.w	pl_speed(a5),d3
	move.w	(a2,d0.w),d1
	muls.w	d3,d1
	move.w	$2(a2,d0.w),d2
	muls.w	d3,d2
	move.l	d1,ball_vx
	move.l	d2,ball_vy
	move.w	#$64,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	(a2,d0.w),d1
	muls.w	d3,d1
	move.w	$2(a2,d0.w),d2
	muls.w	d3,d2
	add.l	d1,ball_vx
	add.l	d2,ball_vy
	move.l	#$ea60,ball_vz
	move.w	#$f,pl_no_touch(a5)
	clr.l	tm_owner(a1)
	clr.l	tm_owner(a0)
	lea.l	sound_kick_soft,a2
	jsr	sfx_ch0_if_free
	rts

; Shoots in the best of the eight directions for the target D0, D1
shoot_at_goal:
	jsr	rank_directions(pc)
	move.b	(a6),d0
	ext.w	d0

; Sideways error = 4 random terms, range (110 - accuracy). With shot power on, the strength comes from shot_power_table
shoot:
	btst	#$0,ball_control_bits
	beq.w	loc_227d8
	move.w	pl_no_touch(a5),d3
	bgt.w	loc_227e0

loc_227d8:
	move.w	#$1f4,d3
	bra.w	loc_227ec

loc_227e0:
	lea.l	shot_power_table,a2
	lsl.w	#$1,d3
	move.w	(a2,d3.w),d3

loc_227ec:
	lsl.w	#$2,d0
	lea.l	kick_vectors,a2
	move.w	(a2,d0.w),d1
	move.w	$2(a2,d0.w),d2
	muls.w	d3,d1
	muls.w	d3,d2
	addi.w	#$8,d0
	andi.w	#$1c,d0
	move.w	#$6e,d5
	sub.w	pl_skill_accuracy(a5),d5
	move.w	#$0,d4
	jsr	random
	move.w	rnd_seed,d3
	andi.l	#$ffff,d3
	divu.w	d5,d3
	swap	d3
	add.w	d3,d4
	jsr	random
	move.w	rnd_seed,d3
	andi.l	#$ffff,d3
	divu.w	d5,d3
	swap	d3
	sub.w	d3,d4
	jsr	random
	move.w	rnd_seed,d3
	andi.l	#$ffff,d3
	divu.w	d5,d3
	swap	d3
	add.w	d3,d4
	jsr	random
	move.w	rnd_seed,d3
	andi.l	#$ffff,d3
	divu.w	d5,d3
	swap	d3
	sub.w	d3,d4
	asl.w	#$2,d4
	move.w	d4,d5
	muls.w	(a2,d0.w),d5
	add.l	d5,d1
	muls.w	$2(a2,d0.w),d4
	add.l	d4,d2
	move.l	d1,ball_vx
	move.l	d2,ball_vy
	move.w	#$65,d1
	sub.w	pl_skill_accuracy(a5),d1
	move.w	#$6c,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	add.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	sub.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	add.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	sub.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	add.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	sub.w	d4,d0
	muls.w	#$3e8,d0
	move.l	d0,ball_vz
	clr.l	tm_owner(a0)
	move.w	#$f,pl_no_touch(a5)
	move.w	#$1e,pl_state(a5)
	lea.l	sound_kick_hard,a2
	jsr	sfx_ch0_if_free
	rts

; sideways error: one random number, range 400 - accuracy
shoot_penalty:
	move.l	#$7a120,ball_vy
	tst.w	tm_end(a0)
	beq.w	loc_2296c
	neg.l	ball_vy

loc_2296c:
	move.w	#$190,d0
	sub.w	pl_skill_accuracy(a5),d0
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d0,d1
	swap	d1
	asr.w	#$1,d0
	sub.w	d0,d1
	muls.w	#$578,d1
	move.l	d1,ball_vx
	move.w	#$65,d1
	sub.w	pl_skill_accuracy(a5),d1
	move.w	#$6c,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	add.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	sub.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	add.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	sub.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	add.w	d4,d0
	jsr	random
	move.w	rnd_seed,d4
	andi.l	#$ffff,d4
	divu.w	d1,d4
	swap	d4
	sub.w	d4,d0
	muls.w	#$3e8,d0
	move.l	d0,ball_vz
	clr.l	tm_owner(a0)
	move.w	#$f,pl_no_touch(a5)
	move.w	#$1e,pl_state(a5)
	lea.l	sound_kick_hard,a2
	jsr	sfx_ch0_if_free
	rts

; five corner types from the table at $2226E: lift (vz) and swerve
corner_kick:
	cmpi.w	#$1c8,ball_x
	blt.w	loc_22a86
	tst.w	d0
	beq.w	loc_22a86
	cmpi.w	#$1,d0
	beq.w	loc_22a86
	cmpi.w	#$5,d0
	beq.w	loc_22a86
	move.w	#$a,d1
	sub.w	d0,d1
	move.w	d1,d0

loc_22a86:
	lsl.w	#$3,d0
	lea.l	corner_table,a2
	move.l	(a2,d0.w),ball_vz
	move.l	$4(a2,d0.w),ball_swerve
	move.l	#$7a120,ball_vx
	move.l	#$10000,ball_vy
	cmpi.w	#$1c8,ball_x
	blt.w	loc_22ac4
	neg.l	ball_vx

loc_22ac4:
	cmpi.w	#$2b8,ball_y
	blt.w	loc_22ad6
	neg.l	ball_vy

loc_22ad6:
	clr.l	tm_owner(a0)
	clr.l	tm_owner(a1)
	move.w	#$f,pl_no_touch(a5)
	lea.l	sound_kick_hard,a2
	jsr	sfx_ch0_if_free
	rts

; target number = ball zone, or 11 - zone when the team plays the other way
run_to_formation_place:
	move.w	ball_zone,d2
	tst.w	tm_end(a0)
	beq.w	loc_22b0a
	move.w	#$b,d2
	sub.w	ball_zone,d2

loc_22b0a:
	lsl.w	#$2,d2
	move.w	pl_place_x(a5,d2.w),d0
	move.w	pl_place_y(a5,d2.w),d1
	jmp	run_to

; run_to pl_target_x, pl_target_y
run_to_own_target:
	move.w	pl_target_x(a5),d0
	move.w	pl_target_y(a5),d1

; Runs A5 towards D0, D1. When there (4 pixels) he stops and faces the ball. Z set = there
run_to:
	move.w	d0,d2
	move.w	d1,d3
	jsr	distance_sq(pc)
	cmpi.l	#$10,d0
	ble.w	loc_22b46
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d2,d0
	move.w	d3,d1
	jsr	goal_direction_zone(pc)
	moveq	#-1,d0
	rts

loc_22b46:
	clr.w	pl_speed(a5)
	jsr	direction_to_ball(pc)
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	moveq	#0,d0
	rts

; To the routine in animate.s
chase_ball_jump:
	jmp	chase_ball

; Which player the joystick controls: decides each frame whether to change
choose_controlled_player:
	tst.l	tm_joystick(a0)
	beq.w	control_done
	movea.l	tm_controlled(a0),a5
	tst.l	pl_blit(a5)
	bne.w	control_shown
	movea.l	tm_nearest(a0),a4
	tst.l	pl_blit(a4)
	bne.w	control_nearest
	bra.w	control_by_stick

; The present player is on the screen. Changes to the one nearest the ball if FIRE is down or the present one is within 24 pixels of the ball; by the stick if he faces away
control_shown:
	cmpa.l	tm_nearest(a0),a5
	beq.w	control_done
	movea.l	tm_nearest(a0),a4
	cmpi.l	#$240,pl_ball_distance(a5)
	blt.w	control_nearest
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bmi.w	control_nearest
		; the original loads nothing: D0,D1 still hold the pattern of the bar under the player
	tst.w	feature_player_change
	beq.s	.as_1989
	move.w	ball_x,d0			; new: the ball, which was surely meant
	move.w	ball_y,d1
.as_1989:
	jsr	direction_to(pc)
	sub.w	pl_heading(a5),d4
	bpl.w	loc_22bba
	addi.w	#$8,d4

loc_22bba:
	subi.w	#$3,d4
	cmpi.w	#$3,d4
	bcc.w	control_done

; The player nearest the ball in the direction of the stick, or one step to the side
control_by_stick:
	jsr	scan_from_ball(pc)
	movea.l	tm_joystick(a0),a2
	move.w	(a2),d6
	bmi.w	control_nearest
	btst	d6,d2
	bne.w	loc_22bf6
	addi.w	#$1,d6
	andi.w	#$7,d6
	btst	d6,d2
	bne.w	loc_22bf6
	subi.w	#$2,d6
	andi.w	#$7,d6
	btst	d6,d2
	beq.w	control_done

loc_22bf6:
	lea.l	near_team_player,a3
	lsl.w	#$2,d6
	move.l	(a3,d6.w),d0
	bra.w	control_change

; The player nearest the ball
control_nearest:
	move.l	tm_nearest(a0),d0

; D0 = the new player. Never the goalkeeper or the one with the ball
control_change:
	movea.l	d0,a3
	beq.w	control_done
	cmpa.l	a3,a5
	beq.w	control_done
	tst.w	pl_number(a3)
	beq.w	control_done
	cmpa.l	tm_owner(a0),a3
	beq.w	control_done
	move.l	d0,tm_controlled(a0)

; No change
control_done:
	rts

; the keeper walks slower the further his side is ahead, and runs in the last minute if behind
keeper_time_wasting:
	tst.w	pl_speed(a5)
	beq.w	loc_22c8c
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	score_a,d0
	sub.w	score_b,d0
	bne.w	loc_22c52
	subi.w	#$3c,pl_speed(a5)
	rts

loc_22c52:
	cmpa.l	team_b,a5
	blt.w	loc_22c5e
	neg.w	d0

loc_22c5e:
	asl.w	#$3,d0
	bmi.w	loc_22c6e
	addi.w	#$3c,d0
	sub.w	d0,pl_speed(a5)
	rts

loc_22c6e:
	move.l	match_end_time,d1
	sub.l	match_clock,d1
	cmpi.l	#$bb8,d1
	blt.w	loc_22c8c
	addi.w	#$1e,d0
	sub.w	d0,pl_speed(a5)

loc_22c8c:
	rts
	dc.w	$0000
