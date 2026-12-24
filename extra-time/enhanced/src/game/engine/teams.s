; teams.s - team set-up, formations, per-team update

player_init:
	clr.l	$a6(a5)
	move.w	d0,$14(a5)
	move.w	#$ffff,$12(a5)
	clr.w	$8(a5)
	clr.w	$10(a5)
	clr.w	$e(a5)
	move.w	(a3)+,0(a5)
	move.w	(a3)+,$4(a5)
	move.w	#$ffff,$20(a5)
	move.w	#$0,$c(a5)
	move.w	#$0,$a4(a5)
	clr.w	$32(a5)
	clr.w	$30(a5)
	clr.w	$34(a5)
	clr.w	$1c(a5)
	rts

teams_alloc:
	move.l	a5,team_a

teams_build:
	movea.l	team_a,a5
	lea.l	line_up_positions,a3
	moveq	#0,d0

loc_1fd9a:
	jsr	player_init(pc)
	adda.l	#$172,a5
	addq.w	#$1,d0
	cmpi.w	#$b,d0
	bne.s	loc_1fd9a
	move.l	a5,team_b
	moveq	#0,d0

loc_1fdb4:
	jsr	player_init(pc)
	adda.l	#$172,a5
	addq.w	#$1,d0
	cmpi.w	#$b,d0
	bne.s	loc_1fdb4
	jsr	teams_reset
	rts

teams_reset:
	lea.l	team_a,a2
	clr.l	$1a(a2)
	clr.l	$16(a2)
	clr.l	$12(a2)
	clr.l	$a(a2)
	clr.l	$e(a2)
	move.w	#$ffff,$28(a2)
	lea.l	team_b,a2
	clr.l	$1a(a2)
	clr.l	$16(a2)
	clr.l	$12(a2)
	clr.l	$a(a2)
	clr.l	$e(a2)
	move.w	#$ffff,$28(a2)
	clr.w	tired_player
	rts

; D1 = end, D2 = team, D3 = joystick, D4 = formation. Loads the formation, lines the players up in the tunnel, state 33
team_prepare_half:
	lea.l	team_a,a1
	tst.w	d2
	beq.w	loc_1fe28
	lea.l	team_b,a1

loc_1fe28:
	jsr	tactic_load
	movea.l	0(a1),a5
	clr.l	$16(a1)
	move.l	d3,$12(a1)
	beq.w	loc_1fe4a
	movea.l	a5,a4
	adda.l	#$172,a4
	move.l	a4,$16(a1)

loc_1fe4a:
	move.w	d1,$8(a1)
	clr.l	$4(a1)
	clr.l	$1a(a1)
	lea.l	line_up_positions,a3
	move.w	#$a,d7

loc_1fe60:
	move.w	#$ffff,$12(a5)
	move.w	$24(a5),$a(a5)
	move.w	#$21,$c(a5)
	move.w	(a3)+,d1
	move.w	(a3)+,d2
	move.w	d1,d3
	subi.w	#$fa,d3
	tst.w	$8(a1)
	beq.w	loc_1fe8c
	move.w	#$570,d4
	sub.w	d2,d4
	move.w	d4,d2

loc_1fe8c:
	move.w	d1,$8c(a5)
	move.w	d2,$8e(a5)
	move.w	d3,0(a5)
	move.w	d2,$4(a5)
	adda.l	#$172,a5
	dbra	d7,loc_1fe60
	rts
	lea.l	line_up_positions,a3
	move.w	#$a,d7

loc_1feb2:
	move.w	#$4,$c(a5)
	move.w	(a3)+,d1
	move.w	(a3)+,d2
	tst.w	$8(a1)
	beq.w	loc_1fecc
	move.w	#$570,d3
	sub.w	d2,d3
	move.w	d3,d2

loc_1fecc:
	move.w	d1,$88(a5)
	move.w	d2,$98(a5)
	adda.l	#$172,a5
	dbra	d7,loc_1feb2
	rts

tactic_mirror:
	movem.l	d0-d7/a0-a6,-(a7)
	movea.l	0(a1),a5
	move.w	#$a,d7

loc_1feec:
	move.w	#$0,d6

loc_1fef0:
	move.w	#$570,d0
	sub.w	$48(a5,d6.w),d0
	move.w	d0,$48(a5,d6.w)
	move.w	#$390,d0
	sub.w	$46(a5,d6.w),d0
	move.w	d0,$46(a5,d6.w)
	addq.w	#$4,d6
	cmpi.w	#$40,d6
	bne.s	loc_1fef0
	adda.l	#$172,a5
	dbra	d7,loc_1feec
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; TACTxxx.DAT: 10 outfield players, 64 bytes each = 16 (x,y) targets. Slots 0-11 = pitch zone of the ball, 12-15 = set pieces. Last 60 bytes of each file are never read
tactic_load:
	cmp.w	$28(a1),d4
	beq.w	loc_1ffba
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	d4,d0
	lsl.w	#$2,d0
	lea.l	tactic_files,a2
	movea.l	(a2,d0.w),a2
	move.l	a2,d1
	move.l	#tactic_buffer,d2
	jsr	load_file
	movea.l	d2,a3
	movea.l	0(a1),a5
	adda.l	#$172,a5
	move.w	#$9,d7

loc_1ff5c:
	lea.l	$46(a5),a2
	moveq	#$4f,d3
.copy:
	move.b	(a3)+,(a2)+
	dbra	d3,.copy
	adda.l	#$172,a5
	dbra	d7,loc_1ff5c
	move.w	d4,$28(a1)
	move.w	#$46,d0
	movea.l	0(a1),a5
	move.w	#$f,d1

loc_1ff9a:
	move.w	#$1c8,(a5,d0.w)
	move.w	#$12,$2(a5,d0.w)
	addq.l	#$4,d0
	dbra	d1,loc_1ff9a
	movem.l	(a7)+,d0-d7/a0-a6
	tst.w	d1
	beq.w	loc_1ffba
	jsr	tactic_mirror(pc)

loc_1ffba:
	rts

teams_update:
	subq.w	#$1,tired_player
	bge.w	loc_1ffce
	move.w	#$32,tired_player

loc_1ffce:
	lea.l	team_a,a0
	lea.l	team_b,a1
	move.w	#$0,kit_frame_offset
	move.w	#$4,radar_planes
	jsr	team_update
	lea.l	team_b,a0
	lea.l	team_a,a1
	move.w	#$2,radar_planes
	move.w	#$64,kit_frame_offset

team_update:
	movea.l	0(a0),a5
	move.l	#$7fffffff,nearest_distance
	move.l	#$7fffffff,second_distance
	clr.w	$3a(a0)
	move.w	#$a,d7

loc_2002c:
	tst.w	$c(a5)
	beq.w	loc_2009e
	move.w	match_clock_low,d0
	and.w	tiring_mask,d0
	addq.w	#$1,d0
	cmp.w	$14(a5),d0
	bne.w	loc_20092
	tst.w	clock_running
	beq.w	loc_20092
	move.l	#$ff37,d0
	move.w	$2a(a5),d1
	ext.l	d1
	lsl.l	#$1,d1
	add.l	d1,d0
	lsr.l	#$1,d0
	move.l	$24(a5),d1
	lsr.l	#$8,d1
	mulu.w	d1,d0
	lsr.l	#$7,d0
	cmpi.l	#$3c0000,d0
	blt.w	loc_2007e
	move.l	d0,$24(a5)

loc_2007e:
	tst.w	$30(a5)
	beq.w	loc_20092
	addi.w	#$1,$24(a5)
	subi.w	#$1,$30(a5)

loc_20092:
	jsr	player_update
	move.w	radar_planes,d6

loc_2009e:
	jsr	radar_player
	adda.l	#$172,a5
	dbra	d7,loc_2002c
	tst.l	$1a(a0)
	beq.w	loc_200ee
	movea.l	$1a(a0),a2
	move.w	$1e(a0),d0
	eor.w	d0,(a2)
	move.w	$20(a0),d0
	eor.w	d0,$2(a2)
	tst.w	ball_control
	beq.w	loc_200ea
	move.w	$22(a0),d0
	eor.w	d0,$2a(a2)
	eor.w	d0,$54(a2)
	move.w	$24(a0),d0
	eor.w	d0,$2c(a2)
	eor.w	d0,$56(a2)

loc_200ea:
	clr.l	$1a(a0)

loc_200ee:
	tst.l	$12(a0)
	beq.w	loc_2019c
	movea.l	$16(a0),a5
	tst.l	$a6(a5)
	beq.w	loc_2019c
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	addi.w	#$8,d1
	mulu.w	#$7e,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	players_layer,a2
	adda.l	d1,a2
	swap	d0
	move.l	a2,$1a(a0)
	move.w	d0,d2
	lsl.w	#$2,d0
	lea.l	marker_masks,a3
	move.w	(a3,d0.w),d1
	move.w	d1,$1e(a0)
	eor.w	d1,(a2)
	move.w	$2(a3,d0.w),d1
	move.w	d1,$20(a0)
	eor.w	d1,$2(a2)
	tst.w	ball_control
	beq.w	loc_2019c
	moveq	#0,d1
	move.w	$1c(a5),d0
	beq.w	loc_20182
	andi.w	#$f,d0
	eori.w	#$f,d0
	addq.w	#$1,d0
	lsl.w	#$2,d0
	move.w	(a3,d0.w),d1
	swap	d1
	lsr.l	d2,d1

loc_20182:
	move.w	d1,$24(a0)
	eor.w	d1,$2c(a2)
	eor.w	d1,$56(a2)
	swap	d1
	move.w	d1,$22(a0)
	eor.w	d1,$2a(a2)
	eor.w	d1,$54(a2)

loc_2019c:
	move.l	nearest_player,$a(a0)
	move.l	second_player,$e(a0)
	jsr	choose_controlled_player
	rts

aim_reset:
	clr.w	aim_active
	clr.w	aim_power
	jsr	shot_reset
	rts

player_turn_at_side:
	cmpi.w	#$c,0(a5)
	blt.w	loc_201e6
	cmpi.w	#$378,0(a5)
	blt.w	loc_201ec
	move.w	#$6,$8(a5)
	bra.w	loc_201ec

loc_201e6:
	move.w	#$2,$8(a5)

loc_201ec:
	rts
