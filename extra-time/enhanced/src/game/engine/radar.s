; radar.s - radar

radar_init:
	move.w	#$18,radar_x
	move.w	#$1c,radar_y
	move.w	#$10,radar_scale
	jsr	radar_outline
	move.w	#$1,radar_state
	move.w	#$ffff,radar_ball_x
	move.w	#$0,radar_turn
	rts

; Draws or removes (XOR) the lines of the pitch
radar_outline:
	lea.l	radar_lines,a5

loc_22cce:
	move.w	(a5)+,d0
	bmi.w	loc_22ce6
	move.w	d0,d0
	move.w	(a5)+,d1
	move.w	(a5)+,d3
	move.w	#$5,d2
	jsr	radar_hline
	bra.s	loc_22cce

loc_22ce6:
	move.w	(a5)+,d0
	bmi.w	loc_22cfe
	move.w	d0,d0
	move.w	(a5)+,d1
	move.w	(a5)+,d3
	move.w	#$5,d2
	jsr	radar_vline
	bra.s	loc_22ce6

loc_22cfe:
	rts

; Moves the radar to D0, D1 with scale D2, if it is on
radar_place:
	movem.l	d0-d7/a0-a6,-(a7)
	tst.w	radar_state
	ble.w	loc_22d30
	movem.w	d0-d2,-(a7)
	jsr	radar_outline(pc)
	movem.w	(a7)+,d0-d2
	move.w	d0,radar_x
	move.w	d1,radar_y
	move.w	d2,radar_scale
	jsr	radar_outline(pc)

loc_22d30:
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Turns the radar on if it is off
radar_on:
	movem.l	d0-d7/a0-a6,-(a7)
	tst.w	radar_state
	bne.w	loc_22d48
	jsr	radar_init(pc)

loc_22d48:
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Turns it off. radar_state goes to -22: each player still has to remove his dot
radar_off:
	movem.l	d0-d7/a0-a6,-(a7)
	tst.w	radar_state
	ble.w	loc_22d7e
	move.w	#$ffea,radar_state
	jsr	radar_outline(pc)
	move.w	radar_ball_x,d0
	move.w	radar_ball_y,d1
	move.w	#$7,d2
	jsr	radar_dot

loc_22d7e:
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; A line across. Pitch coordinates D0, D1 to D3
radar_hline:
	ext.l	d0
	ext.l	d1
	ext.l	d3
	divs.w	radar_scale,d0
	divs.w	radar_scale,d1
	divs.w	radar_scale,d3
	sub.w	d0,d3
	add.w	radar_x,d0
	add.w	radar_y,d1
	jsr	radar_pixels_across
	rts

; A line down. Pitch coordinates D0, D1 to D3
radar_vline:
	ext.l	d0
	ext.l	d1
	ext.l	d3
	divs.w	radar_scale,d0
	divs.w	radar_scale,d1
	divs.w	radar_scale,d3
	sub.w	d1,d3
	add.w	radar_x,d0
	add.w	radar_y,d1
	jsr	radar_pixels_down
	rts

; Flips a dot two pixels wide at D0, D1 in the planes set in D2
radar_dot:
	tst.w	d0
	blt.w	loc_22e34
	cmpi.w	#$140,d0
	bge.w	loc_22e34
	tst.w	d1
	blt.w	loc_22e34
	cmpi.w	#$e0,d1
	bge.w	loc_22e34
	mulu.w	#$7e,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	players_layer,a2
	adda.l	d1,a2
	swap	d0
	move.w	#$c000,d1
	lsr.w	d0,d1
	tst.w	d2
	beq.w	loc_22e34
	move.l	#$2a,d0

loc_22e26:
	lsr.b	#$1,d2
	bcc.w	loc_22e2e
	eor.w	d1,(a2)

loc_22e2e:
	adda.l	d0,a2
	tst.b	d2
	bne.s	loc_22e26

loc_22e34:
	rts

; Flips one pixel
radar_pixel:
	tst.w	d0
	blt.w	loc_22e8a
	cmpi.w	#$140,d0
	bge.w	loc_22e8a
	tst.w	d1
	blt.w	loc_22e8a
	cmpi.w	#$e0,d1
	bge.w	loc_22e8a
	mulu.w	#$7e,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	players_layer,a2
	adda.l	d1,a2
	swap	d0
	move.w	#$8000,d1
	lsr.w	d0,d1
	tst.w	d2
	beq.w	loc_22e8a
	move.l	#$2a,d0

loc_22e7c:
	lsr.b	#$1,d2
	bcc.w	loc_22e84
	eor.w	d1,(a2)

loc_22e84:
	adda.l	d0,a2
	tst.b	d2
	bne.s	loc_22e7c

loc_22e8a:
	rts

; D3 pixels across
radar_pixels_across:
	movem.w	d0-d4,-(a7)
	subq.w	#$1,d3

loc_22e92:
	movem.w	d0-d2,-(a7)
	jsr	radar_pixel(pc)
	movem.w	(a7)+,d0-d2
	addi.w	#$1,d0
	dbra	d3,loc_22e92
	movem.w	(a7)+,d0-d4
	rts

; D3 pixels down
radar_pixels_down:
	movem.w	d0-d4,-(a7)
	subq.w	#$1,d3

loc_22eb2:
	movem.w	d0-d2,-(a7)
	jsr	radar_pixel(pc)
	movem.w	(a7)+,d0-d2
	addi.w	#$1,d1
	dbra	d3,loc_22eb2
	movem.w	(a7)+,d0-d4
	rts

; moves only one player in 7, so each dot moves every 7 frames
radar_player:
	tst.w	radar_state
	beq.w	loc_22f54
	subi.w	#$1,radar_turn
	blt.w	loc_22ee4
	rts

loc_22ee4:
	move.w	#$6,radar_turn
	tst.w	pl_state(a5)
	beq.w	loc_22f54
	move.w	pl_radar_x(a5),d4
	move.w	pl_radar_y(a5),d5
	tst.w	radar_state
	bpl.w	loc_22f18
	addi.w	#$1,radar_state
	move.w	#$ffff,pl_radar_x(a5)
	bra.w	loc_22f4a

loc_22f18:
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	ext.l	d0
	ext.l	d1
	divs.w	radar_scale,d0
	divs.w	radar_scale,d1
	add.w	radar_x,d0
	add.w	radar_y,d1
	move.w	d0,pl_radar_x(a5)
	move.w	d1,pl_radar_y(a5)
	move.w	d6,d2
	jsr	radar_dot(pc)

loc_22f4a:
	move.w	d4,d0
	move.w	d5,d1
	move.w	d6,d2
	jsr	radar_dot(pc)

loc_22f54:
	rts

; Moves the ball's dot, every frame
radar_ball:
	tst.w	radar_state
	ble.w	loc_22fb4
	move.w	radar_ball_x,d4
	move.w	radar_ball_y,d5
	move.w	ball_x,d0
	move.w	ball_y,d1
	ext.l	d0
	ext.l	d1
	divs.w	radar_scale,d0
	divs.w	radar_scale,d1
	add.w	radar_x,d0
	add.w	radar_y,d1
	move.w	d0,radar_ball_x
	move.w	d1,radar_ball_y
	move.w	#$7,d2
	jsr	radar_dot(pc)
	move.w	d4,d0
	move.w	d5,d1
	move.w	#$7,d2
	jsr	radar_dot(pc)

loc_22fb4:
	rts
	dc.w	$0000
