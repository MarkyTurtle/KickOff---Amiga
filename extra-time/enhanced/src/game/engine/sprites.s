; sprites.s - XOR player and ball drawing, sprite sheet loading

ball_draw_xor:
	cmpi.w	#$14f,d0
	bcc.w	loc_1df04
	cmpi.w	#$ef,d1
	bcc.w	loc_1df04
	movem.l	d0-d2/a0-a1/a3,-(a7)
	ext.l	d3
	lsl.w	#$1,d3
	movea.l	frame_offsets,a0
	move.w	(a0,d3.w),d3
	movea.l	player_sheets,a1
	adda.l	d3,a1
	jmp	xor_blit

loc_1df04:
	clr.l	(a3)
	rts

; D0,D1 = screen x,y  D3 = frame  A3 = blit record. Waits while the beam is within 24 lines above the object, erases the old image, draws the new
player_draw_xor:
	cmpi.w	#$14f,d0
	bcc.w	loc_1df5c
	cmpi.w	#$ef,d1
	bcc.w	loc_1df5c
	movem.l	d0-d2/a0-a1/a3,-(a7)
	lea.l	$dff000.l,a1

loc_1df22:
	movep.w	$4(a1),d2
	andi.w	#$1ff,d2
	subi.w	#$14,d2
	sub.w	d1,d2
	bmi.w	loc_1df3a
	cmpi.w	#$18,d2
	blt.s	loc_1df22

loc_1df3a:
	jsr	xor_erase
	ext.l	d3
	lsl.w	#$1,d3
	movea.l	frame_offsets,a0
	move.w	(a0,d3.w),d3
	movea.l	player_sheets,a1
	adda.l	d3,a1
	jmp	xor_blit

loc_1df5c:
	jsr	xor_erase
	clr.l	(a3)
	rts
	cmpi.w	#$14f,d0
	bcc.w	loc_1dff2
	cmpi.w	#$ef,d1
	bcc.w	loc_1dff2
	movem.l	d0-d2/a0-a1/a3,-(a7)

; A->D XOR C (minterm $5A), 48 lines x 2 words = 16 lines x 3 interleaved planes, 42-byte rows. Record keeps dest/source/shift for the erase
xor_blit:
	mulu.w	#$7e,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	players_layer,a0
	adda.l	d1,a0
	swap	d0
	move.l	a0,(a3)
	move.l	a1,$4(a3)
	move.w	d0,$8(a3)
	lea.l	$dff000.l,a3
	move.l	a0,$54(a3)
	move.l	a0,$48(a3)
	move.l	a1,$50(a3)
	move.w	#$26,$66(a3)
	move.w	#$26,$60(a3)
	move.w	#$24,$64(a3)
	clr.w	$46(a3)
	move.w	#$ffff,$44(a3)
	ror.w	#$4,d0
	ori.w	#$b5a,d0
	move.w	d0,$40(a3)
	clr.w	$42(a3)
	move.w	#$c02,$58(a3)
	move.w	#$8400,$96(a3)

	tst.b	$2(a3)					; the busy flag can lag BLTSIZE: read once and ignore
loc_1dfe4:
	btst	#$e,$2(a3)
	bne.s	loc_1dfe4
	movem.l	(a7)+,d0-d2/a0-a1/a3
	rts

loc_1dff2:
	clr.l	(a3)
	rts

; repeats the recorded blit: a second XOR restores the background
xor_erase:
	tst.l	(a3)
	beq.w	loc_1e05e
	movem.l	d0/a0-a1/a3,-(a7)
	movea.l	(a3),a0
	movea.l	$4(a3),a1
	move.w	$8(a3),d0
	lea.l	$dff000.l,a3
	move.l	a0,$54(a3)
	move.l	a0,$48(a3)
	move.l	a1,$50(a3)
	move.w	#$26,$66(a3)
	move.w	#$26,$60(a3)
	move.w	#$24,$64(a3)
	clr.w	$46(a3)
	move.w	#$ffff,$44(a3)
	ror.w	#$4,d0
	ori.w	#$b5a,d0
	move.w	d0,$40(a3)
	clr.w	$42(a3)
	move.w	#$c02,$58(a3)
	move.w	#$8400,$96(a3)

	tst.b	$2(a3)					; the busy flag can lag BLTSIZE: read once and ignore
loc_1e052:
	btst	#$e,$2(a3)
	bne.s	loc_1e052
	movem.l	(a7)+,d0/a0-a1/a3

loc_1e05e:
	rts
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	#$19,d0

loc_1e068:
	jsr	wait_vblank
	dbra	d0,loc_1e068
	movem.l	(a7)+,d0-d7/a0-a6
	rts

load_player_sheets:
	move.l	a5,player_sheets
	lea.l	file_player_sheet1,a2
	move.l	a2,d1
	movea.l	a5,a4
	adda.l	#$7918,a4
	move.l	a4,d2
	jsr	load_file
	movea.l	a4,a2
	lea.l	player_palette,a3
	move.w	#$7,d3
	jsr	iff_palette
	move.l	#$7800,d3
	movea.l	a5,a3
	adda.l	#$100,a4
	jsr	iff_unpack
	movea.l	a3,a5
	lea.l	file_player_sheet2,a2
	move.l	a2,d1
	movea.l	a5,a4
	adda.l	#$7918,a4
	move.l	a4,d2
	jsr	load_file
	movea.l	a4,a2
	lea.l	player_palette,a3
	move.w	#$7,d3
	jsr	iff_palette
	move.l	#$7800,d3
	movea.l	a5,a3
	adda.l	#$100,a4
	jsr	iff_unpack
	movea.l	a3,a5
	rts

loc_1e15c:
	jmp	fatal_exit
	dc.w	$0000
