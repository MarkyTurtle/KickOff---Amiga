; text.s - fonts, strings, numbers


load_font:
	clr.w	print_x                           	; 1dac0
	clr.w	print_y                           	; 1dac6
	move.w	#$f,print_style                       	; 1dacc
	move.l	a5,font_sheet                        	; 1dad4
	lea.l	file_fonts,a2                        	; 1dae0
	move.l	a2,d1                               	; 1dae6
	movea.l	a5,a4                               	; 1daf8
	adda.l	#$1fa6,a4                           	; 1dafa
	move.l	a4,d2                               	; 1db00
	jsr	load_file
	adda.l	#$3e,a4                             	; 1db20
	move.w	#$fa0,d0                            	; 1db26

loc_1db2a:
	move.w	(a4)+,(a5)+                         	; 1db2a
	dbra	d0,loc_1db2a                        	; 1db2c
	rts	                                    	; 1db30

; never called. Prints HELLO THERE!!! and the font
test_hello:
	move.w	#$a,print_x                       	; 1db32
	move.w	#$28,print_y                      	; 1db3a
	lea.l	msg_hello,a4                        	; 1db42
	move.w	#$117,print_style                     	; 1db48
	jsr	print_string                        	; 1db50
	move.w	#$a,print_x                       	; 1db56
	move.w	#$46,print_y                      	; 1db5e
	lea.l	msg_hello,a4                        	; 1db66
	move.w	#$4,print_style                       	; 1db6c
	jsr	print_string                        	; 1db74
	move.w	#$a,print_x                       	; 1db7a
	move.w	#$64,print_y                      	; 1db82
	lea.l	msg_hello,a4                        	; 1db8a
	move.w	#$217,print_style                     	; 1db90
	jsr	print_string                        	; 1db98
	move.w	#$a,print_x                       	; 1db9e
	move.w	#$82,print_y                      	; 1dba6
	move.w	#$4017,print_style                    	; 1dbae
	move.w	#$38d,d0                            	; 1dbb6
	jsr	print_number                        	; 1dbba
	rts	                                    	; 1dbc0

; Text for test_hello
msg_hello:
	dc.b	'HELLO THERE!!! udlr',0             	; 1dbc2
	dc.w	$0000                               	; 1dbd6

; D2 = character, returns its number in the font: A-Z 0-25, 0-9 26-35, then font_symbols. Unknown ones give 54
font_index:
	cmpi.w	#$41,d2                             	; 1dbd8
	blt.w	loc_1dbee                           	; 1dbdc
	cmpi.w	#$5a,d2                             	; 1dbe0
	bgt.w	loc_1dbee                           	; 1dbe4
	subi.w	#$41,d2                             	; 1dbe8
	rts	                                    	; 1dbec

loc_1dbee:
	cmpi.w	#$30,d2                             	; 1dbee
	blt.w	loc_1dc04                           	; 1dbf2
	cmpi.w	#$39,d2                             	; 1dbf6
	bgt.w	loc_1dc04                           	; 1dbfa
	subi.w	#$16,d2                             	; 1dbfe
	rts	                                    	; 1dc02

loc_1dc04:
	lea.l	font_symbols,a1                        	; 1dc04
	clr.w	d4                                  	; 1dc0a

loc_1dc0c:
	cmp.b	(a1),d2                             	; 1dc0c
	beq.w	loc_1dc1e                           	; 1dc0e
	addq.w	#$1,d4                              	; 1dc12
	tst.b	(a1)+                               	; 1dc14
	bne.s	loc_1dc0c                           	; 1dc16
	move.w	#$36,d2                             	; 1dc18
	rts	                                    	; 1dc1c

loc_1dc1e:
	move.w	d4,d2                               	; 1dc1e
	addi.w	#$24,d2                             	; 1dc20
	rts	                                    	; 1dc24

; minterm $FA: A OR C, sets the letter's pixels in one plane
glyph_set_plane:
	cmpi.w	#$12f,d0                            	; 1dc26
	bcc.w	loc_1dcba                           	; 1dc2a
	cmpi.w	#$f7,d1                             	; 1dc2e
	bcc.w	loc_1dcba                           	; 1dc32
	movem.l	d0-d2/d4/d7/a0-a3,-(a7)             	; 1dc36
	ext.l	d2                                  	; 1dc3a
	divu.w	#$14,d2                             	; 1dc3c
	move.w	d2,d4                               	; 1dc40
	swap	d2                                  	; 1dc42
	lsl.w	#$1,d2                              	; 1dc44
	ext.l	d2                                  	; 1dc46
	mulu.w	#$280,d4                            	; 1dc48
	add.l	d4,d2                               	; 1dc4c
	movea.l	font_sheet,a1                        	; 1dc4e
	adda.l	d2,a1                               	; 1dc54
	mulu.w	#$a0,d1                             	; 1dc56
	ext.l	d0                                  	; 1dc5a
	divu.w	#$10,d0                             	; 1dc5c
	lsl.w	#$1,d0                              	; 1dc60
	add.w	d0,d1                               	; 1dc62
	movea.l	a2,a0                               	; 1dc64
	adda.l	d1,a0                               	; 1dc66
	swap	d0                                  	; 1dc68
	move.w	d0,d4                               	; 1dc6a
	lea.l	custom.l,a3                         	; 1dc6c
	move.l	a0,bltdpt(a3)                       	; 1dc72
	move.l	a0,bltcpt(a3)                       	; 1dc76
	move.l	a1,bltapt(a3)                       	; 1dc7a
	move.w	#$9c,bltdmod(a3)                    	; 1dc7e
	move.w	#$9c,bltcmod(a3)                    	; 1dc84
	move.w	#$24,bltamod(a3)                    	; 1dc8a
	clr.w	bltalwm(a3)                         	; 1dc90
	move.w	#$ffff,bltafwm(a3)                  	; 1dc94
	ror.w	#$4,d4                              	; 1dc9a
	ori.w	#$bfa,d4                            	; 1dc9c
	move.w	d4,bltcon0(a3)                      	; 1dca0
	clr.w	bltcon1(a3)                         	; 1dca4
	move.w	#$402,bltsize(a3)                   	; 1dca8

	tst.b	dmaconr(a3)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1dcae:
	btst	#$e,dmaconr(a3)                     	; 1dcae
	bne.s	loc_1dcae                           	; 1dcb4
	movem.l	(a7)+,d0-d2/d4/d7/a0-a3             	; 1dcb6

loc_1dcba:
	rts	                                    	; 1dcba

; minterm $0A: C AND NOT A, clears them
glyph_clear_plane:
	cmpi.w	#$12f,d0                            	; 1dcbc
	bcc.w	loc_1dd50                           	; 1dcc0
	cmpi.w	#$f7,d1                             	; 1dcc4
	bcc.w	loc_1dd50                           	; 1dcc8
	movem.l	d0-d2/d4/d7/a0-a3,-(a7)             	; 1dccc
	ext.l	d2                                  	; 1dcd0
	divu.w	#$14,d2                             	; 1dcd2
	move.w	d2,d4                               	; 1dcd6
	swap	d2                                  	; 1dcd8
	lsl.w	#$1,d2                              	; 1dcda
	ext.l	d2                                  	; 1dcdc
	mulu.w	#$280,d4                            	; 1dcde
	add.l	d4,d2                               	; 1dce2
	movea.l	font_sheet,a1                        	; 1dce4
	adda.l	d2,a1                               	; 1dcea
	mulu.w	#$a0,d1                             	; 1dcec
	ext.l	d0                                  	; 1dcf0
	divu.w	#$10,d0                             	; 1dcf2
	lsl.w	#$1,d0                              	; 1dcf6
	add.w	d0,d1                               	; 1dcf8
	movea.l	a2,a0                               	; 1dcfa
	adda.l	d1,a0                               	; 1dcfc
	swap	d0                                  	; 1dcfe
	move.w	d0,d4                               	; 1dd00
	lea.l	custom.l,a3                         	; 1dd02
	move.l	a0,bltdpt(a3)                       	; 1dd08
	move.l	a0,bltcpt(a3)                       	; 1dd0c
	move.l	a1,bltapt(a3)                       	; 1dd10
	move.w	#$9c,bltdmod(a3)                    	; 1dd14
	move.w	#$9c,bltcmod(a3)                    	; 1dd1a
	move.w	#$24,bltamod(a3)                    	; 1dd20
	clr.w	bltalwm(a3)                         	; 1dd26
	move.w	#$ffff,bltafwm(a3)                  	; 1dd2a
	ror.w	#$4,d4                              	; 1dd30
	ori.w	#$b0a,d4                            	; 1dd32
	move.w	d4,bltcon0(a3)                      	; 1dd36
	clr.w	bltcon1(a3)                         	; 1dd3a
	move.w	#$402,bltsize(a3)                   	; 1dd3e

	tst.b	dmaconr(a3)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1dd44:
	btst	#$e,dmaconr(a3)                     	; 1dd44
	bne.s	loc_1dd44                           	; 1dd4a
	movem.l	(a7)+,d0-d2/d4/d7/a0-a3             	; 1dd4c

loc_1dd50:
	rts	                                    	; 1dd50

; minterm $5A
glyph_xor_plane:
	cmpi.w	#$12f,d0                            	; 1dd52
	bcc.w	loc_1dde6                           	; 1dd56
	cmpi.w	#$f7,d1                             	; 1dd5a
	bcc.w	loc_1dde6                           	; 1dd5e
	movem.l	d0-d2/d4/d7/a0-a3,-(a7)             	; 1dd62
	ext.l	d2                                  	; 1dd66
	divu.w	#$14,d2                             	; 1dd68
	move.w	d2,d4                               	; 1dd6c
	swap	d2                                  	; 1dd6e
	lsl.w	#$1,d2                              	; 1dd70
	ext.l	d2                                  	; 1dd72
	mulu.w	#$280,d4                            	; 1dd74
	add.l	d4,d2                               	; 1dd78
	movea.l	font_sheet,a1                        	; 1dd7a
	adda.l	d2,a1                               	; 1dd80
	mulu.w	#$a0,d1                             	; 1dd82
	ext.l	d0                                  	; 1dd86
	divu.w	#$10,d0                             	; 1dd88
	lsl.w	#$1,d0                              	; 1dd8c
	add.w	d0,d1                               	; 1dd8e
	movea.l	a2,a0                               	; 1dd90
	adda.l	d1,a0                               	; 1dd92
	swap	d0                                  	; 1dd94
	move.w	d0,d4                               	; 1dd96
	lea.l	custom.l,a3                         	; 1dd98
	move.l	a0,bltdpt(a3)                       	; 1dd9e
	move.l	a0,bltcpt(a3)                       	; 1dda2
	move.l	a1,bltapt(a3)                       	; 1dda6
	move.w	#$9c,bltdmod(a3)                    	; 1ddaa
	move.w	#$9c,bltcmod(a3)                    	; 1ddb0
	move.w	#$24,bltamod(a3)                    	; 1ddb6
	clr.w	bltalwm(a3)                         	; 1ddbc
	move.w	#$ffff,bltafwm(a3)                  	; 1ddc0
	ror.w	#$4,d4                              	; 1ddc6
	ori.w	#$b5a,d4                            	; 1ddc8
	move.w	d4,bltcon0(a3)                      	; 1ddcc
	clr.w	bltcon1(a3)                         	; 1ddd0
	move.w	#$402,bltsize(a3)                   	; 1ddd4

	tst.b	dmaconr(a3)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1ddda:
	btst	#$e,dmaconr(a3)                     	; 1ddda
	bne.s	loc_1ddda                           	; 1dde0
	movem.l	(a7)+,d0-d2/d4/d7/a0-a3             	; 1dde2

loc_1dde6:
	rts	                                    	; 1dde6

; D3 = colour, 4 planes: a set bit sets the pixels, a clear bit clears them
glyph_draw:
	movea.l	print_screen,a2                        	; 1dde8
	move.w	#$3,d4                              	; 1ddee

loc_1ddf2:
	btst	#$0,d3                              	; 1ddf2
	beq.w	loc_1de02                           	; 1ddf6
	jsr	glyph_set_plane(pc)                       	; 1ddfa
	bra.w	loc_1de06                           	; 1ddfe

loc_1de02:
	jsr	glyph_clear_plane(pc)                       	; 1de02

loc_1de06:
	adda.l	#$28,a2                             	; 1de06
	lsr.w	#$1,d3                              	; 1de0c
	dbra	d4,loc_1ddf2                        	; 1de0e
	rts	                                    	; 1de12

; D3 = colour, 4 planes: only the set bits are touched, so drawing twice erases
glyph_draw_xor:
	movea.l	print_screen,a2                        	; 1de14
	move.w	#$3,d4                              	; 1de1a

loc_1de1e:
	btst	#$0,d3                              	; 1de1e
	beq.w	loc_1de2a                           	; 1de22
	jsr	glyph_xor_plane(pc)                       	; 1de26

loc_1de2a:
	adda.l	#$28,a2                             	; 1de2a
	lsr.w	#$1,d3                              	; 1de30
	dbra	d4,loc_1de1e                        	; 1de32
	rts	                                    	; 1de36

; Prints character D0 at print_x, print_y in print_style and moves print_x on. The high byte of the style picks the font
print_char:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1de38
	move.b	print_style,d1                        	; 1de3c
	andi.w	#$f,d1                              	; 1de42
	beq.w	print_small                           	; 1de46
	cmpi.b	#$1,d1                              	; 1de4a
	beq.w	print_wide                           	; 1de4e
	cmpi.b	#$2,d1                              	; 1de52
	beq.w	print_tall                           	; 1de56
	cmpi.b	#$3,d1                              	; 1de5a
	beq.w	print_st_printer                           	; 1de5e
	cmpi.b	#$4,d1                              	; 1de62
	beq.w	print_to_memory                           	; 1de66
	jmp	fatal_exit                          	; 1de6a

; Font 0: 6 pixels, XOR
print_small:
	move.w	d0,d2                               	; 1de70
	jsr	font_index(pc)                       	; 1de72
	addi.w	#$b4,d2                             	; 1de76
	move.w	print_x,d0                        	; 1de7a
	move.w	print_y,d1                        	; 1de80
	move.w	print_style,d3                        	; 1de86
	lsr.w	#$4,d3                              	; 1de8c
	andi.w	#$f,d3                              	; 1de8e
	beq.w	loc_1dea2                           	; 1de92
	addi.w	#$1,d0                              	; 1de96
	addi.w	#$1,d1                              	; 1de9a
	jsr	glyph_draw_xor(pc)                       	; 1de9e

loc_1dea2:
	move.w	print_style,d3                        	; 1dea2
	andi.w	#$f,d3                              	; 1dea8
	beq.w	loc_1dec0                           	; 1deac
	move.w	print_x,d0                        	; 1deb0
	move.w	print_y,d1                        	; 1deb6
	jsr	glyph_draw_xor(pc)                       	; 1debc

loc_1dec0:
	addi.w	#$6,print_x                       	; 1dec0
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1dec8
	rts	                                    	; 1decc

; Font 1: 12 pixels
print_wide:
	move.w	d0,d2                               	; 1dece
	jsr	font_index(pc)                       	; 1ded0
	move.w	print_x,d0                        	; 1ded4
	move.w	print_y,d1                        	; 1deda
	move.w	print_style,d3                        	; 1dee0
	lsr.w	#$4,d3                              	; 1dee6
	andi.w	#$f,d3                              	; 1dee8
	beq.w	loc_1defc                           	; 1deec
	addi.w	#$1,d0                              	; 1def0
	addi.w	#$1,d1                              	; 1def4
	jsr	glyph_draw(pc)                       	; 1def8

loc_1defc:
	move.w	print_style,d3                        	; 1defc
	andi.w	#$f,d3                              	; 1df02
	beq.w	loc_1df1a                           	; 1df06
	move.w	print_x,d0                        	; 1df0a
	move.w	print_y,d1                        	; 1df10
	jsr	glyph_draw(pc)                       	; 1df16

loc_1df1a:
	addi.w	#$c,print_x                       	; 1df1a
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1df22
	rts	                                    	; 1df26

; Font 2: 12 x 32, from two pictures
print_tall:
	move.w	d0,d2                               	; 1df28
	jsr	font_index(pc)                       	; 1df2a
	move.w	d2,d3                               	; 1df2e
	ext.l	d3                                  	; 1df30
	divu.w	#$14,d3                             	; 1df32
	move.l	d3,d2                               	; 1df36
	mulu.w	#$28,d3                             	; 1df38
	swap	d2                                  	; 1df3c
	add.w	d3,d2                               	; 1df3e
	addi.w	#$3c,d2                             	; 1df40
	move.w	print_x,d0                        	; 1df44
	move.w	print_y,d1                        	; 1df4a
	move.w	print_style,d3                        	; 1df50
	lsr.w	#$4,d3                              	; 1df56
	andi.w	#$f,d3                              	; 1df58
	beq.w	loc_1df88                           	; 1df5c
	addi.w	#$1,d0                              	; 1df60
	addi.w	#$1,d1                              	; 1df64
	jsr	glyph_draw(pc)                       	; 1df68
	move.w	print_style,d3                        	; 1df6c
	lsr.w	#$4,d3                              	; 1df72
	andi.w	#$f,d3                              	; 1df74
	addi.w	#$10,d1                             	; 1df78
	addi.w	#$14,d2                             	; 1df7c
	jsr	glyph_draw(pc)                       	; 1df80
	subi.w	#$14,d2                             	; 1df84

loc_1df88:
	move.w	print_style,d3                        	; 1df88
	andi.w	#$f,d3                              	; 1df8e
	beq.w	loc_1dfbc                           	; 1df92
	move.w	print_x,d0                        	; 1df96
	move.w	print_y,d1                        	; 1df9c
	jsr	glyph_draw(pc)                       	; 1dfa2
	move.w	print_style,d3                        	; 1dfa6
	andi.w	#$f,d3                              	; 1dfac
	addi.w	#$10,d1                             	; 1dfb0
	addi.w	#$14,d2                             	; 1dfb4
	jsr	glyph_draw(pc)                       	; 1dfb8

loc_1dfbc:
	addi.w	#$c,print_x                       	; 1dfbc
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1dfc4
	rts	                                    	; 1dfc8

; Font 3: to the Atari ST's printer. The code is still here but skipped
print_st_printer:
	bra.w	loc_1dfde                           	; 1dfca
		; skipped by the BRA above. Atari ST: GEMDOS function 5 (Cprnout) sends the character to the printer
	move.w	d0,-(a7)                            	; 1dfce
	move.w	#$5,-(a7)                           	; 1dfd0
	trap	#$1                                 	; 1dfd4
	addq.l	#$4,a7                              	; 1dfd6
	tst.w	d0                                  	; 1dfd8
	beq.w	loc_1dfe4                           	; 1dfda

loc_1dfde:
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1dfde
	rts	                                    	; 1dfe2

loc_1dfe4:
	jmp	fatal_exit                          	; 1dfe4

; Font 4: stores the character at A3 and moves A3 on
print_to_memory:
	move.b	d0,(a3)+                            	; 1dfea
	move.l	a3,print_memory_pos                        	; 1dfec
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1dff2
	movea.l	print_memory_pos,a3                        	; 1dff6
	rts	                                    	; 1dffc

; Prints the text at A4 up to the 0. Returns A4 after it
print_string:
	move.w	d0,-(a7)                            	; 1dffe

loc_1e000:
	move.b	(a4)+,d0                            	; 1e000
	beq.w	loc_1e00e                           	; 1e002
	ext.w	d0                                  	; 1e006
	jsr	print_char(pc)                       	; 1e008
	bra.s	loc_1e000                           	; 1e00c

loc_1e00e:
	move.w	(a7)+,d0                            	; 1e00e
	rts	                                    	; 1e010

; Prints D0, up to 5 digits. The high half of the style's low byte is the least number of digits
print_number:
	move.b	print_style,d4                        	; 1e012
	ext.w	d4                                  	; 1e018
	lsr.w	#$4,d4                              	; 1e01a
	move.w	d0,d3                               	; 1e01c
	move.w	#$5,d1                              	; 1e01e
	move.w	#$2710,d2                           	; 1e022

loc_1e026:
	move.w	d3,d0                               	; 1e026
	ext.l	d0                                  	; 1e028
	divu.w	d2,d0                               	; 1e02a
	move.l	d0,d3                               	; 1e02c
	swap	d3                                  	; 1e02e
	tst.w	d0                                  	; 1e030
	bne.w	loc_1e04c                           	; 1e032
	cmp.w	d4,d1                               	; 1e036
	ble.w	loc_1e050                           	; 1e038
	cmpi.w	#$1,d1                              	; 1e03c
	beq.w	loc_1e050                           	; 1e040
	move.w	#$20,d0                             	; 1e044
	bra.w	loc_1e054                           	; 1e048

loc_1e04c:
	move.w	#$0,d1                              	; 1e04c

loc_1e050:
	addi.w	#$30,d0                             	; 1e050

loc_1e054:
	jsr	print_char(pc)                       	; 1e054
	subi.w	#$1,d1                              	; 1e058
	ext.l	d2                                  	; 1e05c
	divu.w	#$a,d2                              	; 1e05e
	tst.w	d2                                  	; 1e062
	bne.s	loc_1e026                           	; 1e064
	rts	                                    	; 1e066

; A4 = text number -> A4 = the text in the chosen language
get_text:
	movem.l	d0/a3,-(a7)                         	; 1e068
	move.w	language,d0                        	; 1e06c
	lsl.w	#$2,d0                              	; 1e072
	lea.l	text_tables,a3                      	; 1e074
	movea.l	(a3,d0.w),a3                        	; 1e07a
	move.w	a4,d0                               	; 1e07e
	lsl.w	#$2,d0                              	; 1e080
	movea.l	(a3,d0.w),a4                        	; 1e082
	movem.l	(a7)+,d0/a3                         	; 1e086
	rts	                                    	; 1e08a

; Not used. Like pixel_xor, but two pixels wide
pixel_pair_xor:
	tst.w	d0                                  	; 1e08c
	blt.w	loc_1e0dc                           	; 1e08e
	cmpi.w	#$140,d0                            	; 1e092
	bge.w	loc_1e0dc                           	; 1e096
	tst.w	d1                                  	; 1e09a
	blt.w	loc_1e0dc                           	; 1e09c
	cmpi.w	#$100,d1                            	; 1e0a0
	bge.w	loc_1e0dc                           	; 1e0a4
	mulu.w	#$a0,d1                             	; 1e0a8
	ext.l	d0                                  	; 1e0ac
	divu.w	#$10,d0                             	; 1e0ae
	lsl.w	#$1,d0                              	; 1e0b2
	add.w	d0,d1                               	; 1e0b4
	movea.l	players_layer,a2                        	; 1e0b6
	adda.l	d1,a2                               	; 1e0bc
	swap	d0                                  	; 1e0be
	move.w	#$c000,d1                           	; 1e0c0
	lsr.w	d0,d1                               	; 1e0c4
	tst.w	d2                                  	; 1e0c6
	beq.w	loc_1e0dc                           	; 1e0c8

loc_1e0cc:
	lsr.b	#$1,d2                              	; 1e0cc
	bcc.w	loc_1e0d4                           	; 1e0ce
	eor.w	d1,(a2)                             	; 1e0d2

loc_1e0d4:
	adda.w	#$28,a2                             	; 1e0d4
	tst.b	d2                                  	; 1e0d8
	bne.s	loc_1e0cc                           	; 1e0da

loc_1e0dc:
	rts	                                    	; 1e0dc

; Flips the pixel at D0, D1 in the planes set in D2. Outside 320 x 256 does nothing
pixel_xor:
	tst.w	d0                                  	; 1e0de
	blt.w	loc_1e12e                           	; 1e0e0
	cmpi.w	#$140,d0                            	; 1e0e4
	bge.w	loc_1e12e                           	; 1e0e8
	tst.w	d1                                  	; 1e0ec
	blt.w	loc_1e12e                           	; 1e0ee
	cmpi.w	#$100,d1                            	; 1e0f2
	bge.w	loc_1e12e                           	; 1e0f6
	mulu.w	#$a0,d1                             	; 1e0fa
	ext.l	d0                                  	; 1e0fe
	divu.w	#$10,d0                             	; 1e100
	lsl.w	#$1,d0                              	; 1e104
	add.w	d0,d1                               	; 1e106
	movea.l	players_layer,a2                        	; 1e108
	adda.l	d1,a2                               	; 1e10e
	swap	d0                                  	; 1e110
	move.w	#$8000,d1                           	; 1e112
	lsr.w	d0,d1                               	; 1e116
	tst.w	d2                                  	; 1e118
	beq.w	loc_1e12e                           	; 1e11a

loc_1e11e:
	lsr.b	#$1,d2                              	; 1e11e
	bcc.w	loc_1e126                           	; 1e120
	eor.w	d1,(a2)                             	; 1e124

loc_1e126:
	adda.w	#$28,a2                             	; 1e126
	tst.b	d2                                  	; 1e12a
	bne.s	loc_1e11e                           	; 1e12c

loc_1e12e:
	rts	                                    	; 1e12e

; Horizontal line of D3 pixels from D0, D1, planes D2. One pixel at a time
hline_xor:
	movem.w	d0-d4,-(a7)                         	; 1e130
	subq.w	#$1,d3                              	; 1e134

loc_1e136:
	movem.w	d0-d2,-(a7)                         	; 1e136
	jsr	pixel_xor(pc)                       	; 1e13a
	movem.w	(a7)+,d0-d2                         	; 1e13e
	addi.w	#$1,d0                              	; 1e142
	dbra	d3,loc_1e136                        	; 1e146
	movem.w	(a7)+,d0-d4                         	; 1e14a
	rts	                                    	; 1e14e

; Vertical line of D3 pixels
vline_xor:
	movem.w	d0-d4,-(a7)                         	; 1e150
	subq.w	#$1,d3                              	; 1e154

loc_1e156:
	movem.w	d0-d2,-(a7)                         	; 1e156
	jsr	pixel_xor(pc)                       	; 1e15a
	movem.w	(a7)+,d0-d2                         	; 1e15e
	addi.w	#$1,d1                              	; 1e162
	dbra	d3,loc_1e156                        	; 1e166
	movem.w	(a7)+,d0-d4                         	; 1e16a
	rts	                                    	; 1e16e

; Box at D0, D1, width D3, height D4, planes D2. A second call removes it
box_draw_xor:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1e170
	jsr	hline_xor(pc)                       	; 1e174
	add.w	d4,d1                               	; 1e178
	jsr	hline_xor(pc)                       	; 1e17a
	sub.w	d4,d1                               	; 1e17e
	move.w	d3,d5                               	; 1e180
	move.w	d4,d3                               	; 1e182
	jsr	vline_xor(pc)                       	; 1e184
	add.w	d5,d0                               	; 1e188
	jsr	vline_xor(pc)                       	; 1e18a
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1e18e
	rts	                                    	; 1e192

; Not used. Stops with $FF88EE8F in D0, a number to look for in a debugger
debug_stop:
	move.l	#$ff88ee8f,d0                       	; 1e194
	jmp	fatal_exit                          	; 1e19a

; Not used. Jumps to scroll_test
start_scroll_test:
	jmp	scroll_test                           	; 1e1a0

; Not used. The same as wait_26_frames
wait_26_frames_2:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1e1a6
	move.w	#$19,d0                             	; 1e1aa

loc_1e1ae:
	jsr	wait_vblank                         	; 1e1ae
	dbra	d0,loc_1e1ae                        	; 1e1b4
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1e1b8
	rts	                                    	; 1e1bc
