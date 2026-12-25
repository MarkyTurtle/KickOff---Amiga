; text.s - fonts, strings, numbers

load_font:
	clr.w	print_x
	clr.w	print_y
	move.w	#$f,print_style
	move.l	a5,font_sheet
	lea.l	file_fonts,a2
	move.l	a2,d1
	movea.l	a5,a4
	adda.l	#$1fa6,a4
	move.l	a4,d2
	jsr	load_file
	adda.l	#$3e,a4
	move.w	#$fa0,d0

loc_1e1ce:
	move.w	(a4)+,(a5)+
	dbra	d0,loc_1e1ce
	rts

; D2 = character, returns its number in the font: A-Z 0-25, 0-9 26-35, then font_symbols. Unknown ones give 54
font_index:
	cmpi.w	#$41,d2
	blt.w	loc_1e1ec
	cmpi.w	#$5a,d2
	bgt.w	loc_1e1ec
	subi.w	#$41,d2
	rts

loc_1e1ec:
	cmpi.w	#$30,d2
	blt.w	loc_1e202
	cmpi.w	#$39,d2
	bgt.w	loc_1e202
	subi.w	#$16,d2
	rts

loc_1e202:
	lea.l	font_symbols,a1
	clr.w	d4

loc_1e20a:
	cmp.b	(a1),d2
	beq.w	loc_1e21c
	addq.w	#$1,d4
	tst.b	(a1)+
	bne.s	loc_1e20a
	move.w	#$36,d2
	rts

loc_1e21c:
	move.w	d4,d2
	addi.w	#$24,d2
	rts

; minterm $FA: A OR C, sets the letter's pixels in one plane
glyph_set_plane:
	cmpi.w	#$12f,d0
	bcc.w	loc_1e2b8
	cmpi.w	#$f7,d1
	bcc.w	loc_1e2b8
	movem.l	d0-d2/d4/d7/a0-a3,-(a7)
	ext.l	d2
	divu.w	#$14,d2
	move.w	d2,d4
	swap	d2
	lsl.w	#$1,d2
	ext.l	d2
	mulu.w	#$280,d4
	add.l	d4,d2
	movea.l	font_sheet,a1
	adda.l	d2,a1
	mulu.w	#$a0,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	a2,a0
	adda.l	d1,a0
	swap	d0
	move.w	d0,d4
	lea.l	custom.l,a3
	move.l	a0,bltdpt(a3)
	move.l	a0,bltcpt(a3)
	move.l	a1,bltapt(a3)
	move.w	#$9c,bltdmod(a3)
	move.w	#$9c,bltcmod(a3)
	move.w	#$24,bltamod(a3)
	clr.w	bltalwm(a3)
	move.w	#$ffff,bltafwm(a3)
	ror.w	#$4,d4
	ori.w	#$bfa,d4
	move.w	d4,bltcon0(a3)
	clr.w	bltcon1(a3)
	move.w	#$402,bltsize(a3)

	tst.b	dmaconr(a3)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1e2ac:
	btst	#$e,dmaconr(a3)
	bne.s	loc_1e2ac
	movem.l	(a7)+,d0-d2/d4/d7/a0-a3

loc_1e2b8:
	rts

; minterm $0A: C AND NOT A, clears them
glyph_clear_plane:
	cmpi.w	#$12f,d0
	bcc.w	loc_1e34e
	cmpi.w	#$f7,d1
	bcc.w	loc_1e34e
	movem.l	d0-d2/d4/d7/a0-a3,-(a7)
	ext.l	d2
	divu.w	#$14,d2
	move.w	d2,d4
	swap	d2
	lsl.w	#$1,d2
	ext.l	d2
	mulu.w	#$280,d4
	add.l	d4,d2
	movea.l	font_sheet,a1
	adda.l	d2,a1
	mulu.w	#$a0,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	a2,a0
	adda.l	d1,a0
	swap	d0
	move.w	d0,d4
	lea.l	custom.l,a3
	move.l	a0,bltdpt(a3)
	move.l	a0,bltcpt(a3)
	move.l	a1,bltapt(a3)
	move.w	#$9c,bltdmod(a3)
	move.w	#$9c,bltcmod(a3)
	move.w	#$24,bltamod(a3)
	clr.w	bltalwm(a3)
	move.w	#$ffff,bltafwm(a3)
	ror.w	#$4,d4
	ori.w	#$b0a,d4
	move.w	d4,bltcon0(a3)
	clr.w	bltcon1(a3)
	move.w	#$402,bltsize(a3)

	tst.b	dmaconr(a3)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1e342:
	btst	#$e,dmaconr(a3)
	bne.s	loc_1e342
	movem.l	(a7)+,d0-d2/d4/d7/a0-a3

loc_1e34e:
	rts

; minterm $5A
glyph_xor_plane:
	cmpi.w	#$12f,d0
	bcc.w	loc_1e3e4
	cmpi.w	#$f7,d1
	bcc.w	loc_1e3e4
	movem.l	d0-d2/d4/d7/a0-a3,-(a7)
	ext.l	d2
	divu.w	#$14,d2
	move.w	d2,d4
	swap	d2
	lsl.w	#$1,d2
	ext.l	d2
	mulu.w	#$280,d4
	add.l	d4,d2
	movea.l	font_sheet,a1
	adda.l	d2,a1
	mulu.w	#$a0,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	a2,a0
	adda.l	d1,a0
	swap	d0
	move.w	d0,d4
	lea.l	custom.l,a3
	move.l	a0,bltdpt(a3)
	move.l	a0,bltcpt(a3)
	move.l	a1,bltapt(a3)
	move.w	#$9c,bltdmod(a3)
	move.w	#$9c,bltcmod(a3)
	move.w	#$24,bltamod(a3)
	clr.w	bltalwm(a3)
	move.w	#$ffff,bltafwm(a3)
	ror.w	#$4,d4
	ori.w	#$b5a,d4
	move.w	d4,bltcon0(a3)
	clr.w	bltcon1(a3)
	move.w	#$402,bltsize(a3)

	tst.b	dmaconr(a3)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1e3d8:
	btst	#$e,dmaconr(a3)
	bne.s	loc_1e3d8
	movem.l	(a7)+,d0-d2/d4/d7/a0-a3

loc_1e3e4:
	rts

; D3 = colour, 4 planes: a set bit sets the pixels, a clear bit clears them
glyph_draw:
	movea.l	print_screen,a2
	move.w	#$3,d4

loc_1e3f0:
	btst	#$0,d3
	beq.w	loc_1e400
	jsr	glyph_set_plane(pc)
	bra.w	loc_1e404

loc_1e400:
	jsr	glyph_clear_plane(pc)

loc_1e404:
	adda.l	#$28,a2
	lsr.w	#$1,d3
	dbra	d4,loc_1e3f0
	rts

; D3 = colour, 4 planes: only the set bits are touched, so drawing twice erases
glyph_draw_xor:
	movea.l	print_screen,a2
	move.w	#$3,d4

loc_1e41c:
	btst	#$0,d3
	beq.w	loc_1e428
	jsr	glyph_xor_plane(pc)

loc_1e428:
	adda.l	#$28,a2
	lsr.w	#$1,d3
	dbra	d4,loc_1e41c
	rts

; Prints character D0 at print_x, print_y in print_style and moves print_x on. The high byte of the style picks the font
print_char:
	movem.l	d0-d7/a0-a6,-(a7)
	move.b	print_style,d1
	andi.w	#$f,d1
	beq.w	print_small
	cmpi.b	#$1,d1
	beq.w	print_wide
	cmpi.b	#$2,d1
	beq.w	print_tall
	cmpi.b	#$3,d1
	beq.w	print_st_printer
	cmpi.b	#$4,d1
	beq.w	print_to_memory
	jmp	fatal_exit

; Font 0: 6 pixels, XOR
print_small:
	move.w	d0,d2
	jsr	font_index(pc)
	addi.w	#$b4,d2
	move.w	print_x,d0
	move.w	print_y,d1
	move.w	print_style,d3
	lsr.w	#$4,d3
	andi.w	#$f,d3
	beq.w	loc_1e4a0
	addi.w	#$1,d0
	addi.w	#$1,d1
	jsr	glyph_draw_xor(pc)

loc_1e4a0:
	move.w	print_style,d3
	andi.w	#$f,d3
	beq.w	loc_1e4be
	move.w	print_x,d0
	move.w	print_y,d1
	jsr	glyph_draw_xor(pc)

loc_1e4be:
	addi.w	#$6,print_x
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Font 1: 12 pixels
print_wide:
	move.w	d0,d2
	jsr	font_index(pc)
	move.w	print_x,d0
	move.w	print_y,d1
	move.w	print_style,d3
	lsr.w	#$4,d3
	andi.w	#$f,d3
	beq.w	loc_1e4fa
	addi.w	#$1,d0
	addi.w	#$1,d1
	jsr	glyph_draw(pc)

loc_1e4fa:
	move.w	print_style,d3
	andi.w	#$f,d3
	beq.w	loc_1e518
	move.w	print_x,d0
	move.w	print_y,d1
	jsr	glyph_draw(pc)

loc_1e518:
	addi.w	#$c,print_x
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Font 2: 12 x 32, from two pictures
print_tall:
	move.w	d0,d2
	jsr	font_index(pc)
	move.w	d2,d3
	ext.l	d3
	divu.w	#$14,d3
	move.l	d3,d2
	mulu.w	#$28,d3
	swap	d2
	add.w	d3,d2
	addi.w	#$3c,d2
	move.w	print_x,d0
	move.w	print_y,d1
	move.w	print_style,d3
	lsr.w	#$4,d3
	andi.w	#$f,d3
	beq.w	loc_1e586
	addi.w	#$1,d0
	addi.w	#$1,d1
	jsr	glyph_draw(pc)
	move.w	print_style,d3
	lsr.w	#$4,d3
	andi.w	#$f,d3
	addi.w	#$10,d1
	addi.w	#$14,d2
	jsr	glyph_draw(pc)
	subi.w	#$14,d2

loc_1e586:
	move.w	print_style,d3
	andi.w	#$f,d3
	beq.w	loc_1e5ba
	move.w	print_x,d0
	move.w	print_y,d1
	jsr	glyph_draw(pc)
	move.w	print_style,d3
	andi.w	#$f,d3
	addi.w	#$10,d1
	addi.w	#$14,d2
	jsr	glyph_draw(pc)

loc_1e5ba:
	addi.w	#$c,print_x
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Font 3: to the Atari ST's printer. The code is still here but skipped
print_st_printer:
	bra.w	loc_1e5dc
		; skipped by the BRA above. Atari ST: GEMDOS function 5 (Cprnout) sends the character to the printer
	move.w	d0,-(a7)
	move.w	#$5,-(a7)
	trap	#$1
	addq.l	#$4,a7
	tst.w	d0
	beq.w	loc_1e5e2

loc_1e5dc:
	movem.l	(a7)+,d0-d7/a0-a6
	rts

loc_1e5e2:
	jmp	fatal_exit

; Font 4: stores the character at A3 and moves A3 on
print_to_memory:
	move.b	d0,(a3)+
	move.l	a3,print_memory_pos
	movem.l	(a7)+,d0-d7/a0-a6
	movea.l	print_memory_pos,a3
	rts

; Prints the text at A4 up to the 0. Returns A4 after it
print_string:
	move.w	d0,-(a7)

loc_1e5fe:
	move.b	(a4)+,d0
	beq.w	loc_1e60c
	ext.w	d0
	jsr	print_char(pc)
	bra.s	loc_1e5fe

loc_1e60c:
	move.w	(a7)+,d0
	rts

; Prints D0, up to 5 digits. The high half of the style's low byte is the least number of digits
print_number:
	move.b	print_style,d4
	ext.w	d4
	lsr.w	#$4,d4
	move.w	d0,d3
	move.w	#$5,d1
	move.w	#$2710,d2

loc_1e624:
	move.w	d3,d0
	ext.l	d0
	divu.w	d2,d0
	move.l	d0,d3
	swap	d3
	tst.w	d0
	bne.w	loc_1e64a
	cmp.w	d4,d1
	ble.w	loc_1e64e
	cmpi.w	#$1,d1
	beq.w	loc_1e64e
	move.w	#$20,d0
	bra.w	loc_1e652

loc_1e64a:
	move.w	#$0,d1

loc_1e64e:
	addi.w	#$30,d0

loc_1e652:
	jsr	print_char(pc)
	subi.w	#$1,d1
	ext.l	d2
	divu.w	#$a,d2
	tst.w	d2
	bne.s	loc_1e624
	rts

; A4 = text number -> A4 = the text in the chosen language
get_text:
	movem.l	d0/a3,-(a7)
	move.w	language,d0
	lsl.w	#$2,d0
	lea.l	text_tables,a3
	movea.l	(a3,d0.w),a3
	move.w	a4,d0
	lsl.w	#$2,d0
	movea.l	(a3,d0.w),a4
	movem.l	(a7)+,d0/a3
	rts

; Not used. Like pixel_xor, but two pixels wide
pixel_pair_xor:
	tst.w	d0
	blt.w	loc_1e6da
	cmpi.w	#$140,d0
	bge.w	loc_1e6da
	tst.w	d1
	blt.w	loc_1e6da
	cmpi.w	#$100,d1
	bge.w	loc_1e6da
	mulu.w	#$a0,d1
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
	beq.w	loc_1e6da

loc_1e6ca:
	lsr.b	#$1,d2
	bcc.w	loc_1e6d2
	eor.w	d1,(a2)

loc_1e6d2:
	adda.w	#$28,a2
	tst.b	d2
	bne.s	loc_1e6ca

loc_1e6da:
	rts

; Flips the pixel at D0, D1 in the planes set in D2. Outside 320 x 256 does nothing
pixel_xor:
	tst.w	d0
	blt.w	loc_1e72c
	cmpi.w	#$140,d0
	bge.w	loc_1e72c
	tst.w	d1
	blt.w	loc_1e72c
	cmpi.w	#$100,d1
	bge.w	loc_1e72c
	mulu.w	#$a0,d1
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
	beq.w	loc_1e72c

loc_1e71c:
	lsr.b	#$1,d2
	bcc.w	loc_1e724
	eor.w	d1,(a2)

loc_1e724:
	adda.w	#$28,a2
	tst.b	d2
	bne.s	loc_1e71c

loc_1e72c:
	rts

; Horizontal line of D3 pixels from D0, D1, planes D2. One pixel at a time
hline_xor:
	movem.w	d0-d4,-(a7)
	subq.w	#$1,d3

loc_1e734:
	movem.w	d0-d2,-(a7)
	jsr	pixel_xor(pc)
	movem.w	(a7)+,d0-d2
	addi.w	#$1,d0
	dbra	d3,loc_1e734
	movem.w	(a7)+,d0-d4
	rts

; Vertical line of D3 pixels
vline_xor:
	movem.w	d0-d4,-(a7)
	subq.w	#$1,d3

loc_1e754:
	movem.w	d0-d2,-(a7)
	jsr	pixel_xor(pc)
	movem.w	(a7)+,d0-d2
	addi.w	#$1,d1
	dbra	d3,loc_1e754
	movem.w	(a7)+,d0-d4
	rts

; Box at D0, D1, width D3, height D4, planes D2. A second call removes it
box_draw_xor:
	movem.l	d0-d7/a0-a6,-(a7)
	jsr	hline_xor(pc)
	add.w	d4,d1
	jsr	hline_xor(pc)
	sub.w	d4,d1
	move.w	d3,d5
	move.w	d4,d3
	jsr	vline_xor(pc)
	add.w	d5,d0
	jsr	vline_xor(pc)
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Not used. Stops with $FF88EE8F in D0, a number to look for in a debugger
debug_stop:
	move.l	#$ff88ee8f,d0
	jmp	fatal_exit
	dc.w	$0000,$4ef9
	dc.l	scroll_test

; Not used. The same as wait_26_frames
wait_26_frames_2:
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	#$19,d0

loc_1e7ae:
	jsr	wait_vblank
	dbra	d0,loc_1e7ae
	movem.l	(a7)+,d0-d7/a0-a6
	rts
