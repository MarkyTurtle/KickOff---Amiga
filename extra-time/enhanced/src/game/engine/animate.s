; animate.s - player movement, animation, tackles and fouls

player_run_draw:
	tst.l	pl_blit(a5)
	beq.w	loc_24ca6
	lea.l	run_frames,a2
	move.w	pl_frame(a5),d0
	move.w	pl_speed(a5),d1
	bne.w	loc_24c0a
	clr.w	pl_frame(a5)

loc_24c0a:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,pl_frame(a5)
	moveq	#0,d1
	move.b	pl_frame(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_24c2c
	subi.w	#$2600,d0
	move.w	d0,pl_frame(a5)
	move.b	pl_frame(a5),d1

loc_24c2c:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	pl_heading(a5),d4
	lsl.w	#$3,d4
	add.w	d4,d3
	add.w	kit_frame_offset,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24c86(pc,d0.w),d1
	move.w	vectors_24c86_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; new: each drawing routine has its own copy of direction_vectors, reached relative to PC
vectors_24c86:
	dc.w	$0000

; The y half
vectors_24c86_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

loc_24ca6:
	move.w	pl_speed(a5),d0
	beq.w	loc_24ccc
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24cf4(pc,d0.w),d1
	move.w	vectors_24cf4_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)

loc_24ccc:
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for player_run_draw
vectors_24cf4:
	dc.w	$0000

; The y half
vectors_24cf4_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Throw-in, 3 pictures. All *_draw routines move A5 by his speed and heading, choose his picture and draw him
player_throw_draw:
	move.w	pl_frame(a5),d0
	bmi.w	loc_24d3a
	move.w	pl_speed(a5),d3
	add.w	d3,d0
	move.w	d0,pl_frame(a5)
	moveq	#0,d3
	move.b	pl_frame(a5),d3
	cmpi.w	#$2,d3
	blt.w	loc_24d3e
	move.w	#$ffff,pl_frame(a5)

loc_24d3a:
	move.w	#$2,d3

loc_24d3e:
	move.w	pl_heading(a5),d4
	lsl.w	#$1,d4
	add.w	pl_heading(a5),d4
	add.w	d4,d3
	addi.w	#$40,d3
	add.w	kit_frame_offset,d3
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Sliding: one picture for each heading
player_tackle_draw:
	move.w	pl_heading(a5),d3
	addi.w	#$58,d3
	add.w	kit_frame_offset,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24df0(pc,d0.w),d1
	move.w	vectors_24df0_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for player_tackle_draw
vectors_24df0:
	dc.w	$0000

; The y half
vectors_24df0_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Header or jump: 22 steps from header_frames and header_heights
player_header_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_24e2e
	addi.w	#$80,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$16,d4
	blt.w	loc_24e32
	move.w	#$ffff,pl_frame(a5)

loc_24e2e:
	move.w	#$15,d4

loc_24e32:
	lea.l	header_frames,a2
	move.w	pl_heading(a5),d3
	lsl.w	#$2,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$dc,d3
	add.w	kit_frame_offset,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24e9e(pc,d0.w),d1
	move.w	vectors_24e9e_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	lea.l	header_heights,a2
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for player_header_draw
vectors_24e9e:
	dc.w	$0000

; The y half
vectors_24e9e_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Falling. pl_timer = how long he stays down
player_fall_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_24ef0
	addi.w	#$20,d4
	cmpi.w	#$300,d4
	blt.w	loc_24ee2
	cmp.w	pl_timer(a5),d4
	bgt.w	loc_24eea
	move.w	d4,pl_frame(a5)
	bra.w	loc_24ef0

loc_24ee2:
	move.w	d4,pl_frame(a5)
	bra.w	loc_24ef4

loc_24eea:
	move.w	#$ffff,pl_frame(a5)

loc_24ef0:
	move.w	#$200,d4

loc_24ef4:
	lsr.w	#$8,d4
	move.w	pl_heading(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	add.w	d4,d3
	addi.w	#$10c,d3
	add.w	kit_frame_offset,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_24f52(pc,d0.w),d1
	move.w	vectors_24f52_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for player_fall_draw
vectors_24f52:
	dc.w	$0000

; The y half
vectors_24f52_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Getting up
player_get_up_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_24fa4
	addi.w	#$10,d4
	cmpi.w	#$300,d4
	blt.w	loc_24f96
	cmpi.w	#$500,d4
	bgt.w	loc_24f9e
	move.w	d4,pl_frame(a5)
	bra.w	loc_24fa4

loc_24f96:
	move.w	d4,pl_frame(a5)
	bra.w	loc_24fa8

loc_24f9e:
	move.w	#$ffff,pl_frame(a5)

loc_24fa4:
	move.w	#$200,d4

loc_24fa8:
	lsr.w	#$8,d4
	move.w	pl_heading(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	add.w	d4,d3
	addi.w	#$124,d3
	add.w	kit_frame_offset,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_25006(pc,d0.w),d1
	move.w	vectors_25006_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for player_get_up_draw
vectors_25006:
	dc.w	$0000

; The y half
vectors_25006_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; The goalkeeper running. Counts his strides in keeper_steps
keeper_run_draw:
	lea.l	keeper_run_frames,a2
	move.w	pl_frame(a5),d0
	move.w	pl_speed(a5),d1
	bne.w	loc_2503c
	clr.w	pl_frame(a5)

loc_2503c:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,pl_frame(a5)
	moveq	#0,d1
	move.b	pl_frame(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_25066
	subi.w	#$2600,d0
	addi.w	#$1,keeper_steps
	move.w	d0,pl_frame(a5)
	move.b	pl_frame(a5),d1

loc_25066:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	pl_heading(a5),d4
	move.w	d4,d5
	lsl.w	#$3,d4
	sub.w	d5,d4
	add.w	d4,d3
	addi.w	#$1a4,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_250c2(pc,d0.w),d1
	move.w	vectors_250c2_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for keeper_run_draw
vectors_250c2:
	dc.w	$0000

; The y half
vectors_250c2_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; The same with the ball in his hands
keeper_carry_draw:
	lea.l	keeper_run_frames,a2
	move.w	pl_frame(a5),d0
	move.w	pl_speed(a5),d1
	bne.w	loc_250f8
	clr.w	pl_frame(a5)

loc_250f8:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,pl_frame(a5)
	moveq	#0,d1
	move.b	pl_frame(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_25122
	subi.w	#$2600,d0
	move.w	d0,pl_frame(a5)
	addi.w	#$1,keeper_steps
	move.b	pl_frame(a5),d1

loc_25122:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	pl_heading(a5),d4
	move.w	d4,d5
	lsl.w	#$3,d4
	sub.w	d5,d4
	add.w	d4,d3
	addi.w	#$1dc,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_2517e(pc,d0.w),d1
	move.w	vectors_2517e_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for keeper_carry_draw
vectors_2517e:
	dc.w	$0000

; The y half
vectors_2517e_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Jump
keeper_jump_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_251bc
	addi.w	#$100,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$f,d4
	blt.w	loc_251c0
	move.w	#$ffff,pl_frame(a5)

loc_251bc:
	move.w	#$e,d4

loc_251c0:
	lea.l	keeper_jump_frames,a2
	move.w	pl_heading(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$214,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_2522a(pc,d0.w),d1
	move.w	vectors_2522a_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	lea.l	keeper_jump_heights,a2
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for keeper_jump_draw
vectors_2522a:
	dc.w	$0000

; The y half
vectors_2522a_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Coming down
keeper_land_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_25268
	addi.w	#$100,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$f,d4
	blt.w	loc_2526c
	move.w	#$ffff,pl_frame(a5)

loc_25268:
	move.w	#$e,d4

loc_2526c:
	lea.l	keeper_land_frames,a2
	move.w	pl_heading(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$214,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_252d6(pc,d0.w),d1
	move.w	vectors_252d6_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	lea.l	keeper_land_heights,a2
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for keeper_land_draw
vectors_252d6:
	dc.w	$0000

; The y half
vectors_252d6_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Coming down with the ball
keeper_land_ball_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_25314
	addi.w	#$100,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$f,d4
	blt.w	loc_25318
	move.w	#$ffff,pl_frame(a5)

loc_25314:
	move.w	#$e,d4

loc_25318:
	lea.l	keeper_land_ball_frames,a2
	move.w	pl_heading(a5),d3
	move.w	d3,d5
	lsl.w	#$1,d3
	add.w	d5,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$22c,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_25382(pc,d0.w),d1
	move.w	vectors_25382_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	lea.l	keeper_land_ball_heights,a2
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for keeper_land_ball_draw
vectors_25382:
	dc.w	$0000

; The y half
vectors_25382_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Low dive, 20 steps
keeper_dive_low_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_253c0
	addi.w	#$aa,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_253c4
	move.w	#$ffff,pl_frame(a5)

loc_253c0:
	move.w	#$13,d4

loc_253c4:
	lea.l	keeper_dive_frames,a2
	move.w	#$25c,d3
	cmpi.w	#$4,pl_heading(a5)
	bge.w	loc_253dc
	addi.w	#$4,d3

loc_253dc:
	move.w	pl_heading(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_253f4
	addi.w	#$8,d3

loc_253f4:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	lea.l	keeper_dive_low_heights,a2
	add.w	(a2,d4.w),d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Low dive with the ball
keeper_dive_low_ball_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_2546a
	addi.w	#$aa,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_2546e
	move.w	#$ffff,pl_frame(a5)

loc_2546a:
	move.w	#$13,d4

loc_2546e:
	lea.l	keeper_dive_frames,a2
	move.w	#$26c,d3
	cmpi.w	#$4,pl_heading(a5)
	bge.w	loc_25486
	addi.w	#$4,d3

loc_25486:
	move.w	pl_heading(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_2549e
	addi.w	#$8,d3

loc_2549e:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	lea.l	keeper_dive_low_heights,a2
	add.w	(a2,d4.w),d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; High dive
keeper_dive_high_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_25514
	addi.w	#$aa,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_25518
	move.w	#$ffff,pl_frame(a5)

loc_25514:
	move.w	#$13,d4

loc_25518:
	lea.l	keeper_dive_frames,a2
	move.w	#$25c,d3
	cmpi.w	#$4,pl_heading(a5)
	bge.w	loc_25530
	addi.w	#$4,d3

loc_25530:
	move.w	pl_heading(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_25548
	addi.w	#$8,d3

loc_25548:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	keeper_dive_high_heights,a2
	add.w	(a2,d4.w),d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; High dive with the ball
keeper_dive_high_ball_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_255be
	addi.w	#$aa,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$14,d4
	blt.w	loc_255c2
	move.w	#$ffff,pl_frame(a5)

loc_255be:
	move.w	#$13,d4

loc_255c2:
	lea.l	keeper_dive_frames,a2
	move.w	#$26c,d3
	cmpi.w	#$4,pl_heading(a5)
	bge.w	loc_255da
	addi.w	#$4,d3

loc_255da:
	move.w	pl_heading(a5),d0
	subi.w	#$2,d0
	andi.w	#$7,d0
	cmpi.w	#$4,d0
	bge.w	loc_255f2
	addi.w	#$8,d3

loc_255f2:
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	cmpi.w	#$4,pl_heading(a5)
	blt.w	loc_2560e
	move.w	pl_speed(a5),d1
	muls.w	#$fc18,d1
	bra.w	loc_25616

loc_2560e:
	move.w	pl_speed(a5),d1
	muls.w	#$3e8,d1

loc_25616:
	add.l	d1,pl_x(a5)
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$b,d1
	lea.l	keeper_dive_high_heights,a2
	add.w	(a2,d4.w),d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Throwing out
keeper_throw_draw:
	move.w	pl_frame(a5),d0
	bmi.w	loc_25690
	addi.w	#$64,d0
	move.w	d0,pl_frame(a5)
	moveq	#0,d3
	move.b	pl_frame(a5),d3
	cmpi.w	#$3,d3
	blt.w	loc_25694
	move.w	#$ffff,pl_frame(a5)

loc_25690:
	move.w	#$2,d3

loc_25694:
	move.w	pl_heading(a5),d4
	lsl.w	#$1,d4
	add.w	pl_heading(a5),d4
	add.w	d4,d3
	addi.w	#$244,d3
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; The scorer jumps
player_celebrate_draw:
	move.w	pl_frame(a5),d4
	bmi.w	loc_2570a
	addi.w	#$80,pl_frame(a5)
	lsr.w	#$8,d4
	cmpi.w	#$16,d4
	blt.w	loc_2570e
	move.w	#$ffff,pl_frame(a5)

loc_2570a:
	move.w	#$15,d4

loc_2570e:
	lea.l	header_frames,a2
	move.w	pl_heading(a5),d3
	lsr.w	#$1,d3
	lsl.w	#$2,d3
	lsl.w	#$1,d4
	add.w	(a2,d4.w),d3
	addi.w	#$fc,d3
	add.w	kit_frame_offset,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_2577c(pc,d0.w),d1
	move.w	vectors_2577c_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	lea.l	header_heights,a2
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	add.w	(a2,d4.w),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	lea.l	pl_blit(a5),a3
	jsr	player_draw_xor
	rts

; Copy of direction_vectors for player_celebrate_draw
vectors_2577c:
	dc.w	$0000

; The y half
vectors_2577c_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Counts the running steps like player_run_draw but only erases him: makes a booked player flash
player_flash_off:
	lea.l	run_frames,a2
	move.w	pl_frame(a5),d0
	move.w	pl_speed(a5),d1
	bne.w	loc_257b2
	clr.w	pl_frame(a5)

loc_257b2:
	lsl.w	#$1,d1
	add.w	d1,d0
	move.w	d0,pl_frame(a5)
	moveq	#0,d1
	move.b	pl_frame(a5),d1
	cmpi.w	#$26,d1
	blt.w	loc_257d4
	subi.w	#$2600,d0
	move.w	d0,pl_frame(a5)
	move.b	pl_frame(a5),d1

loc_257d4:
	lsl.w	#$1,d1
	move.w	(a2,d1.w),d3
	move.w	pl_heading(a5),d4
	lsl.w	#$3,d4
	add.w	d4,d3
	add.w	kit_frame_offset,d3
	move.w	pl_heading(a5),d0
	lsl.w	#$2,d0
	move.w	vectors_25816(pc,d0.w),d1
	move.w	vectors_25816_y(pc,d0.w),d2
	muls.w	pl_speed(a5),d1
	muls.w	pl_speed(a5),d2
	add.l	d1,pl_x(a5)
	add.l	d2,pl_y(a5)
	lea.l	pl_blit(a5),a3
	jsr	xor_erase
	clr.l	pl_blit(a5)
	rts

; Copy of direction_vectors for player_flash_off
vectors_25816:
	dc.w	$0000

; The y half
vectors_25816_y:
	dc.w	$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3,$0000
	dc.w	$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d,$0000

; Runs A5 for the ball, wherever and with whomever it is, and takes it if he can
chase_ball:
	move.w	pl_skill_speed(a5),pl_speed(a5)
	movea.l	#$0,a4
	tst.l	tm_owner(a0)
	bne.w	loc_258f6
	tst.l	tm_owner(a1)
	bne.w	loc_25874
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	loc_258c8
	clr.w	pl_speed(a5)
	cmpi.w	#$c,ball_z
	bgt.w	loc_258c8
	bra.w	win_loose_ball

loc_25874:
	movea.l	tm_owner(a1),a4
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmpi.l	#$90,d0
	bgt.w	loc_25896
	jmp	contest_ball

loc_25896:
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	loc_258c8
	clr.w	pl_speed(a5)
	cmpi.w	#$c,ball_z
	bgt.w	loc_258c8
	cmpi.l	#$40,pl_ball_distance(a4)
	blt.w	loc_258c8
	move.w	#$a,pl_no_touch(a4)
	bra.w	win_loose_ball

loc_258c8:
	cmpa.l	tm_second_nearest(a0),a5
	bne.w	loc_258f0
	movea.l	tm_nearest(a0),a4
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmpi.l	#$2710,d0
	bgt.w	loc_258f0
	clr.w	pl_speed(a5)

loc_258f0:
	jmp	run_at_ball

loc_258f6:
	movea.l	tm_owner(a0),a4
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmpi.l	#$9c4,d0
	bgt.w	loc_25918
	clr.w	pl_speed(a5)
	rts

loc_25918:
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	loc_2593c
	cmpi.w	#$c,ball_z
	bgt.w	loc_2593c
	move.w	#$14,pl_no_touch(a4)
	jmp	win_loose_ball

loc_2593c:
	jmp	run_at_ball

; Nobody's ball is at his feet: he is the owner
win_loose_ball:
	move.l	a5,tm_owner(a0)
	move.w	#$a,pl_hold(a5)
	clr.l	tm_owner(a1)
	jsr	note_ball_owner
	rts

; two players meet: the angle between them picks one of six outcomes from contest_table
contest_ball:
	tst.w	foul_flag
	beq.w	loc_25964
	rts

loc_25964:
	tst.w	pl_number(a4)
	beq.w	contest_nothing
	tst.w	pl_speed(a4)
	beq.w	take_from_standing
	tst.w	pl_speed(a5)
	beq.w	contest_nothing
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	direction_to
	move.w	pl_heading(a4),d2
	move.w	pl_heading(a5),d3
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

; The six outcomes, called through animation_actions
contest_nothing:
	rts

; The one nearer the ball
contest_nearest:
	move.l	pl_ball_distance(a4),d0
	cmp.l	pl_ball_distance(a5),d0
	bgt.w	contest_won
	bra.w	contest_lost

; The opponent loses the ball and is held for 10 frames
contest_win:
	clr.l	tm_owner(a1)
	move.w	#$a,pl_no_touch(a4)
	move.w	#$1e,pl_state(a4)
	rts

; A5 is held for 10 frames
contest_bounce:
	move.w	#$a,pl_no_touch(a5)
	move.w	#$1e,pl_state(a5)
	rts

; A5 has to turn
contest_turn_left:
	subi.w	#$1,pl_heading(a5)
	andi.w	#$7,pl_heading(a5)
	rts

; A5 has to turn
contest_turn_right:
	addi.w	#$1,pl_heading(a5)
	andi.w	#$7,pl_heading(a5)
	rts

; Takes the ball from A4
take_from_standing:
	move.l	a5,tm_owner(a0)
	clr.l	tm_owner(a1)
	move.w	#$64,pl_hold(a5)
	rts

; Takes the ball from A4, who falls and may lose some speed for a while, but never below 60
contest_won:
	clr.l	tm_owner(a1)
	move.l	a5,tm_owner(a0)
	move.w	#$64,pl_hold(a5)
	move.w	#$a,pl_no_touch(a4)
	move.w	#$1e,pl_state(a4)
	clr.w	pl_speed(a5)
	move.w	#$e,pl_state(a4)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$14,d0
	swap	d0
	addi.w	#$14,d0
	asl.w	#$8,d0
	move.w	d0,pl_timer(a4)
	clr.l	tm_owner(a1)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$3c,d0
	swap	d0
	move.w	pl_skill_speed(a4),d1
	subi.w	#$3c,d1
	cmp.w	d1,d0
	bgt.w	loc_25a92
	sub.w	d0,pl_skill_speed(a4)
	add.w	d0,pl_speed_lost(a4)

loc_25a92:
	clr.w	pl_frame(a4)
	rts

; A4 keeps the ball or gets it, A5 is held
contest_lost:
	clr.l	tm_owner(a0)
	move.l	a4,tm_owner(a1)
	move.w	#$64,pl_hold(a4)
	move.w	#$a,pl_no_touch(a5)
	move.w	#$1e,pl_state(a5)
	clr.w	pl_speed(a5)
	rts

; Records place, teams and players; the victim falls and may be hurt, see player_injure
foul_given:
	tst.w	foul_flag
	bne.w	loc_25b2e
	move.w	#$1,foul_flag
	move.w	pl_x(a4),foul_x
	move.w	pl_y(a4),foul_y
	move.l	a0,fouling_team
	move.l	a1,fouled_team
	move.l	a4,camera_target
	move.l	a4,fouled_player
	move.l	a5,fouling_player
	move.w	#$e,pl_state(a4)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$14,d0
	swap	d0
	addi.w	#$14,d0
	asl.w	#$8,d0
	move.w	d0,pl_timer(a4)
	jsr	player_injure
	clr.w	pl_frame(a4)
	clr.l	tm_owner(a1)

loc_25b2e:
	rts

; a tackle that touched the ball first is never a foul; otherwise the referee gives it with his own percentage
foul_check:
	tst.w	pl_target_x(a5)
	bne.w	loc_25b64
	cmpi.w	#$50,pl_speed(a5)
	blt.w	loc_25b64
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmp.w	referee_foul_chance,d0
	blt.w	foul_given

loc_25b64:
	move.w	#$e,pl_state(a4)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$14,d0
	swap	d0
	addi.w	#$14,d0
	asl.w	#$8,d0
	move.w	d0,pl_timer(a4)
	clr.l	tm_owner(a1)
	jsr	player_injure
	clr.w	pl_frame(a4)
	rts

; New: 26% chance that A4 loses speed for good, size from injury_table, and up to 59 more that he wins back. Never below 60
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
	move.w	pl_skill_speed(a4),d1
	subi.w	#$3c,d1
	cmp.w	d1,d0
	bgt.w	loc_25c08
	sub.w	d0,pl_skill_speed(a4)

loc_25c08:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$3c,d0
	swap	d0
	move.w	pl_skill_speed(a4),d1
	subi.w	#$3c,d1
	cmp.w	d1,d0
	bgt.w	loc_25c36
	sub.w	d0,pl_skill_speed(a4)
	add.w	d0,pl_speed_lost(a4)

loc_25c36:
	rts

; Adds up the skills of the ten outfield players of a team at A2, for match_simulate. A3 = result
team_strength:
	move.w	#$a,d7
	clr.w	st_speed(a3)
	clr.w	st_accuracy(a3)
	clr.w	st_stamina(a3)
	clr.w	st_aggression(a3)
	move.w	pl_skill_speed(a2),d0
	mulu.w	#$b,d0
	move.w	d0,st_keeper(a3)
	subq.w	#$1,d7
	adda.l	#pl_sizeof,a2

loc_25c60:
	move.w	pl_skill_speed(a2),d0
	add.w	d0,st_speed(a3)
	move.w	pl_skill_accuracy(a2),d0
	add.w	d0,st_accuracy(a3)
	move.w	pl_skill_stamina(a2),d0
	add.w	d0,st_stamina(a3)
	move.w	pl_skill_aggression(a2),d0
	add.w	d0,st_aggression(a3)
	adda.l	#pl_sizeof,a2
	dbra	d7,loc_25c60
	tst.w	st_speed(a3)
	bgt.w	loc_25c98
	move.w	#$1,st_speed(a3)

loc_25c98:
	tst.w	st_accuracy(a3)
	bgt.w	loc_25ca6
	move.w	#$1,st_accuracy(a3)

loc_25ca6:
	tst.w	st_stamina(a3)
	bgt.w	loc_25cb4
	move.w	#$1,st_stamina(a3)

loc_25cb4:
	tst.w	st_aggression(a3)
	bgt.w	loc_25cc2
	move.w	#$1,st_aggression(a3)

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
	move.w	st_speed(a0),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	st_keeper(a1),d2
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
	move.w	st_speed(a0),d0
	ext.l	d0
	divu.w	#$a,d0
	sub.w	d0,st_speed(a0)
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
	move.w	st_speed(a1),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	st_keeper(a0),d2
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
	move.w	st_speed(a1),d0
	ext.l	d0
	divu.w	#$a,d0
	sub.w	d0,st_speed(a1)
	addi.w	#$1,simulated_red_cards
	bra.w	loc_25e96

loc_25e96:
	dbra	d7,loc_25d34
	jsr	draw_card_totals
	move.w	simulated_score_a,d0
	move.w	simulated_score_b,d1
	rts

; A number from speed + stamina of one side minus one of the other: positive = A0's side wins
roll_midfield:
	move.w	st_speed(a0),d2
	add.w	st_stamina(a0),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	st_speed(a1),d2
	add.w	st_stamina(a1),d2
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d2,d1
	swap	d1
	sub.w	d1,d0
	rts

; The same with aggression
roll_aggression:
	move.w	st_aggression(a0),d2
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	d2,d0
	swap	d0
	move.w	st_aggression(a1),d2
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	d2,d1
	swap	d1
	sub.w	d1,d0
	rts

; One step: D0 = 1 or -1 if a side wins both midfield rolls, 2 or -2 if it wins both on aggression, else 0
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

; Prints the result to the Atari ST's printer: does nothing on the Amiga
draw_card_totals:
	move.w	#$300,print_style
	lea.l	team_a,a0
	lea.l	tm_name(a0),a4
	jsr	print_string
	move.w	simulated_score_a,d0
	jsr	print_number
	move.w	#$20,d0
	jsr	print_char
	lea.l	team_b,a0
	lea.l	tm_name(a0),a4
	jsr	print_string
	move.w	simulated_score_b,d0
	jsr	print_number
	lea.l	text_card_letters,a4
	jsr	print_string
	bra.w	loc_25fe2

; Text for draw_card_totals
text_card_letters:
	dc.b	'red cards: ',0

loc_25fe2:
	move.w	simulated_red_cards,d0
	jsr	print_number
	move.w	#$d,d0
	jsr	print_char
	rts
	dc.w	$0000
