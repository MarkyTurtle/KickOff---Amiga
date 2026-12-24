; animate.s - player movement, animation, tackles and fouls

player_run_draw:
	tst.l	$a6(a5)
	beq.w	loc_24ca6
	lea.l	run_frames,a2
	move.w	$10(a5),d0
	move.w	$a(a5),d1
	bne.w	loc_24c0a
	clr.w	$10(a5)

loc_24c0a:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,$10(a5)
	moveq	#0,d1
	move.b	$10(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_24c2c
	subi.w	#$2600,d0
	move.w	d0,$10(a5)
	move.b	$10(a5),d1

loc_24c2c:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	$8(a5),d4
	lsl.w	#$3,d4
	add.w	d4,d3
	add.w	kit_frame_offset,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24c86(pc,d0.w),d1
	move.w	vectors_24c86_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

; new: each drawing routine has its own copy of direction_vectors, reached relative to PC
vectors_24c86:
	dc.w	$0000

vectors_24c86_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

loc_24ca6:
	move.w	$a(a5),d0
	beq.w	loc_24ccc
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24cf4(pc,d0.w),d1
	move.w	vectors_24cf4_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)

loc_24ccc:
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_24cf4:
	dc.w	$0000

vectors_24cf4_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

player_throw_draw:
	move.w	$10(a5),d0
	bmi.w	loc_24d3a
	move.w	$a(a5),d3
	add.w	d3,d0
	move.w	d0,$10(a5)
	moveq	#0,d3
	move.b	$10(a5),d3
	cmpi.w	#$2,d3
	blt.w	loc_24d3e
	move.w	#$ffff,$10(a5)

loc_24d3a:
	move.w	#$2,d3

loc_24d3e:
	move.w	$8(a5),d4
	lsl.w	#$1,d4
	add.w	$8(a5),d4
	add.w	d4,d3
	addi.w	#$40,d3
	add.w	kit_frame_offset,d3
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

player_tackle_draw:
	move.w	$8(a5),d3
	addi.w	#$58,d3
	add.w	kit_frame_offset,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24df0(pc,d0.w),d1
	move.w	vectors_24df0_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_24df0:
	dc.w	$0000

vectors_24df0_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

player_header_draw:
	move.w	$10(a5),d4
	bmi.w	loc_24e2e
	addi.w	#$80,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$16,d4
	blt.w	loc_24e32
	move.w	#$ffff,$10(a5)

loc_24e2e:
	move.w	#$15,d4

loc_24e32:
	lea.l	header_frames,a2
	move.w	$8(a5),d3
	lsl.w	#$2,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$dc,d3
	add.w	kit_frame_offset,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24e9e(pc,d0.w),d1
	move.w	vectors_24e9e_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	lea.l	header_heights,a2
	move.w	0(a5),d0
	move.w	$4(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_24e9e:
	dc.w	$0000

vectors_24e9e_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

player_fall_draw:
	move.w	$10(a5),d4
	bmi.w	loc_24ef0
	addi.w	#$20,d4
	cmpi.w	#$300,d4
	blt.w	loc_24ee2
	cmp.w	$a0(a5),d4
	bgt.w	loc_24eea
	move.w	d4,$10(a5)
	bra.w	loc_24ef0

loc_24ee2:
	move.w	d4,$10(a5)
	bra.w	loc_24ef4

loc_24eea:
	move.w	#$ffff,$10(a5)

loc_24ef0:
	move.w	#$200,d4

loc_24ef4:
	lsr.w	#$8,d4
	move.w	$8(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	add.w	d4,d3
	addi.w	#$10c,d3
	add.w	kit_frame_offset,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24f52(pc,d0.w),d1
	move.w	vectors_24f52_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_24f52:
	dc.w	$0000

vectors_24f52_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

player_get_up_draw:
	move.w	$10(a5),d4
	bmi.w	loc_24fa4
	addi.w	#$10,d4
	cmpi.w	#$300,d4
	blt.w	loc_24f96
	cmpi.w	#$500,d4
	bgt.w	loc_24f9e
	move.w	d4,$10(a5)
	bra.w	loc_24fa4

loc_24f96:
	move.w	d4,$10(a5)
	bra.w	loc_24fa8

loc_24f9e:
	move.w	#$ffff,$10(a5)

loc_24fa4:
	move.w	#$200,d4

loc_24fa8:
	lsr.w	#$8,d4
	move.w	$8(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	add.w	d4,d3
	addi.w	#$124,d3
	add.w	kit_frame_offset,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_25006(pc,d0.w),d1
	move.w	vectors_25006_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_25006:
	dc.w	$0000

vectors_25006_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_run_draw:
	lea.l	keeper_run_frames,a2
	move.w	$10(a5),d0
	move.w	$a(a5),d1
	bne.w	loc_2503c
	clr.w	$10(a5)

loc_2503c:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,$10(a5)
	moveq	#0,d1
	move.b	$10(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_25066
	subi.w	#$2600,d0
	addi.w	#$1,keeper_steps
	move.w	d0,$10(a5)
	move.b	$10(a5),d1

loc_25066:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	$8(a5),d4
	move.w	d4,d5
	lsl.w	#$3,d4
	sub.w	d5,d4
	add.w	d4,d3
	addi.w	#$1a4,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_250c2(pc,d0.w),d1
	move.w	vectors_250c2_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_250c2:
	dc.w	$0000

vectors_250c2_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_carry_draw:
	lea.l	keeper_run_frames,a2
	move.w	$10(a5),d0
	move.w	$a(a5),d1
	bne.w	loc_250f8
	clr.w	$10(a5)

loc_250f8:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,$10(a5)
	moveq	#0,d1
	move.b	$10(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_25122
	subi.w	#$2600,d0
	move.w	d0,$10(a5)
	addi.w	#$1,keeper_steps
	move.b	$10(a5),d1

loc_25122:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	$8(a5),d4
	move.w	d4,d5
	lsl.w	#$3,d4
	sub.w	d5,d4
	add.w	d4,d3
	addi.w	#$1dc,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_2517e(pc,d0.w),d1
	move.w	vectors_2517e_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_2517e:
	dc.w	$0000

vectors_2517e_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_jump_draw:
	move.w	$10(a5),d4
	bmi.w	loc_251bc
	addi.w	#$100,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$f,d4
	blt.w	loc_251c0
	move.w	#$ffff,$10(a5)

loc_251bc:
	move.w	#$e,d4

loc_251c0:
	lea.l	keeper_jump_frames,a2
	move.w	$8(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$214,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_2522a(pc,d0.w),d1
	move.w	vectors_2522a_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	lea.l	keeper_jump_heights,a2
	move.w	0(a5),d0
	move.w	$4(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_2522a:
	dc.w	$0000

vectors_2522a_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_land_draw:
	move.w	$10(a5),d4
	bmi.w	loc_25268
	addi.w	#$100,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$f,d4
	blt.w	loc_2526c
	move.w	#$ffff,$10(a5)

loc_25268:
	move.w	#$e,d4

loc_2526c:
	lea.l	keeper_land_frames,a2
	move.w	$8(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$214,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_252d6(pc,d0.w),d1
	move.w	vectors_252d6_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	lea.l	keeper_land_heights,a2
	move.w	0(a5),d0
	move.w	$4(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_252d6:
	dc.w	$0000

vectors_252d6_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_land_ball_draw:
	move.w	$10(a5),d4
	bmi.w	loc_25314
	addi.w	#$100,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$f,d4
	blt.w	loc_25318
	move.w	#$ffff,$10(a5)

loc_25314:
	move.w	#$e,d4

loc_25318:
	lea.l	keeper_land_ball_frames,a2
	move.w	$8(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$22c,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_25382(pc,d0.w),d1
	move.w	vectors_25382_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	lea.l	keeper_land_ball_heights,a2
	move.w	0(a5),d0
	move.w	$4(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_25382:
	dc.w	$0000

vectors_25382_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_dive_low_draw:
	move.w	$10(a5),d4
	bmi.w	loc_253c0
	addi.w	#$aa,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_253c4
	move.w	#$ffff,$10(a5)

loc_253c0:
	move.w	#$13,d4

loc_253c4:
	lea.l	keeper_dive_frames,a2
	move.w	#$25c,d3
	cmpi.w	#$4,$8(a5)
	bge.w	loc_253dc
	addi.w	#$4,d3

loc_253dc:
	move.w	$8(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_253f4
	addi.w	#$8,d3

loc_253f4:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	lea.l	keeper_dive_low_heights,a2
	add.w	(a2,d4.w),d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_dive_low_ball_draw:
	move.w	$10(a5),d4
	bmi.w	loc_2546a
	addi.w	#$aa,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_2546e
	move.w	#$ffff,$10(a5)

loc_2546a:
	move.w	#$13,d4

loc_2546e:
	lea.l	keeper_dive_frames,a2
	move.w	#$26c,d3
	cmpi.w	#$4,$8(a5)
	bge.w	loc_25486
	addi.w	#$4,d3

loc_25486:
	move.w	$8(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_2549e
	addi.w	#$8,d3

loc_2549e:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	lea.l	keeper_dive_low_heights,a2
	add.w	(a2,d4.w),d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_dive_high_draw:
	move.w	$10(a5),d4
	bmi.w	loc_25514
	addi.w	#$aa,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_25518
	move.w	#$ffff,$10(a5)

loc_25514:
	move.w	#$13,d4

loc_25518:
	lea.l	keeper_dive_frames,a2
	move.w	#$25c,d3
	cmpi.w	#$4,$8(a5)
	bge.w	loc_25530
	addi.w	#$4,d3

loc_25530:
	move.w	$8(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_25548
	addi.w	#$8,d3

loc_25548:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	keeper_dive_high_heights,a2
	add.w	(a2,d4.w),d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_dive_high_ball_draw:
	move.w	$10(a5),d4
	bmi.w	loc_255be
	addi.w	#$aa,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_255c2
	move.w	#$ffff,$10(a5)

loc_255be:
	move.w	#$13,d4

loc_255c2:
	lea.l	keeper_dive_frames,a2
	move.w	#$26c,d3
	cmpi.w	#$4,$8(a5)
	bge.w	loc_255da
	addi.w	#$4,d3

loc_255da:
	move.w	$8(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_255f2
	addi.w	#$8,d3

loc_255f2:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	cmpi.w	#$4,$8(a5)
	blt.w	loc_2560e
	move.w	$a(a5),d1
	muls.w	#$fc18,d1
	bra.w	loc_25616

loc_2560e:
	move.w	$a(a5),d1
	muls.w	#$3e8,d1

loc_25616:
	add.l	d1,0(a5)
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	keeper_dive_high_heights,a2
	add.w	(a2,d4.w),d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

keeper_throw_draw:
	move.w	$10(a5),d0
	bmi.w	loc_25690
	addi.w	#$64,d0
	move.w	d0,$10(a5)
	moveq	#0,d3
	move.b	$10(a5),d3
	cmpi.w	#$3,d3
	blt.w	loc_25694
	move.w	#$ffff,$10(a5)

loc_25690:
	move.w	#$2,d3

loc_25694:
	move.w	$8(a5),d4
	lsl.w	#$1,d4
	add.w	$8(a5),d4
	add.w	d4,d3
	addi.w	#$244,d3
	move.w	0(a5),d0
	move.w	$4(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

player_celebrate_draw:
	move.w	$10(a5),d4
	bmi.w	loc_2570a
	addi.w	#$80,$10(a5)
	lsr.w	#$8,d4
	cmpi.w	#$16,d4
	blt.w	loc_2570e
	move.w	#$ffff,$10(a5)

loc_2570a:
	move.w	#$15,d4

loc_2570e:
	lea.l	header_frames,a2
	move.w	$8(a5),d3
	lsr.w	#$1,d3
	lsl.w	#$2,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$fc,d3
	add.w	kit_frame_offset,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_2577c(pc,d0.w),d1
	move.w	vectors_2577c_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	lea.l	header_heights,a2
	move.w	0(a5),d0
	move.w	$4(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	$a6(a5),a3
	jsr	player_draw_xor
	rts

vectors_2577c:
	dc.w	$0000

vectors_2577c_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

player_flash_off:
	lea.l	run_frames,a2
	move.w	$10(a5),d0
	move.w	$a(a5),d1
	bne.w	loc_257b2
	clr.w	$10(a5)

loc_257b2:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,$10(a5)
	moveq	#0,d1
	move.b	$10(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_257d4
	subi.w	#$2600,d0
	move.w	d0,$10(a5)
	move.b	$10(a5),d1

loc_257d4:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	$8(a5),d4
	lsl.w	#$3,d4
	add.w	d4,d3
	add.w	kit_frame_offset,d3
	move.w	$8(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_25816(pc,d0.w),d1
	move.w	vectors_25816_y(pc,d0.w),d2
	muls.w	$a(a5),d1
	muls.w	$a(a5),d2
	add.l	d1,0(a5)
	add.l	d2,$4(a5)
	lea.l	$a6(a5),a3
	jsr	xor_erase
	clr.l	$a6(a5)
	rts

vectors_25816:
	dc.w	$0000

vectors_25816_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d,$0000

chase_ball:
	move.w	$24(a5),$a(a5)
	movea.l	#$0,a4
	tst.l	$4(a0)
	bne.w	loc_258f6
	tst.l	$4(a1)
	bne.w	loc_25874
	cmpi.l	#$40,$16(a5)
	bgt.w	loc_258c8
	clr.w	$a(a5)
	cmpi.w	#$c,ball_z
	bgt.w	loc_258c8
	bra.w	win_loose_ball

loc_25874:
	movea.l	$4(a1),a4
	move.w	0(a4),d0
	move.w	$4(a4),d1
	jsr	distance_sq
	cmpi.l	#$90,d0
	bgt.w	loc_25896
	jmp	contest_ball

loc_25896:
	cmpi.l	#$40,$16(a5)
	bgt.w	loc_258c8
	clr.w	$a(a5)
	cmpi.w	#$c,ball_z
	bgt.w	loc_258c8
	cmpi.l	#$40,$16(a4)
	blt.w	loc_258c8
	move.w	#$a,$1c(a4)
	bra.w	win_loose_ball

loc_258c8:
	cmpa.l	$e(a0),a5
	bne.w	loc_258f0
	movea.l	$a(a0),a4
	move.w	0(a4),d0
	move.w	$4(a4),d1
	jsr	distance_sq
	cmpi.l	#$2710,d0
	bgt.w	loc_258f0
	clr.w	$a(a5)

loc_258f0:
	jmp	run_at_ball

loc_258f6:
	movea.l	$4(a0),a4
	move.w	0(a4),d0
	move.w	$4(a4),d1
	jsr	distance_sq
	cmpi.l	#$9c4,d0
	bgt.w	loc_25918
	clr.w	$a(a5)
	rts

loc_25918:
	cmpi.l	#$40,$16(a5)
	bgt.w	loc_2593c
	cmpi.w	#$c,ball_z
	bgt.w	loc_2593c
	move.w	#$14,$1c(a4)
	jmp	win_loose_ball

loc_2593c:
	jmp	run_at_ball

win_loose_ball:
	move.l	a5,$4(a0)
	move.w	#$a,$1e(a5)
	clr.l	$4(a1)
	jsr	note_ball_owner
	rts

; two players meet: the angle between them picks one of six outcomes from contest_table
contest_ball:
	tst.w	foul_flag
	beq.w	loc_25964
	rts

loc_25964:
	tst.w	$14(a4)
	beq.w	contest_nothing
	tst.w	$a(a4)
	beq.w	take_from_standing
	tst.w	$a(a5)
	beq.w	contest_nothing
	move.w	0(a4),d0
	move.w	$4(a4),d1
	jsr	direction_to
	move.w	$8(a4),d2
	move.w	$8(a5),d3
	sub.w	d2,d4
	andi.w	#$7,d4
	sub.w	d2,d3
	andi.w	#$7,d3
	lsl.w	#$3,d4
	add.w	d4,d3
	lea.l	contest_table,a2
	move.b	(a2,d3.w),d0
	ext.w	d0
	lea.l	animation_actions,a3
	lsl.w	#$2,d0
	movea.l	(a3,d0.w),a2
	jmp	(a2)

contest_nothing:
	rts

contest_nearest:
	move.l	$16(a4),d0
	cmp.l	$16(a5),d0
	bgt.w	contest_won
	bra.w	contest_lost

contest_win:
	clr.l	$4(a1)
	move.w	#$a,$1c(a4)
	move.w	#$1e,$c(a4)
	rts

contest_bounce:
	move.w	#$a,$1c(a5)
	move.w	#$1e,$c(a5)
	rts

contest_turn_left:
	subi.w	#$1,$8(a5)
	andi.w	#$7,$8(a5)
	rts

contest_turn_right:
	addi.w	#$1,$8(a5)
	andi.w	#$7,$8(a5)
	rts

take_from_standing:
	move.l	a5,$4(a0)
	clr.l	$4(a1)
	move.w	#$64,$1e(a5)
	rts

contest_won:
	clr.l	$4(a1)
	move.l	a5,$4(a0)
	move.w	#$64,$1e(a5)
	move.w	#$a,$1c(a4)
	move.w	#$1e,$c(a4)
	clr.w	$a(a5)
	move.w	#$e,$c(a4)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$14,d0
	swap	d0
	addi.w	#$14,d0
	asl.w	#$8,d0
	move.w	d0,$a0(a4)
	clr.l	$4(a1)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$3c,d0
	swap	d0
	move.w	$24(a4),d1
	subi.w	#$3c,d1
	cmp.w	d1,d0
	bgt.w	loc_25a92
	sub.w	d0,$24(a4)
	add.w	d0,$30(a4)

loc_25a92:
	clr.w	$10(a4)
	rts

contest_lost:
	clr.l	$4(a0)
	move.l	a4,$4(a1)
	move.w	#$64,$1e(a4)
	move.w	#$a,$1c(a5)
	move.w	#$1e,$c(a5)
	clr.w	$a(a5)
	rts

; records place, teams and players; the victim falls and may be hurt: 21% chance of losing 0-9 speed for good, and up to a quarter of the speed lost and won back slowly
; records place, teams and players; the victim falls and may be hurt: 21% chance of losing 0-9 speed for good, and up to a quarter of the speed lost and won back slowly
foul_given:
	tst.w	foul_flag
	bne.w	loc_25b2e
	move.w	#$1,foul_flag
	move.w	0(a4),foul_x
	move.w	$4(a4),foul_y
	move.l	a0,fouling_team
	move.l	a1,fouled_team
	move.l	a4,camera_target
	move.l	a4,fouled_player
	move.l	a5,fouling_player
	move.w	#$e,$c(a4)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$14,d0
	swap	d0
	addi.w	#$14,d0
	asl.w	#$8,d0
	move.w	d0,$a0(a4)
	jsr	player_injure
	clr.w	$10(a4)
	clr.l	$4(a1)

loc_25b2e:
	rts

; a tackle that touched the ball first is never a foul; otherwise the referee gives it with his own percentage
foul_check:
	tst.w	$88(a5)
	bne.w	loc_25b64
	cmpi.w	#$50,$a(a5)
	blt.w	loc_25b64
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmp.w	referee_foul_chance,d0
	blt.w	foul_given

loc_25b64:
	move.w	#$e,$c(a4)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$14,d0
	swap	d0
	addi.w	#$14,d0
	asl.w	#$8,d0
	move.w	d0,$a0(a4)
	clr.l	$4(a1)
	jsr	player_injure
	clr.w	$10(a4)
	rts

; new: 26% chance of an injury, size from injury_table
player_injure:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmpi.w	#$19,d0
	bgt.w	loc_25c08
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$a,d0
	swap	d0
	lea.l	injury_table,a2
	lsl.w	#$1,d0
	move.w	(a2,d0.w),d1
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d1,d0
	swap	d0
	move.w	$24(a4),d1
	subi.w	#$3c,d1
	cmp.w	d1,d0
	bgt.w	loc_25c08
	sub.w	d0,$24(a4)

loc_25c08:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$3c,d0
	swap	d0
	move.w	$24(a4),d1
	subi.w	#$3c,d1
	cmp.w	d1,d0
	bgt.w	loc_25c36
	sub.w	d0,$24(a4)
	add.w	d0,$30(a4)

loc_25c36:
	rts

team_strength:
	move.w	#$a,d7
	clr.w	0(a3)
	clr.w	$2(a3)
	clr.w	$4(a3)
	clr.w	$8(a3)
	move.w	$24(a2),d0
	mulu.w	#$b,d0
	move.w	d0,$a(a3)
	subq.w	#$1,d7
	adda.l	#$172,a2

loc_25c60:
	move.w	$24(a2),d0
	add.w	d0,0(a3)
	move.w	$28(a2),d0
	add.w	d0,$2(a3)
	move.w	$2a(a2),d0
	add.w	d0,$4(a3)
	move.w	$2c(a2),d0
	add.w	d0,$8(a3)
	adda.l	#$172,a2
	dbra	d7,loc_25c60
	tst.w	0(a3)
	bgt.w	loc_25c98
	move.w	#$1,0(a3)

loc_25c98:
	tst.w	$2(a3)
	bgt.w	loc_25ca6
	move.w	#$1,$2(a3)

loc_25ca6:
	tst.w	$4(a3)
	bgt.w	loc_25cb4
	move.w	#$1,$4(a3)

loc_25cb4:
	tst.w	$8(a3)
	bgt.w	loc_25cc2
	move.w	#$1,$8(a3)

loc_25cc2:
	rts

; a number of steps, each won in midfield (speed + stamina) or by aggression. Meant to be rnd(50) + rnd(50) steps, but the ADD.W uses D1, whatever it held, instead of D0
match_simulate:
	clr.w	simulated_red_cards
	clr.w	simulated_score_a
	clr.w	simulated_score_b
	movea.l	team_a,a2
	lea.l	strength_a,a3
	jsr	team_strength(pc)
	movea.l	team_b,a2
	lea.l	strength_b,a3
	jsr	team_strength(pc)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$32,d0
	swap	d0
	jsr	random
	move.w	rnd_seed,d7
	andi.l	#$ffff,d7
	divu.w	#$32,d7
	swap	d7
	add.w	d1,d7
	lea.l	strength_a,a0
	lea.l	strength_b,a1

loc_25d34:
	jsr	simulate_step
	tst.w	d0
	beq.w	loc_25e96
	bmi.w	loc_25dec
	cmpi.w	#$1,d0
	bne.w	loc_25db2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmpi.w	#$14,d0
	bgt.w	loc_25e96
	move.w	0(a0),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	$a(a1),d2
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d2,d1
	swap	d1
	cmp.w	d1,d0
	blt.w	loc_25e96
	addi.w	#$1,simulated_score_a
	bra.w	loc_25e96

loc_25db2:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmpi.w	#$1,d0
	bgt.w	loc_25e96
	move.w	0(a0),d0
	ext.l	d0
	divu.w	#$a,d0
	sub.w	d0,0(a0)
	addi.w	#$1,simulated_red_cards
	bra.w	loc_25e96

loc_25dec:
	neg.w	d0
	cmpi.w	#$1,d0
	bne.w	loc_25e5c
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmpi.w	#$14,d0
	bgt.w	loc_25e96
	move.w	0(a1),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	$a(a0),d2
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d2,d1
	swap	d1
	cmp.w	d1,d0
	blt.w	loc_25e96
	addi.w	#$1,simulated_score_b
	bra.w	loc_25e96

loc_25e5c:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmpi.w	#$1,d0
	bgt.w	loc_25e96
	move.w	0(a1),d0
	ext.l	d0
	divu.w	#$a,d0
	sub.w	d0,0(a1)
	addi.w	#$1,simulated_red_cards
	bra.w	loc_25e96

loc_25e96:
	dbra	d7,loc_25d34
	jsr	draw_card_totals
	move.w	simulated_score_a,d0
	move.w	simulated_score_b,d1
	rts

roll_midfield:
	move.w	0(a0),d2
	add.w	$4(a0),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	0(a1),d2
	add.w	$4(a1),d2
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d2,d1
	swap	d1
	sub.w	d1,d0
	rts

roll_aggression:
	move.w	$8(a0),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	$8(a1),d2
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d2,d1
	swap	d1
	sub.w	d1,d0
	rts

simulate_step:
	jsr	roll_midfield(pc)
	move.w	d0,d3
	jsr	roll_midfield(pc)
	tst.w	d0
	bpl.w	loc_25f42
	tst.w	d3
	bmi.w	loc_25f4e
	move.w	#$ffff,d0
	rts

loc_25f42:
	tst.w	d3
	bpl.w	loc_25f4e
	move.w	#$1,d0
	rts

loc_25f4e:
	jsr	roll_aggression(pc)
	move.w	d0,d3
	jsr	roll_aggression(pc)
	tst.w	d0
	bpl.w	loc_25f6a
	tst.w	d3
	bmi.w	loc_25f76
	move.w	#$fffe,d0
	rts

loc_25f6a:
	tst.w	d3
	bpl.w	loc_25f76
	move.w	#$2,d0
	rts

loc_25f76:
	move.w	#$0,d0
	rts

draw_card_totals:
	move.w	#$300,print_style
	lea.l	team_a,a0
	lea.l	$2a(a0),a4
	jsr	print_string
	move.w	simulated_score_a,d0
	jsr	print_number
	move.w	#$20,d0
	jsr	print_char
	lea.l	team_b,a0
	lea.l	$2a(a0),a4
	jsr	print_string
	move.w	simulated_score_b,d0
	jsr	print_number
	lea.l	text_card_letters,a4
	jsr	print_string
	bra.w	loc_25fe2

text_card_letters:
	dc.b	'red cards: ',0

loc_25fe2:
	move.w	simulated_red_cards,d0
	jsr	print_number
	move.w	#$d,d0
	jsr	print_char
	rts
	dc.w	$0000
