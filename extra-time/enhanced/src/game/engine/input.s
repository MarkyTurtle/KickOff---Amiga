; input.s - corner selector, joysticks

load_corner_selector:
	move.w	#$ffff,joystick2
	move.w	#$ffff,joystick1
	clr.w	joystick2_fire
	clr.w	joystick1_fire
	move.l	a5,corner_picture_left
	lea.l	file_cornsel1,a2
	move.l	a2,d1
	movea.l	a5,a4
	adda.l	#$177a,a4
	move.l	a4,d2
	jsr	load_file
	movea.l	a5,a3
	adda.l	#$9c,a4
	move.l	#$d7f,d3
	jsr	iff_unpack
	movea.l	a3,a5
	move.l	a5,corner_picture_right
	lea.l	file_cornsel2,a2
	move.l	a2,d1
	movea.l	a5,a4
	adda.l	#$177a,a4
	move.l	a4,d2
	jsr	load_file
	movea.l	a5,a3
	adda.l	#$9c,a4
	move.l	#$d7f,d3
	jsr	iff_unpack
	movea.l	a3,a5
	rts

; both ports to direction 0-7 or -1, and fire flag
joystick_read:
	movem.l	d0-d1/a2,-(a7)
	lea.l	custom.l,a2
	move.w	joy0dat(a2),d0
	andi.w	#$303,d0
	move.w	d0,d1
	lsr.w	#$6,d1
	or.b	d0,d1
	move.b	joystick_directions(pc,d1.w),d0
	ext.w	d0
	move.w	d0,joystick2
	btst	#$6,(ciaa_pra).l
	seq.b	d0
	ext.w	d0
	move.w	d0,joystick2_fire
	bmi.w	loc_230da
	clr.w	joystick2_fire_used

loc_230da:
	move.w	joy1dat(a2),d0
	andi.w	#$303,d0
	move.w	d0,d1
	lsr.w	#$6,d1
	or.b	d0,d1
	move.b	joystick_directions(pc,d1.w),d0
	ext.w	d0
	move.w	d0,joystick1
	btst	#$7,(ciaa_pra).l
	seq.b	d0
	ext.w	d0
	move.w	d0,joystick1_fire
	bmi.w	loc_23110
	clr.w	joystick1_fire_used

loc_23110:
	movem.l	(a7)+,d0-d1/a2
	rts

; Port bits (right, left, down, up differences) to direction 0-7. -1 = none, or impossible
joystick_directions:
	dc.w	$ff04,$0302,$00ff,$ff01,$07ff,$ffff,$0605,$ffff

; Draws or removes (XOR) picture A5, 96 x 96, at D0, D1 in the players layer
corner_selector_draw:
	movem.l	d0-d7/a0-a6,-(a7)
	mulu.w	#$7e,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	players_layer,a0
	adda.l	d1,a0
	swap	d0
	move.w	#$11f,d0

loc_23146:
	move.w	#$5,d1

loc_2314a:
	move.w	(a5)+,d2
	eor.w	d2,(a0)+
	dbra	d1,loc_2314a
	adda.l	#$1e,a0
	dbra	d0,loc_23146
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Shows the nine corner types and lets the joystick at A2 choose. The game waits meanwhile
corner_selector_run:
	movem.l	d1-d7/a0-a6,-(a7)
	movea.l	corner_picture_left,a5
	move.w	#$20,corner_picture_x
	move.w	#$550,corner_picture_y
	cmpi.w	#$1c8,ball_x
	blt.w	loc_231ae
	move.w	#$390,corner_picture_x
	cmpi.w	#$2b8,ball_y
	bgt.w	loc_231cc
	movea.l	corner_picture_right,a5
	move.w	#$20,corner_picture_y
	bra.w	loc_231cc

loc_231ae:
	cmpi.w	#$2b8,ball_y
	blt.w	loc_231c4
	movea.l	corner_picture_right,a5
	bra.w	loc_231cc

loc_231c4:
	move.w	#$20,corner_picture_y

loc_231cc:
	move.w	draw_offset_x,d0
	sub.w	d0,corner_picture_x
	move.w	draw_offset_y,d0
	sub.w	d0,corner_picture_y
	subi.w	#$30,corner_picture_x
	subi.w	#$30,corner_picture_y
	andi.w	#$fff0,corner_picture_x
	andi.w	#$fff0,corner_picture_y
	move.w	corner_picture_x,d0
