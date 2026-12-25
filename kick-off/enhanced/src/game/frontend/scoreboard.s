; scoreboard.s - menu scoreboard screen, menu selection, toss, referee and formation screens


board_clear:
	movem.l	d0-d2,-(a7)                         	; 1bb5a
	move.w	#$104,print_style                     	; 1bb5e
	move.w	#$7,d2                              	; 1bb66

loc_1bb6a:
	move.w	#$0,d0                              	; 1bb6a
	move.w	d2,d1                               	; 1bb6e
	mulu.w	#$c,d0                              	; 1bb70
	addi.w	#$15,d0                             	; 1bb74
	mulu.w	#$10,d1                             	; 1bb78
	addi.w	#$1c,d1                             	; 1bb7c
	move.w	d0,print_x                        	; 1bb80
	move.w	d1,print_y                        	; 1bb86
	lea.l	board_blank_line,a4                        	; 1bb8c
	jsr	print_string                        	; 1bb92
	bra.w	loc_1bbb4                           	; 1bb98

; 23 blanks (the font has no picture for #), printed over a row to clear it
board_blank_line:
	dc.b	'#######################',0

loc_1bbb4:
	dbra	d2,loc_1bb6a                        	; 1bbb4
	movem.l	(a7)+,d0-d2                         	; 1bbb8
	rts	                                    	; 1bbbc

; Clears D1 rows of the scoreboard from row D0 (counting from 0, so D1 + 1 rows)
board_clear_rows:
	movem.l	d0-d3,-(a7)                         	; 1bbbe
	move.w	#$104,print_style                     	; 1bbc2
	move.w	d1,d2                               	; 1bbca
	move.w	d0,d3                               	; 1bbcc

loc_1bbce:
	move.w	#$0,d0                              	; 1bbce
	move.w	d3,d1                               	; 1bbd2
	mulu.w	#$c,d0                              	; 1bbd4
	addi.w	#$15,d0                             	; 1bbd8
	mulu.w	#$10,d1                             	; 1bbdc
	addi.w	#$1c,d1                             	; 1bbe0
	move.w	d0,print_x                        	; 1bbe4
	move.w	d1,print_y                        	; 1bbea
	lea.l	board_blank_line_2,a4                        	; 1bbf0
	jsr	print_string                        	; 1bbf6
	bra.w	loc_1bc18                           	; 1bbfc

; The same again, for board_clear_rows
board_blank_line_2:
	dc.b	'#######################',0

loc_1bc18:
	addq.w	#$1,d3                              	; 1bc18
	dbra	d2,loc_1bbce                        	; 1bc1a
	movem.l	(a7)+,d0-d3                         	; 1bc1e
	rts	                                    	; 1bc22

; D0 = colour, D5 = target: moves red, green and blue of D0 one step nearer
fade_colour_step:
	move.w	d0,d6                               	; 1bc24
	move.w	d5,d7                               	; 1bc26
	andi.w	#$f,d6                              	; 1bc28
	andi.w	#$f,d7                              	; 1bc2c
	cmp.w	d6,d7                               	; 1bc30
	beq.w	loc_1bc42                           	; 1bc32
	bgt.w	loc_1bc40                           	; 1bc36
	subq.w	#$1,d0                              	; 1bc3a
	bra.w	loc_1bc42                           	; 1bc3c

loc_1bc40:
	addq.w	#$1,d0                              	; 1bc40

loc_1bc42:
	move.w	d0,d6                               	; 1bc42
	move.w	d5,d7                               	; 1bc44
	andi.w	#$f0,d6                             	; 1bc46
	andi.w	#$f0,d7                             	; 1bc4a
	cmp.w	d6,d7                               	; 1bc4e
	beq.w	loc_1bc64                           	; 1bc50
	bgt.w	loc_1bc60                           	; 1bc54
	subi.w	#$10,d0                             	; 1bc58
	bra.w	loc_1bc64                           	; 1bc5c

loc_1bc60:
	addi.w	#$10,d0                             	; 1bc60

loc_1bc64:
	move.w	d0,d6                               	; 1bc64
	move.w	d5,d7                               	; 1bc66
	andi.w	#$f00,d6                            	; 1bc68
	andi.w	#$f00,d7                            	; 1bc6c
	cmp.w	d6,d7                               	; 1bc70
	beq.w	loc_1bc86                           	; 1bc72
	bgt.w	loc_1bc82                           	; 1bc76
	subi.w	#$100,d0                            	; 1bc7a
	bra.w	loc_1bc86                           	; 1bc7e

loc_1bc82:
	addi.w	#$100,d0                            	; 1bc82

loc_1bc86:
	rts	                                    	; 1bc86

; Fades to target_palette
fade_to_palette:
	movem.l	d0-d7/a0-a3,-(a7)                   	; 1bc88
	lea.l	target_palette,a2                        	; 1bc8c
	jsr	fade_to                           	; 1bc92
	movem.l	(a7)+,d0-d7/a0-a3                   	; 1bc98
	rts	                                    	; 1bc9c

; Fades the 16 colours to the palette at A2, one step at a time, fade_speed + 1 frames each. Returns when all are there
fade_to:
	move.w	#$10,d2                             	; 1bc9e
	move.w	#$f,d3                              	; 1bca2

loc_1bca6:
	lea.l	current_palette,a3                        	; 1bca6
	move.w	d3,d4                               	; 1bcac
	lsl.w	#$1,d4                              	; 1bcae
	move.w	(a2,d4.w),d5                        	; 1bcb0
	move.w	(a3,d4.w),d0                        	; 1bcb4
	jsr	fade_colour_step(pc)                       	; 1bcb8
	cmp.w	d0,d5                               	; 1bcbc
	bne.w	loc_1bcc4                           	; 1bcbe
	subq.w	#$1,d2                              	; 1bcc2

loc_1bcc4:
	move.w	d0,(a3,d4.w)                        	; 1bcc4
	lea.l	(custom+color).l,a3                 	; 1bcc8
	move.w	d0,(a3,d4.w)                        	; 1bcce
	dbra	d3,loc_1bca6                        	; 1bcd2
	move.w	fade_speed,d4                        	; 1bcd6

loc_1bcdc:
	jsr	wait_vblank                         	; 1bcdc
	dbra	d4,loc_1bcdc                        	; 1bce2
	tst.w	d2                                  	; 1bce6
	bne.s	fade_to                           	; 1bce8
	rts	                                    	; 1bcea

; Copies 16 colours from A2 to target_palette. Does not show them
set_fade_palette:
	move.w	#$f,d0                              	; 1bcec
	lea.l	target_palette,a3                        	; 1bcf0

loc_1bcf6:
	move.w	(a2)+,(a3)+                         	; 1bcf6
	dbra	d0,loc_1bcf6                        	; 1bcf8
	rts	                                    	; 1bcfc

; Fades to black, loads the IFF picture named by A2 into the second half of menu_memory, unpacks it to the first half and shows it black. Follow with fade_to_palette
load_menu_picture:
	move.w	#$2,fade_speed                       	; 1bcfe
	move.l	a2,-(a7)                            	; 1bd06
	lea.l	black_palette,a2                        	; 1bd08
	jsr	fade_to(pc)                       	; 1bd0e
	jsr	hook_empty_2(pc)                       	; 1bd12
	movea.l	(a7)+,a2                            	; 1bd16

loc_1bd18:
	move.l	a2,d1                               	; 1bd18
	movea.l	menu_memory,a4                        	; 1bd2e
	adda.l	#$9c40,a4                           	; 1bd34
	move.l	a4,d2                               	; 1bd3a
	jsr	load_file
	movea.l	a4,a2                               	; 1bd5a
	move.w	#$f,d3                              	; 1bd5c
	lea.l	target_palette,a3                        	; 1bd60
	jsr	iff_palette                         	; 1bd66
	adda.l	#$118,a4                            	; 1bd6c
	movea.l	menu_memory,a3                        	; 1bd72
	move.l	#$a000,d3                           	; 1bd78
	jsr	iff_unpack                          	; 1bd7e
	movea.l	menu_memory,a2                        	; 1bd84
	move.l	a2,gb_players_layer(a6)             	; 1bd8a
	move.l	a2,print_screen                        	; 1bd8e
	jsr	show_screen_4pl                     	; 1bd94
	rts	                                    	; 1bd9a

; Fades out, shows the empty scoreboard and fades it in. Text now goes to it
show_scoreboard:
	lea.l	black_palette,a2                        	; 1bd9c
	jsr	fade_to(pc)                       	; 1bda2
	movea.l	scoreboard_picture,a2                        	; 1bda6
	jsr	set_fade_palette(pc)                       	; 1bdac
	move.l	a2,gb_players_layer(a6)             	; 1bdb0
	move.l	a2,print_screen                        	; 1bdb4
	jsr	show_screen_4pl                     	; 1bdba
	move.w	#$4881,diwstrt(a4)                  	; 1bdc0
	move.w	#$10c1,diwstop(a4)                  	; 1bdc6
	jsr	board_clear(pc)                       	; 1bdcc
	jsr	fade_to_palette(pc)                       	; 1bdd0
	rts	                                    	; 1bdd4

; Fades the text colours (2, 3 and 10) to the board's own colour 4, so text can be printed unseen
board_dim:
	move.w	target_colour4,target_colour2                 	; 1bdd6
	move.w	target_colour4,target_colour3                 	; 1bde0
	move.w	target_colour4,target_colour10                 	; 1bdea
	jsr	fade_to_palette(pc)                       	; 1bdf4
	rts	                                    	; 1bdf8

; Prints the text at A4 in the middle of the scoreboard's 23 columns
print_centred:
	moveq	#-1,d0                              	; 1bdfa
	move.l	a4,-(a7)                            	; 1bdfc

loc_1bdfe:
	addq.w	#$1,d0                              	; 1bdfe
	tst.b	(a4)+                               	; 1be00
	bne.s	loc_1bdfe                           	; 1be02
	movea.l	(a7)+,a4                            	; 1be04
	move.w	#$17,d1                             	; 1be06
	sub.w	d0,d1                               	; 1be0a
	mulu.w	#$6,d1                              	; 1be0c
	addi.w	#$15,d1                             	; 1be10
	move.w	d1,print_x                        	; 1be14
	jsr	print_string                        	; 1be1a
	rts	                                    	; 1be20

; Prints choice D0 of the list at A2 in print_style
menu_print_item:
	movem.l	d0-d1/a2,-(a7)                      	; 1be22

loc_1be26:
	tst.w	d0                                  	; 1be26
	beq.w	loc_1be34                           	; 1be28
	addq.l	#$2,a2                              	; 1be2c
	addq.l	#$1,a2                              	; 1be2e
	subq.w	#$1,d0                              	; 1be30
	bra.s	loc_1be26                           	; 1be32

loc_1be34:
	move.b	(a2)+,d0                            	; 1be34
	move.b	(a2)+,d1                            	; 1be36
	ext.w	d0                                  	; 1be38
	ext.w	d1                                  	; 1be3a
	tst.w	d0                                  	; 1be3c
	bpl.w	loc_1be76                           	; 1be3e
	move.w	d0,d0                               	; 1be42
	move.w	d1,d1                               	; 1be44
	mulu.w	#$c,d0                              	; 1be46
	addi.w	#$15,d0                             	; 1be4a
	mulu.w	#$10,d1                             	; 1be4e
	addi.w	#$1c,d1                             	; 1be52
	move.w	d0,print_x                        	; 1be56
	move.w	d1,print_y                        	; 1be5c
	move.b	(a2)+,d0                            	; 1be62
	ext.w	d0                                  	; 1be64
	movea.w	d0,a4                               	; 1be66
	jsr	get_text                           	; 1be68
	jsr	print_centred(pc)                       	; 1be6e
	bra.w	loc_1bea8                           	; 1be72

loc_1be76:
	move.w	d0,d0                               	; 1be76
	move.w	d1,d1                               	; 1be78
	mulu.w	#$c,d0                              	; 1be7a
	addi.w	#$15,d0                             	; 1be7e
	mulu.w	#$10,d1                             	; 1be82
	addi.w	#$1c,d1                             	; 1be86
	move.w	d0,print_x                        	; 1be8a
	move.w	d1,print_y                        	; 1be90
	move.b	(a2)+,d0                            	; 1be96
	ext.w	d0                                  	; 1be98
	movea.w	d0,a4                               	; 1be9a
	jsr	get_text                           	; 1be9c
	jsr	print_string                        	; 1bea2

loc_1bea8:
	movea.l	d2,a4                               	; 1bea8
	movem.l	(a7)+,d0-d1/a2                      	; 1beaa
	rts	                                    	; 1beae

; Prints the headings and all choices of menu A2, and fades in the headings. Returns A2 at the list of choices
menu_print:
	move.l	d0,-(a7)                            	; 1beb0
	move.w	(a2)+,d7                            	; 1beb2

loc_1beb4:
	move.w	(a2)+,d2                            	; 1beb4
	move.w	d2,d0                               	; 1beb6
	move.w	(a2)+,d1                            	; 1beb8
	mulu.w	#$c,d0                              	; 1beba
	addi.w	#$15,d0                             	; 1bebe
	mulu.w	#$10,d1                             	; 1bec2
	addi.w	#$1c,d1                             	; 1bec6
	move.w	d0,print_x                        	; 1beca
	move.w	d1,print_y                        	; 1bed0
	move.w	(a2)+,print_style                     	; 1bed6
	move.w	(a2)+,d0                            	; 1bedc
	movea.w	d0,a4                               	; 1bede
	jsr	get_text                           	; 1bee0
	tst.w	d2                                  	; 1bee6
	bmi.w	loc_1bef6                           	; 1bee8
	jsr	print_string                        	; 1beec
	bra.w	loc_1befa                           	; 1bef2

loc_1bef6:
	jsr	print_centred(pc)                       	; 1bef6

loc_1befa:
	dbra	d7,loc_1beb4                        	; 1befa
	move.w	#$f00,target_colour2                     	; 1befe
	jsr	fade_to_palette(pc)                       	; 1bf06
	move.w	#$103,print_style                     	; 1bf0a
	move.l	a2,-(a7)                            	; 1bf12
	move.b	(a2)+,d0                            	; 1bf14
	ext.w	d0                                  	; 1bf16

loc_1bf18:
	jsr	menu_print_item(pc)                       	; 1bf18
	dbra	d0,loc_1bf18                        	; 1bf1c
	movea.l	(a7)+,a2                            	; 1bf20
	move.l	(a7)+,d0                            	; 1bf22
	rts	                                    	; 1bf24

; A2 = menu (docs/DATA.md), A3 = joystick, D0 = first choice. Returns the choice in D0
menu_select:
	move.w	#$1,fade_speed                       	; 1bf26
	jsr	board_dim(pc)                       	; 1bf2e
	jsr	board_clear(pc)                       	; 1bf32

; Shows menu A2 on the board as it is and waits for a choice. A3 = joystick, D0 = choice to start on. Returns D0
menu_select_shown:
	jsr	menu_print(pc)                       	; 1bf36
	move.b	(a2)+,d7                            	; 1bf3a
	ext.w	d7                                  	; 1bf3c
	move.w	#$10a,print_style                     	; 1bf3e
	jsr	menu_print_item(pc)                       	; 1bf46
	move.w	#$f0,target_colour3                      	; 1bf4a
	move.w	#$ff0,target_colour10                     	; 1bf52
	jsr	fade_to_palette(pc)                       	; 1bf5a
	move.w	#$ffff,menu_last_stick                    	; 1bf5e

; Loop until the stick moves up or down, or FIRE is down. Calls random each time round, so how long you wait decides the match
menu_wait:
	jsr	random                              	; 1bf66
	jsr	joystick_read                       	; 1bf6c
	move.w	(a3),d1                             	; 1bf72
	cmp.w	menu_last_stick,d1                        	; 1bf74
	beq.w	menu_fire_test                           	; 1bf7a
	move.w	d1,menu_last_stick                        	; 1bf7e
	move.w	d1,d2                               	; 1bf84
	andi.w	#$3,d2                              	; 1bf86
	bne.w	menu_fire_test                           	; 1bf8a
	move.w	#$103,print_style                     	; 1bf8e
	jsr	menu_print_item(pc)                       	; 1bf96
	andi.w	#$4,d1                              	; 1bf9a
	lsr.w	#$1,d1                              	; 1bf9e
	subi.w	#$1,d1                              	; 1bfa0
	add.w	d1,d0                               	; 1bfa4
	bpl.w	loc_1bfae                           	; 1bfa6
	move.w	#$0,d0                              	; 1bfaa

loc_1bfae:
	cmp.w	d7,d0                               	; 1bfae
	ble.w	loc_1bfb6                           	; 1bfb0
	move.w	d7,d0                               	; 1bfb4

loc_1bfb6:
	move.w	#$10a,print_style                     	; 1bfb6
	jsr	menu_print_item(pc)                       	; 1bfbe

; FIRE chooses at once, even if it was already down
menu_fire_test:
	tst.w	js_fire(a3)                         	; 1bfc2
	bpl.s	menu_wait                           	; 1bfc6
	move.w	target_colour4,target_colour3                 	; 1bfc8
	jsr	fade_to_palette(pc)                       	; 1bfd2
	rts	                                    	; 1bfd6

; Prints both names and the score at the top of an empty board
show_score:
	jsr	board_dim(pc)                       	; 1bfd8
	jsr	board_clear(pc)                       	; 1bfdc
	move.w	#$2,d0                              	; 1bfe0
	move.w	#$0,d1                              	; 1bfe4
	mulu.w	#$c,d0                              	; 1bfe8
	addi.w	#$15,d0                             	; 1bfec
	mulu.w	#$10,d1                             	; 1bff0
	addi.w	#$1c,d1                             	; 1bff4
	move.w	d0,print_x                        	; 1bff8
	move.w	d1,print_y                        	; 1bffe
	move.w	#$103,print_style                     	; 1c004
	movea.l	name_a,a4                        	; 1c00c
	jsr	print_string                        	; 1c012
	move.w	#$2,d0                              	; 1c018
	move.w	#$1,d1                              	; 1c01c
	mulu.w	#$c,d0                              	; 1c020
	addi.w	#$15,d0                             	; 1c024
	mulu.w	#$10,d1                             	; 1c028
	addi.w	#$1c,d1                             	; 1c02c
	move.w	d0,print_x                        	; 1c030
	move.w	d1,print_y                        	; 1c036
	movea.l	name_b,a4                        	; 1c03c
	jsr	print_string                        	; 1c042
	move.w	#$11,d0                             	; 1c048
	move.w	#$0,d1                              	; 1c04c
	mulu.w	#$c,d0                              	; 1c050
	addi.w	#$15,d0                             	; 1c054
	mulu.w	#$10,d1                             	; 1c058
	addi.w	#$1c,d1                             	; 1c05c
	move.w	d0,print_x                        	; 1c060
	move.w	d1,print_y                        	; 1c066
	move.w	gb_score_a(a6),d0                   	; 1c06c
	jsr	print_number                        	; 1c070
	move.w	#$11,d0                             	; 1c076
	move.w	#$1,d1                              	; 1c07a
	mulu.w	#$c,d0                              	; 1c07e
	addi.w	#$15,d0                             	; 1c082
	mulu.w	#$10,d1                             	; 1c086
	addi.w	#$1c,d1                             	; 1c08a
	move.w	d0,print_x                        	; 1c08e
	move.w	d1,print_y                        	; 1c094
	move.w	gb_score_b(a6),d0                   	; 1c09a
	jsr	print_number                        	; 1c09e
	move.w	#$f00,target_colour2                     	; 1c0a4
	move.w	#$f0,target_colour3                      	; 1c0ac
	move.w	#$ff0,target_colour10                     	; 1c0b4
	jsr	fade_to_palette(pc)                       	; 1c0bc
	rts	                                    	; 1c0c0

; Picks one of the 16 referees, prints his name and copies his four numbers
referee_choose:
	jsr	board_dim(pc)                       	; 1c0c2
	jsr	board_clear(pc)                       	; 1c0c6
	move.w	#$0,d0                              	; 1c0ca
	move.w	#$0,d1                              	; 1c0ce
	mulu.w	#$c,d0                              	; 1c0d2
	addi.w	#$15,d0                             	; 1c0d6
	mulu.w	#$10,d1                             	; 1c0da
	addi.w	#$1c,d1                             	; 1c0de
	move.w	d0,print_x                        	; 1c0e2
	move.w	d1,print_y                        	; 1c0e8
	move.w	#$102,print_style                     	; 1c0ee
		; text 50: REFEREE:
	movea.w	#$32,a4                             	; 1c0f6
	jsr	get_text                           	; 1c0fa
	jsr	print_centred(pc)                       	; 1c100
	move.w	#$0,d0                              	; 1c104
	move.w	#$1,d1                              	; 1c108
	mulu.w	#$c,d0                              	; 1c10c
	addi.w	#$15,d0                             	; 1c110
	mulu.w	#$10,d1                             	; 1c114
	addi.w	#$1c,d1                             	; 1c118
	move.w	d0,print_x                        	; 1c11c
	move.w	d1,print_y                        	; 1c122
	move.w	#$103,print_style                     	; 1c128
	jsr	random                              	; 1c130
	move.w	rnd_seed,d0                         	; 1c136
	andi.l	#$ffff,d0                           	; 1c13c
	divu.w	#$10,d0                             	; 1c142
	swap	d0                                  	; 1c146
	lsl.w	#$2,d0                              	; 1c148
	lea.l	referee_table,a2                    	; 1c14a
	movea.l	(a2,d0.w),a4                        	; 1c150
	move.w	(a4)+,referee_limit                     	; 1c154
	move.w	(a4)+,referee_after_card                     	; 1c15a
	move.w	(a4)+,referee_after_letoff                     	; 1c160
	move.w	(a4)+,referee_foul_chance                     	; 1c166
	jsr	print_centred(pc)                       	; 1c16c
	rts	                                    	; 1c170

; Shows the referee, then a random side wins the toss
toss:
	jsr	referee_choose(pc)                  	; 1c172
	movea.l	name_a,a4                        	; 1c176
	move.l	gb_joystick_a(a6),d6                	; 1c17c
	move.w	#$0,d5                              	; 1c180
	jsr	random                              	; 1c184
	move.w	rnd_seed,d0                         	; 1c18a
	andi.l	#$ffff,d0                           	; 1c190
	divu.w	#$64,d0                             	; 1c196
	swap	d0                                  	; 1c19a
	cmpi.w	#$32,d0                             	; 1c19c
	bge.w	loc_1c1b2                           	; 1c1a0
	movea.l	name_b,a4                        	; 1c1a4
	move.l	gb_joystick_b(a6),d6                	; 1c1aa
	move.w	#$1,d5                              	; 1c1ae

loc_1c1b2:
	move.w	#$2,d0                              	; 1c1b2
	move.w	#$2,d1                              	; 1c1b6
	mulu.w	#$c,d0                              	; 1c1ba
	addi.w	#$15,d0                             	; 1c1be
	mulu.w	#$10,d1                             	; 1c1c2
	addi.w	#$1c,d1                             	; 1c1c6
	move.w	d0,print_x                        	; 1c1ca
	move.w	d1,print_y                        	; 1c1d0
	move.w	#$102,print_style                     	; 1c1d6
	jsr	print_string                        	; 1c1de
	move.w	#$2,d0                              	; 1c1e4
	move.w	#$3,d1                              	; 1c1e8
	mulu.w	#$c,d0                              	; 1c1ec
	addi.w	#$15,d0                             	; 1c1f0
	mulu.w	#$10,d1                             	; 1c1f4
	addi.w	#$1c,d1                             	; 1c1f8
	move.w	d0,print_x                        	; 1c1fc
	move.w	d1,print_y                        	; 1c202
		; text 19: WINS THE TOSS
	movea.w	#$13,a4                             	; 1c208
	jsr	get_text                           	; 1c20c
	jsr	print_centred(pc)                       	; 1c212
	tst.l	d6                                  	; 1c216
	bne.w	toss_choose                           	; 1c218
	move.w	d5,gb_kick_off_team(a6)             	; 1c21c
	eori.w	#$1,gb_kick_off_team(a6)            	; 1c220
	jsr	random                              	; 1c226
	move.w	rnd_seed,d0                         	; 1c22c
	andi.l	#$ffff,d0                           	; 1c232
	divu.w	#$2,d0                              	; 1c238
	swap	d0                                  	; 1c23c
	move.w	d0,gb_ends_swapped(a6)              	; 1c23e
	move.w	gb_kick_off_team(a6),first_kick_off 	; 1c242
	move.w	#$96,d2                             	; 1c24a
	jsr	wait_frames(pc)                       	; 1c24e
	rts	                                    	; 1c252

; The winner chooses the end (his own joystick, or the computer at random). The other side kicks off. Sets ends_swapped, kick_off_team
toss_choose:
	lea.l	menu_toss,a2                        	; 1c254
	movea.l	d6,a3                               	; 1c25a
	clr.w	d0                                  	; 1c25c
	jsr	menu_select_shown(pc)                       	; 1c25e
	move.w	d5,gb_ends_swapped(a6)              	; 1c262
	tst.w	d0                                  	; 1c266
	beq.w	loc_1c272                           	; 1c268
	eori.w	#$1,gb_ends_swapped(a6)             	; 1c26c

loc_1c272:
	move.w	d5,gb_kick_off_team(a6)             	; 1c272
	eori.w	#$1,gb_kick_off_team(a6)            	; 1c276
	move.w	gb_kick_off_team(a6),first_kick_off 	; 1c27c
	rts	                                    	; 1c284

; Both formations, before each half. The computer picks at random, but keeps its own if it is winning
choose_formations:
	jsr	show_score(pc)                       	; 1c286
	tst.l	gb_joystick_a(a6)                   	; 1c28a
	bne.w	formation_a_choose                           	; 1c28e
	move.w	gb_score_a(a6),d0                   	; 1c292
	cmp.w	gb_score_b(a6),d0                   	; 1c296
	bgt.w	loc_1c312                           	; 1c29a
	jsr	random                              	; 1c29e
	move.w	rnd_seed,d0                         	; 1c2a4
	andi.l	#$ffff,d0                           	; 1c2aa
	divu.w	#$4,d0                              	; 1c2b0
	swap	d0                                  	; 1c2b4
	move.w	d0,gb_formation_a(a6)               	; 1c2b6
	bra.w	loc_1c312                           	; 1c2ba

; Team A has a joystick: he chooses
formation_a_choose:
	movea.l	name_a,a4                        	; 1c2be
	move.w	#$4,d0                              	; 1c2c4
	move.w	#$4,d1                              	; 1c2c8
	mulu.w	#$c,d0                              	; 1c2cc
	addi.w	#$15,d0                             	; 1c2d0
	mulu.w	#$10,d1                             	; 1c2d4
	addi.w	#$1c,d1                             	; 1c2d8
	move.w	d0,print_x                        	; 1c2dc
	move.w	d1,print_y                        	; 1c2e2
	move.w	#$102,print_style                     	; 1c2e8
	jsr	print_centred(pc)                       	; 1c2f0
	lea.l	menu_formation,a2                        	; 1c2f4
	movea.l	gb_joystick_a(a6),a3                	; 1c2fa
	move.w	choice_formation_a,d0                        	; 1c2fe
	jsr	menu_select_shown(pc)                       	; 1c304
	move.w	d0,choice_formation_a                        	; 1c308
	move.w	d0,gb_formation_a(a6)               	; 1c30e

loc_1c312:
	tst.l	gb_joystick_b(a6)                   	; 1c312
	bne.w	formation_b_choose                           	; 1c316
	move.w	gb_score_b(a6),d0                   	; 1c31a
	cmp.w	gb_score_a(a6),d0                   	; 1c31e
	bgt.w	loc_1c3a6                           	; 1c322
	jsr	random                              	; 1c326
	move.w	rnd_seed,d0                         	; 1c32c
	andi.l	#$ffff,d0                           	; 1c332
	divu.w	#$4,d0                              	; 1c338
	swap	d0                                  	; 1c33c
	move.w	d0,gb_formation_b(a6)               	; 1c33e
	bra.w	loc_1c3a6                           	; 1c342

; Team B has a joystick: he chooses
formation_b_choose:
	move.w	#$2,d0                              	; 1c346
	move.w	#$5,d1                              	; 1c34a
	jsr	board_clear_rows(pc)                       	; 1c34e
	movea.l	name_b,a4                        	; 1c352
	move.w	#$4,d0                              	; 1c358
	move.w	#$4,d1                              	; 1c35c
	mulu.w	#$c,d0                              	; 1c360
	addi.w	#$15,d0                             	; 1c364
	mulu.w	#$10,d1                             	; 1c368
	addi.w	#$1c,d1                             	; 1c36c
	move.w	d0,print_x                        	; 1c370
	move.w	d1,print_y                        	; 1c376
	move.w	#$102,print_style                     	; 1c37c
	jsr	print_centred(pc)                       	; 1c384
	lea.l	menu_formation,a2                        	; 1c388
	movea.l	gb_joystick_b(a6),a3                	; 1c38e
	move.w	choice_formation_b,d0                        	; 1c392
	jsr	menu_select_shown(pc)                       	; 1c398
	move.w	d0,choice_formation_b                        	; 1c39c
	move.w	d0,gb_formation_b(a6)               	; 1c3a2

loc_1c3a6:
	rts	                                    	; 1c3a6

; both halves, or match_simulate when no joystick is playing
play_match:
	tst.l	gb_joystick_a(a6)                   	; 1c3a8
	bne.w	loc_1c3ca                           	; 1c3ac
	tst.l	gb_joystick_b(a6)                   	; 1c3b0
	bne.w	loc_1c3ca                           	; 1c3b4
	jsr	match_simulate                           	; 1c3b8
	move.w	d0,gb_score_a(a6)                   	; 1c3be
	move.w	d1,gb_score_b(a6)                   	; 1c3c2
	bra.w	full_time_screen                           	; 1c3c6

loc_1c3ca:
	clr.w	gb_score_a(a6)                      	; 1c3ca
	clr.w	gb_score_b(a6)                      	; 1c3ce
	clr.l	gb_match_clock(a6)                  	; 1c3d2
	move.l	match_length,gb_match_end_time(a6)  	; 1c3d6
	clr.w	gb_formation_a(a6)                  	; 1c3de
	clr.w	gb_formation_b(a6)                  	; 1c3e2
	clr.w	gb_practice_mode(a6)                	; 1c3e6
	clr.w	gb_practice_penalties(a6)           	; 1c3ea
	move.w	#$2,fade_speed                       	; 1c3ee
	jsr	show_scoreboard(pc)                       	; 1c3f6
	jsr	toss(pc)                       	; 1c3fa
	jsr	choose_formations(pc)                       	; 1c3fe
	jsr	play_half                           	; 1c402
	move.w	#$2,fade_speed                       	; 1c408
	jsr	show_scoreboard(pc)                       	; 1c410
	jsr	show_score(pc)                       	; 1c414
	move.w	#$7,d0                              	; 1c418
	move.w	#$3,d1                              	; 1c41c
	mulu.w	#$c,d0                              	; 1c420
	addi.w	#$15,d0                             	; 1c424
	mulu.w	#$10,d1                             	; 1c428
	addi.w	#$1c,d1                             	; 1c42c
	move.w	d0,print_x                        	; 1c430
	move.w	d1,print_y                        	; 1c436
	move.w	#$102,print_style                     	; 1c43c
		; text 26: HALF TIME
	movea.w	#$1a,a4                             	; 1c444
	jsr	get_text                           	; 1c448
	jsr	print_centred(pc)                       	; 1c44e
	move.w	#$7,d0                              	; 1c452
	move.w	#$6,d1                              	; 1c456
	mulu.w	#$c,d0                              	; 1c45a
	addi.w	#$15,d0                             	; 1c45e
	mulu.w	#$10,d1                             	; 1c462
	addi.w	#$1c,d1                             	; 1c466
	move.w	d0,print_x                        	; 1c46a
	move.w	d1,print_y                        	; 1c470
	move.w	#$10a,print_style                     	; 1c476
		; text 27: CONTINUE
	movea.w	#$1b,a4                             	; 1c47e
	jsr	get_text                           	; 1c482
	jsr	print_centred(pc)                       	; 1c488
	jsr	wait_fire(pc)                       	; 1c48c
	jsr	choose_formations(pc)                       	; 1c490
	eori.w	#$1,gb_ends_swapped(a6)             	; 1c494
	move.w	first_kick_off,gb_kick_off_team(a6) 	; 1c49a
	eori.w	#$1,gb_kick_off_team(a6)            	; 1c4a2
	move.l	match_length,d0                        	; 1c4a8
	lsl.l	#$1,d0                              	; 1c4ae
	move.l	d0,gb_match_end_time(a6)            	; 1c4b0
	move.l	match_length,gb_match_clock(a6)     	; 1c4b4
	jsr	play_half                           	; 1c4bc

; Shows the score and the winner, or DRAW, and waits for FIRE
full_time_screen:
	move.w	#$2,fade_speed                       	; 1c4c2
	jsr	show_scoreboard(pc)                       	; 1c4ca
	jsr	show_score(pc)                       	; 1c4ce
	move.w	#$7,d0                              	; 1c4d2
	move.w	#$3,d1                              	; 1c4d6
	mulu.w	#$c,d0                              	; 1c4da
	addi.w	#$15,d0                             	; 1c4de
	mulu.w	#$10,d1                             	; 1c4e2
	addi.w	#$1c,d1                             	; 1c4e6
	move.w	d0,print_x                        	; 1c4ea
	move.w	d1,print_y                        	; 1c4f0
	move.w	#$102,print_style                     	; 1c4f6
		; text 25: FULL TIME
	movea.w	#$19,a4                             	; 1c4fe
	jsr	get_text                           	; 1c502
	jsr	print_centred(pc)                       	; 1c508
	move.w	#$6,d0                              	; 1c50c
	move.w	#$4,d1                              	; 1c510
	mulu.w	#$c,d0                              	; 1c514
	addi.w	#$15,d0                             	; 1c518
	mulu.w	#$10,d1                             	; 1c51c
	addi.w	#$1c,d1                             	; 1c520
	move.w	d0,print_x                        	; 1c524
	move.w	d1,print_y                        	; 1c52a
	move.w	gb_score_a(a6),d0                   	; 1c530
	cmp.w	gb_score_b(a6),d0                   	; 1c534
	beq.w	loc_1c5c2                           	; 1c538
	move.w	#$6,d0                              	; 1c53c
	move.w	#$5,d1                              	; 1c540
	mulu.w	#$c,d0                              	; 1c544
	addi.w	#$15,d0                             	; 1c548
	mulu.w	#$10,d1                             	; 1c54c
	addi.w	#$1c,d1                             	; 1c550
	move.w	d0,print_x                        	; 1c554
	move.w	d1,print_y                        	; 1c55a
	move.w	#$102,print_style                     	; 1c560
		; text 32: THE WINNERS
	movea.w	#$20,a4                             	; 1c568
	jsr	get_text                           	; 1c56c
	jsr	print_centred(pc)                       	; 1c572
	movea.l	name_a,a4                        	; 1c576
	move.w	gb_score_a(a6),d0                   	; 1c57c
	cmp.w	gb_score_b(a6),d0                   	; 1c580
	bgt.w	loc_1c58e                           	; 1c584
	movea.l	name_b,a4                        	; 1c588

loc_1c58e:
	move.w	#$4,d0                              	; 1c58e
	move.w	#$6,d1                              	; 1c592
	mulu.w	#$c,d0                              	; 1c596
	addi.w	#$15,d0                             	; 1c59a
	mulu.w	#$10,d1                             	; 1c59e
	addi.w	#$1c,d1                             	; 1c5a2
	move.w	d0,print_x                        	; 1c5a6
	move.w	d1,print_y                        	; 1c5ac
	move.w	#$10a,print_style                     	; 1c5b2
	jsr	print_centred(pc)                       	; 1c5ba
	bra.w	loc_1c5fc                           	; 1c5be

loc_1c5c2:
	move.w	#$8,d0                              	; 1c5c2
	move.w	#$5,d1                              	; 1c5c6
	mulu.w	#$c,d0                              	; 1c5ca
	addi.w	#$15,d0                             	; 1c5ce
	mulu.w	#$10,d1                             	; 1c5d2
	addi.w	#$1c,d1                             	; 1c5d6
	move.w	d0,print_x                        	; 1c5da
	move.w	d1,print_y                        	; 1c5e0
	move.w	#$10a,print_style                     	; 1c5e6
		; text 33: A DRAW
	movea.w	#$21,a4                             	; 1c5ee
	jsr	get_text                           	; 1c5f2
	jsr	print_centred(pc)                       	; 1c5f8

loc_1c5fc:
	jsr	wait_fire(pc)                       	; 1c5fc
	rts	                                    	; 1c600

; Copies the names, runs match_run, then puts the black scoreboard back. In all matches and in practice
play_half:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1c602
	jsr	hook_empty_1(pc)                       	; 1c606
	jsr	copy_team_names                           	; 1c60a
	movea.l	gb_match_run(a6),a2                 	; 1c610
	jsr	(a2)                                	; 1c614
	movea.l	scoreboard_picture,a2                        	; 1c616
	jsr	show_screen_4pl                     	; 1c61c
	move.w	#$f,d0                              	; 1c622
	lea.l	(custom+color).l,a0                 	; 1c626
	lea.l	current_colour1,a1                        	; 1c62c

loc_1c632:
	clr.w	(a0)+                               	; 1c632
	clr.w	(a1)+                               	; 1c634
	dbra	d0,loc_1c632                        	; 1c636
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1c63a
	rts	                                    	; 1c63e

; name_a and name_b into the team records, for the panel
copy_team_names:
	lea.l	gb_team_a_name(a6),a2               	; 1c640
	movea.l	name_a,a3                        	; 1c644

loc_1c64a:
	move.b	(a3)+,(a2)+                         	; 1c64a
	bne.s	loc_1c64a                           	; 1c64c
	lea.l	gb_team_b_name(a6),a2               	; 1c64e
	movea.l	name_b,a3                        	; 1c652

loc_1c658:
	move.b	(a3)+,(a2)+                         	; 1c658
	bne.s	loc_1c658                           	; 1c65a
	rts	                                    	; 1c65c

; What frame_hook points to: called every frame, does nothing
frame_hook_empty:
	rts	                                    	; 1c65e
