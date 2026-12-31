; scroll.s - scrolling, tiles, display set-up, camera

; waits for line 268 ($10C), moves the view by D0,D1 (16.16), draws the tile column/row that came into view, patches the copper list
scroll_sync:
	cmpi.b	#$c,(custom+vhposr).l
	bne.s	scroll_sync
	cmpi.b	#$1,(custom+vposr+1).l
	bne.s	scroll_sync
	move.w	view_x,d2
	move.w	view_y,d3
	add.l	d0,view_x
	bpl.w	loc_1e7f2
	clr.l	view_x
	bra.w	loc_1e814

loc_1e7f2:
	move.w	pitch_width,d7
	lsl.w	#$4,d7
	subi.w	#$140,d7
	cmp.w	view_x,d7
	bgt.w	loc_1e814
	subq.w	#$1,d7
	swap	d7
	clr.w	d7
	move.l	d7,view_x

loc_1e814:
	move.l	view_y,d7
	add.l	d1,d7
	bpl.w	loc_1e826
	clr.l	d7
	bra.w	loc_1e844

loc_1e826:
	move.w	pitch_height,d6
	lsl.w	#$4,d6
	subi.w	#$e0,d6
	swap	d6
	clr.w	d6
	cmp.l	d6,d7
	blt.w	loc_1e844
	subi.l	#$10000,d6
	move.l	d6,d7

loc_1e844:
	move.w	view_x,d4
	move.l	d7,d5
	swap	d5
	andi.w	#$fff0,d2
	andi.w	#$fff0,d3
	andi.w	#$fff0,d4
	andi.w	#$fff0,d5
	cmp.w	d2,d4
	beq.w	scroll_rows
	blt.w	scroll_new_left
	move.l	#$2a,d6
	move.w	view_x,d2
	move.w	view_y,d4
	asr.w	#$4,d2
	asr.w	#$4,d4
	addi.w	#$14,d2
	jsr	draw_tile_column
	addq.l	#$2,pitch_buffer_view
	addq.l	#$2,pitch_buffer_left
	addq.l	#$2,pitch_buffer
	move.l	pitch_buffer_left,d4
	move.w	d4,copper_wrap_p1_low
	swap	d4
	move.w	d4,copper_wrap_p1_high
	swap	d4
	addi.l	#$2a,d4
	move.w	d4,copper_wrap_p2_low
	swap	d4
	move.w	d4,copper_wrap_p2_high
	swap	d4
	addi.l	#$2a,d4
	move.w	d4,copper_wrap_p3_low
	swap	d4
	move.w	d4,copper_wrap_p3_high
	bra.w	scroll_rows

; The view moved left into a new column: moves the buffer back 2 bytes and draws the column
scroll_new_left:
	subq.l	#$2,pitch_buffer_view
	subq.l	#$2,pitch_buffer_left
	subq.l	#$2,pitch_buffer
	move.w	view_x,d2
	move.w	view_y,d4
	asr.w	#$4,d2
	asr.w	#$4,d4
	moveq	#0,d6
	jsr	draw_tile_column
	move.l	pitch_buffer_left,d4
	move.w	d4,copper_wrap_p1_low
	swap	d4
	move.w	d4,copper_wrap_p1_high
	swap	d4
	addi.l	#$2a,d4
	move.w	d4,copper_wrap_p2_low
	swap	d4
	move.w	d4,copper_wrap_p2_high
	swap	d4
	addi.l	#$2a,d4
	move.w	d4,copper_wrap_p3_low
	swap	d4
	move.w	d4,copper_wrap_p3_high

; Has the view moved into a new row? Down: draws the new row at the bottom
scroll_rows:
	move.l	d7,view_y
	cmp.w	d3,d5
	beq.w	scroll_fine
	blt.w	scroll_new_top
	move.w	view_x,d2
	move.w	view_y,d4
	asr.w	#$4,d2
	asr.w	#$4,d4
	addi.w	#$e,d4
	jsr	draw_tile_row
	addi.l	#$7e0,pitch_buffer_view
	movea.l	pitch_buffer,a1
	adda.l	#$7620,a1
	cmpa.l	pitch_buffer_view,a1
	bgt.w	loc_1e99c
	subi.l	#$7620,pitch_buffer_view

loc_1e99c:
	bra.w	scroll_fine

; Up: draws the new row at the top
scroll_new_top:
	subi.l	#$7e0,pitch_buffer_view
	movea.l	pitch_buffer,a1
	cmpa.l	pitch_buffer_view,a1
	ble.w	loc_1e9c4
	addi.l	#$7620,pitch_buffer_view

loc_1e9c4:
	move.w	view_x,d2
	move.w	view_y,d4
	asr.w	#$4,d2
	asr.w	#$4,d4
	jsr	draw_tile_row

; Puts the address, the fine scroll and the place of the wrap into the copper list
scroll_fine:
	move.w	view_x,d2
	andi.w	#$f,d2
	move.w	#$f,d4
	sub.w	d2,d4
	move.w	d4,copper_scroll
	move.w	view_y,d3
	andi.w	#$f,d3
	mulu.w	#$7e,d3
	add.l	pitch_buffer_view,d3
	move.w	d3,copper_pitch_p1_low
	swap	d3
	move.w	d3,copper_pitch_p1_high
	swap	d3
	addi.l	#$2a,d3
	move.w	d3,copper_pitch_p2_low
	swap	d3
	move.w	d3,copper_pitch_p2_high
	swap	d3
	addi.l	#$2a,d3
	move.w	d3,copper_pitch_p3_low
	swap	d3
	move.w	d3,copper_pitch_p3_high
	move.w	view_y,d3
	ext.l	d3
	divu.w	#$f0,d3
	swap	d3
	move.w	#$f0,d2
	sub.w	d3,d2
	addi.w	#$2c,d2
	cmpi.w	#$10c,d2
	bge.w	loc_1eada
	cmpi.w	#$100,d2
	blt.w	loc_1eaa0
	move.b	#$ff,copper_wrap_line
	move.b	d2,copper_wrap_line_2
	move.b	#$e1,copper_wrap_column
	move.b	#$0,copper_panel_line_2
	move.b	#$c,copper_panel_line
	move.b	#$1,copper_panel_column
	move.w	#$86,copper_jump_or_not
	bra.w	loc_1eafa

loc_1eaa0:
	move.b	#$0,copper_wrap_line_2
	move.b	d2,copper_wrap_line
	move.b	#$1,copper_wrap_column
	move.b	#$c,copper_panel_line_2
	move.b	#$e1,copper_panel_column
	move.b	#$ff,copper_panel_line
	move.w	#$86,copper_jump_or_not
	bra.w	loc_1eafa

loc_1eada:
	move.b	#$c,copper_panel_line_2
	move.b	#$e1,copper_panel_column
	move.b	#$ff,copper_panel_line
	move.w	#$88,copper_jump_or_not

loc_1eafa:
	cmpi.w	#$2b8,view_y
	bgt.w	loc_1eb18
	move.w	#$2c7,d0
	move.w	#$44,d1
	move.w	#$19,d2
	moveq	#0,d3
	bra.w	loc_1eb26

loc_1eb18:
	move.w	#$2c7,d0
	move.w	#$5cc,d1
	move.w	#$28,d2
	moveq	#-1,d3

loc_1eb26:
	sub.w	view_x,d0
	bmi.w	loc_1eb5a
	cmpi.w	#$1c0,d0
	bgt.w	loc_1eb5a
	sub.w	view_y,d1
	bmi.w	loc_1eb5a
	cmpi.w	#$140,d1
	bgt.w	loc_1eb5a
	move.w	#$8020,copper_dmacon
	jsr	net_sprites_place
	rts

loc_1eb5a:
	move.w	#$20,copper_dmacon
	rts

; Z set while FIRE on joystick 1 is down
fire_released:
	btst	#$7,(ciaa_pra).l
	rts

; left over: joystick 1 as a scroll speed of 4 pixels a frame
stick_to_scroll:
	clr.l	d0
	clr.l	d1
	move.w	(custom+joy1dat).l,d2
	btst	#$1,d2
	beq.w	loc_1eb86
	move.l	#$40000,d0

loc_1eb86:
	btst	#$9,d2
	beq.w	loc_1eb94
	move.l	#$fffc0000,d0

loc_1eb94:
	move.w	d2,d3
	lsr.w	#$1,d2
	eor.w	d3,d2
	btst	#$0,d2
	beq.w	loc_1eba8
	move.l	#$40000,d1

loc_1eba8:
	btst	#$8,d2
	beq.w	loc_1ebb6
	move.l	#$fffc0000,d1

loc_1ebb6:
	rts

; left over: scrolls the pitch with joystick 1, no match
scroll_test:
	lea.l	chip_heap,a5
	jsr	load_pitch
	jsr	display_init

loc_1ebd0:
	move.w	#$20,$96(a0)
	jsr	stick_to_scroll(pc)
	jsr	scroll_sync(pc)
	jsr	fire_released(pc)
	bne.s	loc_1ebd0

loc_1ebe4:
	jsr	camera_update
	jsr	fire_released(pc)
	beq.s	loc_1ebe4

loc_1ebf0:
	jsr	camera_update
	jsr	fire_released(pc)
	bne.s	loc_1ebf0
	rts

; PITCH.DAT = width.w, height.w, then width*height tile numbers (1-based). Tiles are 16x16 from FBGRAPH4.IFF
load_pitch:
	lea.l	file_pitch_map,a2
	move.l	a2,d1
	move.l	a5,d2
	jsr	load_file
	move.w	(a5),d0
	mulu.w	$2(a5),d0
	move.w	(a5)+,pitch_width
	move.w	(a5)+,pitch_height
	move.l	a5,pitch_map
	adda.l	d0,a5
	lea.l	file_pitch_tiles,a2
	move.l	a2,d1
	move.l	a5,d2
	addi.l	#$7530,d2
	jsr	load_file
	movea.l	d2,a2
	lea.l	pitch_palette,a3
	move.w	#$7,d3
	jsr	iff_palette
	movea.l	d2,a4
	adda.l	#$100,a4
	movea.l	a5,a3
	move.l	a5,pitch_tiles
	move.l	#$5a00,d3
	jsr	iff_unpack
	move.l	a3,menu_memory
	move.l	a3,match_memory
	adda.l	#$7a20,a3
	movea.l	a3,a5
	move.l	a5,players_buffer
	adda.l	#$7e00,a5
	adda.l	#$2710,a5
	move.l	a5,panel_picture
	lea.l	file_panel,a2
	move.l	a2,d1
	move.l	a5,d2
	addi.l	#$1770,d2
	jsr	load_file
	movea.l	d2,a2
	lea.l	panel_palette,a3
	move.w	#$7,d3
	jsr	iff_palette
	movea.l	d2,a4
	adda.l	#$b4,a4
	movea.l	a5,a3
	move.l	#$1400,d3
	jsr	iff_unpack
	movea.l	a3,a5
	move.l	a5,frame_offsets
	moveq	#0,d0
	move.w	#$1f,d2

loc_1ed62:
	move.w	#$13,d1

loc_1ed66:
	move.w	d0,(a5)+
	addq.w	#$2,d0
	dbra	d1,loc_1ed66
	addi.w	#$758,d0
	dbra	d2,loc_1ed62
	rts

; Points sprite D0 in the copper list at A0
sprite_set_pointer:
	movem.l	d0-d1/a0,-(a7)
	move.l	a0,d1
	lea.l	copper_sprites,a0
	lsl.w	#$3,d0
	move.w	d1,$6(a0,d0.w)
	swap	d1
	move.w	d1,$2(a0,d0.w)
	movem.l	(a7)+,d0-d1/a0
	rts

; Points sprites 0-5 at the goal net
net_sprites_on:
	lea.l	net_sprite0,a0
	moveq	#0,d0
	jsr	sprite_set_pointer(pc)
	lea.l	net_sprite1,a0
	moveq	#1,d0
	jsr	sprite_set_pointer(pc)
	lea.l	net_sprite2,a0
	moveq	#2,d0
	jsr	sprite_set_pointer(pc)
	lea.l	net_sprite3,a0
	moveq	#3,d0
	jsr	sprite_set_pointer(pc)
	lea.l	net_sprite4,a0
	moveq	#4,d0
	jsr	sprite_set_pointer(pc)
	lea.l	net_sprite5,a0
	moveq	#5,d0
	jsr	sprite_set_pointer(pc)
	rts

; Puts the six net sprites at D0, D1, 16 pixels apart. D2 = height, D3 = the picture's last word
net_sprites_place:
	add.w	d1,d2
	lea.l	net_sprite0,a0
	clr.w	$2(a0)
	move.b	d1,(a0)
	move.b	d2,$2(a0)
	lsr.w	#$1,d0
	move.b	d0,$1(a0)
	roxl.w	#$1,d0
	andi.w	#$1,d0
	or.b	d0,$3(a0)
	lsr.w	#$6,d1
	andi.w	#$4,d1
	or.b	d1,$3(a0)
	lsr.w	#$7,d2
	andi.w	#$2,d2
	or.b	d2,$3(a0)
	move.w	d3,$64(a0)
	move.w	(a0),d0
	move.w	$2(a0),d1
	lea.l	net_sprite1,a0
	addi.b	#$8,d0
	move.w	d0,(a0)
	move.w	d1,$2(a0)
	move.w	d3,$64(a0)
	lea.l	net_sprite2,a0
	addi.b	#$8,d0
	move.w	d0,(a0)
	move.w	d1,$2(a0)
	move.w	d3,$64(a0)
	lea.l	net_sprite3,a0
	addi.b	#$8,d0
	move.w	d0,(a0)
	move.w	d1,$2(a0)
	move.w	d3,$64(a0)
	lea.l	net_sprite4,a0
	addi.b	#$8,d0
	move.w	d0,(a0)
	move.w	d1,$2(a0)
	move.w	d3,$64(a0)
	lea.l	net_sprite5,a0
	addi.b	#$8,d0
	move.w	d0,(a0)
	move.w	d1,$2(a0)
	move.w	d3,$64(a0)
	rts
	dc.w	$0000

; BPLCON0 $6600 = dual playfield, 3+3 planes. Front: players+ball. Back: pitch
display_init:
	move.w	#$c,d0
	move.w	d0,unused_stagger_12b
	muls.w	#$4c,d0
	move.w	d0,unused_stagger_760
	move.w	#$c,d0
	move.w	d0,unused_stagger_12a
	muls.w	#$74,d0
	move.w	d0,unused_stagger_1160
	lea.l	camera_centre_spot,a0
	move.l	a0,camera_target
	move.l	#$0,view_x
	move.l	#$0,view_y
	move.l	#$0,draw_offset_x
	move.l	#$0,draw_offset_y
	lea.l	custom.l,a0
	move.w	#$100,dmacon(a0)
	move.l	match_memory,pitch_buffer
	addi.l	#$200,pitch_buffer
	movea.l	players_buffer,a1
	move.l	a1,players_layer
	move.w	#$7dff,d0

loc_1ef14:
	move.b	#$0,(a1)+
	dbra	d0,loc_1ef14
	movea.l	pitch_buffer,a1
	move.w	#$761f,d0

loc_1ef26:
	move.b	#$0,(a1)+
	dbra	d0,loc_1ef26
	move.w	#$7,d0
	lea.l	blank_sprite,a0

loc_1ef38:
	jsr	sprite_set_pointer(pc)
	dbra	d0,loc_1ef38
	lea.l	custom.l,a0
	move.w	#$20,copper_dmacon
	lea.l	match_copper,a1
	move.l	a1,cop1lc(a0)
	move.l	a1,d0
	move.w	d0,copper_restart_low
	swap	d0
	move.w	d0,copper_restart_high
	lea.l	copper_panel_line,a1
	move.l	a1,d0
	move.w	d0,copper_next_low
	swap	d0
	move.w	d0,copper_next_high
	move.w	copjmp1(a0),d0
	move.w	#$120,dmacon(a0)
	move.w	#$6600,bplcon0(a0)
	move.w	#$0,bplcon1(a0)
	move.w	#$64,bplcon2(a0)
	move.w	#$54,bpl1mod(a0)
	move.w	#$54,bpl2mod(a0)
	move.w	#$30,ddfstrt(a0)
	move.w	#$d0,ddfstop(a0)
	move.w	#$2c81,diwstrt(a0)
	move.w	#$2cc1,diwstop(a0)
	movea.l	pitch_buffer,a2
	move.l	a2,pitch_buffer_view
	move.l	a2,pitch_buffer_left
	movea.l	a2,a1
	move.l	a1,d0
	move.w	d0,copper_wrap_p1_low
	move.w	d0,copper_pitch_p1_low
	swap	d0
	move.w	d0,copper_wrap_p1_high
	move.w	d0,copper_pitch_p1_high
	adda.l	#$2a,a1
	move.l	a1,d0
	move.w	d0,copper_wrap_p2_low
	move.w	d0,copper_pitch_p2_low
	swap	d0
	move.w	d0,copper_wrap_p2_high
	move.w	d0,copper_pitch_p2_high
	adda.l	#$2a,a1
	move.l	a1,d0
	move.w	d0,copper_wrap_p3_low
	move.w	d0,copper_pitch_p3_low
	swap	d0
	move.w	d0,copper_wrap_p3_high
	move.w	d0,copper_pitch_p3_high
	movea.l	players_buffer,a1
	adda.l	#$7e0,a1
	move.l	a1,d0
	move.w	d0,copper_players_p1_low
	swap	d0
	move.w	d0,copper_players_p1_high
	adda.l	#$2a,a1
	move.l	a1,d0
	move.w	d0,copper_players_p2_low
	swap	d0
	move.w	d0,copper_players_p2_high
	adda.l	#$2a,a1
	move.l	a1,d0
	move.w	d0,copper_players_p3_low
	swap	d0
	move.w	d0,copper_players_p3_high
	move.l	panel_picture,d0
	subq.l	#$2,d0
	move.w	d0,copper_panel_p1_low
	swap	d0
	move.w	d0,copper_panel_p1_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,copper_panel_p2_low
	swap	d0
	move.w	d0,copper_panel_p2_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,copper_panel_p3_low
	swap	d0
	move.w	d0,copper_panel_p3_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,copper_panel_p4_low
	swap	d0
	move.w	d0,copper_panel_p4_high
	move.w	#$7,d3
	lea.l	copper_pitch_colours,a3
	lea.l	pitch_palette,a2

loc_1f0e2:
	move.w	(a2)+,(a3)
	addq.l	#$4,a3
	dbra	d3,loc_1f0e2
	jsr	pitch_colours_set			; new
	move.w	#$7,d3
	lea.l	copper_panel_colours,a3
	lea.l	panel_palette,a2

loc_1f0fa:
	move.w	(a2)+,(a3)
	addq.l	#$4,a3
	dbra	d3,loc_1f0fa
	move.w	#$7,d3
	lea.l	(custom+color+8*2).l,a3
	lea.l	player_palette,a2

loc_1f112:
	move.w	(a2)+,(a3)+
	dbra	d3,loc_1f112
	moveq	#0,d0
	moveq	#0,d1
	jsr	scroll_sync(pc)
	lea.l	(custom+color+16*2).l,a0
	move.w	#$f,d0

loc_1f12a:
	move.w	#$0,(a0)+
	dbra	d0,loc_1f12a
	jsr	net_sprites_on(pc)
	lea.l	custom.l,a0
	move.w	#$8380,dmacon(a0)
	rts

; Draws 21 tiles of map row D4 from column D2 into the pitch buffer
draw_tile_row:
	movem.l	d0-d7/a0-a6,tile_row_registers
	lea.l	custom.l,a6
	move.w	#$28,bltdmod(a6)
	move.w	#$26,bltbmod(a6)
	move.w	#$5cc,bltcon0(a6)
	clr.w	bltcon1(a6)
	move.w	#$8400,dmacon(a6)
	mulu.w	pitch_width,d4
	add.w	d2,d4
	move.w	#$14,d2
	move.l	pitch_buffer_view,d1
	movea.l	pitch_map,a2

loc_1f186:
	moveq	#0,d0
	move.b	(a2,d4.w),d0
	subq.w	#$1,d0
	lsl.w	#$1,d0
	movea.l	frame_offsets,a3
	move.w	(a3,d0.w),d0
	add.l	pitch_tiles,d0
	move.l	d1,bltdpt(a6)
	move.l	d0,bltbpt(a6)
	move.w	#$c01,bltsize(a6)

	tst.b	dmaconr(a6)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1f1ae:
	btst	#$e,dmaconr(a6)
	bne.s	loc_1f1ae
	addq.w	#$1,d4
	addq.l	#$2,d1
	dbra	d2,loc_1f186
	movem.l	tile_row_registers,d0-d7/a0-a6
	rts

; Registers are saved here instead of on the stack
tile_row_registers:
	dcb.b	64,0

; Draws 15 tiles of map column D2 from row D4. D6 = where in the row: 0 left, $28 right
draw_tile_column:
	movem.l	d0-d7/a0-a6,tile_column_registers
	lea.l	custom.l,a6
	move.w	#$28,bltdmod(a6)
	move.w	#$26,bltbmod(a6)
	move.w	#$5cc,bltcon0(a6)
	clr.w	bltcon1(a6)
	move.w	#$8400,dmacon(a6)
	mulu.w	pitch_width,d4
	add.w	d2,d4
	move.l	pitch_buffer_view,d1
	add.l	d6,d1
	movea.l	pitch_map,a2
	move.w	#$e,d2

loc_1f24c:
	moveq	#0,d0
	move.b	(a2,d4.w),d0
	subq.w	#$1,d0
	lsl.w	#$1,d0
	movea.l	frame_offsets,a3
	move.w	(a3,d0.w),d0
	add.l	pitch_tiles,d0
	move.l	d1,bltdpt(a6)
	move.l	d0,bltbpt(a6)
	move.w	#$c01,bltsize(a6)

	tst.b	dmaconr(a6)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1f274:
	btst	#$e,dmaconr(a6)
	bne.s	loc_1f274
	add.w	pitch_width,d4
	addi.l	#$7e0,d1
	movea.l	pitch_buffer,a1
	adda.l	#$7620,a1
	cmp.l	a1,d1
	blt.w	loc_1f2a0
	subi.l	#$7620,d1

loc_1f2a0:
	dbra	d2,loc_1f24c
	movem.l	tile_column_registers,d0-d7/a0-a6
	rts

; The same for draw_tile_column
tile_column_registers:
	dcb.b	64,0

; camera moves 1/8 of the distance to its target per frame, limited to 16 px
camera_update:
	movea.l	camera_target,a0
	move.l	(a0),d2
	move.l	$4(a0),d3
	subi.l	#$fff00000,d2
	subi.l	#$300000,d3
	move.l	d2,d0
	move.l	d3,d1
	sub.l	view_x,d0
	asr.l	#$3,d0
	cmpi.l	#$fff00000,d0
	bge.w	loc_1f326
	move.l	#$fff00000,d0
	bra.w	loc_1f336

loc_1f326:
	cmpi.l	#$100000,d0
	ble.w	loc_1f336
	move.l	#$100000,d0

loc_1f336:
	sub.l	view_y,d1
	asr.l	#$3,d1
	cmpi.l	#$fff00000,d1
	bge.w	loc_1f352
	move.l	#$fff00000,d1
	bra.w	loc_1f362

loc_1f352:
	cmpi.l	#$100000,d1
	ble.w	loc_1f362
	move.l	#$100000,d1

loc_1f362:
	jsr	scroll_sync(pc)
	move.l	view_x,draw_offset_x
	move.l	view_y,draw_offset_y
	subi.l	#$c00000,draw_offset_x
	subi.l	#$500000,draw_offset_y
	rts

; New. Gives the grass the colours of the pitch type, if the feature is on. Everything else on the pitch keeps its colour
pitch_colours_set:
	movem.l	d0/a0,-(a7)
	tst.w	feature_pitch_colours
	beq.s	.done
	move.w	surface,d0
	beq.s	.done				; normal: as in the file
	mulu.w	#6,d0
	lea	grass_colours-6,a0
	adda.w	d0,a0
	move.w	(a0)+,copper_pitch_colours+4*4
	move.w	(a0)+,copper_pitch_colours+6*4
	move.w	(a0)+,copper_pitch_colours+7*4
.done:
	movem.l	(a7)+,d0/a0
	rts

; New. Colours 4, 6 and 7 of the pitch for each surface from artificial on: the two shades of the grass, and the dark spots
grass_colours:
	dc.w	$2a5,$3b5,$174			; artificial: bluish plastic green
	dc.w	$992,$9a2,$671			; hard: dry, yellow
	dc.w	$384,$494,$263			; wet: dark
	dc.w	$662,$762,$441			; soggy: mud
