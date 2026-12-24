; scoreboard.s - menu scoreboard screen, menu selection, toss, referee and formation screens

board_clear:
	movem.l	d0-d2,-(a7)
	move.w	#$104,print_style
	move.w	#$7,d2

loc_1be70:
	move.w	#$0,d0
	move.w	d2,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	lea.l	board_blank_line,a4
	jsr	print_string
	bra.w	loc_1beba

board_blank_line:
	dc.b	'#######################',0

loc_1beba:
	dbra	d2,loc_1be70
	movem.l	(a7)+,d0-d2
	rts

board_clear_rows:
	movem.l	d0-d3,-(a7)
	move.w	#$104,print_style
	move.w	d1,d2
	move.w	d0,d3

loc_1bed4:
	move.w	#$0,d0
	move.w	d3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	lea.l	board_blank_line_2,a4
	jsr	print_string
	bra.w	loc_1bf1e

board_blank_line_2:
	dc.b	'#######################',0

loc_1bf1e:
	addq.w	#$1,d3
	dbra	d2,loc_1bed4
	movem.l	(a7)+,d0-d3
	rts

fade_colour_step:
	move.w	d0,d6
	move.w	d5,d7
	andi.w	#$f,d6
	andi.w	#$f,d7
	cmp.w	d6,d7
	beq.w	loc_1bf48
	bgt.w	loc_1bf46
	subq.w	#$1,d0
	bra.w	loc_1bf48

loc_1bf46:
	addq.w	#$1,d0

loc_1bf48:
	move.w	d0,d6
	move.w	d5,d7
	andi.w	#$f0,d6
	andi.w	#$f0,d7
	cmp.w	d6,d7
	beq.w	loc_1bf6a
	bgt.w	loc_1bf66
	subi.w	#$10,d0
	bra.w	loc_1bf6a

loc_1bf66:
	addi.w	#$10,d0

loc_1bf6a:
	move.w	d0,d6
	move.w	d5,d7
	andi.w	#$f00,d6
	andi.w	#$f00,d7
	cmp.w	d6,d7
	beq.w	loc_1bf8c
	bgt.w	loc_1bf88
	subi.w	#$100,d0
	bra.w	loc_1bf8c

loc_1bf88:
	addi.w	#$100,d0

loc_1bf8c:
	rts

fade_to_palette:
	movem.l	d0-d7/a0-a3,-(a7)
	lea.l	target_palette,a2
	jsr	fade_to
	movem.l	(a7)+,d0-d7/a0-a3
	rts

fade_to:
	move.w	#$10,d2
	move.w	#$f,d3

loc_1bfac:
	lea.l	current_palette,a3
	move.w	d3,d4
	lsl.w	#$1,d4
	move.w	(a2,d4.w),d5
	move.w	(a3,d4.w),d0
	jsr	fade_colour_step(pc)
	cmp.w	d0,d5
	bne.w	loc_1bfca
	subq.w	#$1,d2

loc_1bfca:
	move.w	d0,(a3,d4.w)
	lea.l	$dff180.l,a3
	move.w	d0,(a3,d4.w)
	dbra	d3,loc_1bfac
	move.w	fade_speed,d4

loc_1bfe2:
	jsr	wait_vblank
	dbra	d4,loc_1bfe2
	tst.w	d2
	bne.s	fade_to
	rts

set_fade_palette:
	move.w	#$f,d0
	lea.l	target_palette,a3

loc_1bffc:
	move.w	(a2)+,(a3)+
	dbra	d0,loc_1bffc
	rts

load_menu_picture:
	move.w	#$2,fade_speed
	move.l	a2,-(a7)
	lea.l	black_palette,a2
	jsr	fade_to(pc)
	jsr	hook_empty_2(pc)
	movea.l	(a7)+,a2

loc_1c01e:
	move.l	a2,d1
	movea.l	menu_memory,a4
	adda.l	#$9c40,a4
	move.l	a4,d2
	jsr	load_file
	movea.l	a4,a2
	move.w	#$f,d3
	lea.l	target_palette,a3
	jsr	iff_palette
	adda.l	#$118,a4
	movea.l	menu_memory,a3
	move.l	#$a000,d3
	jsr	iff_unpack
	movea.l	menu_memory,a2
	move.l	a2,$10(a6)
	move.l	a2,print_screen
	jsr	show_screen_4pl
	rts

show_scoreboard:
	lea.l	black_palette,a2
	jsr	fade_to(pc)
	movea.l	scoreboard_picture,a2
	jsr	set_fade_palette(pc)
	move.l	a2,$10(a6)
	move.l	a2,print_screen
	jsr	show_screen_4pl
	move.w	#$4881,$8e(a4)
	move.w	#$10c1,$90(a4)
	jsr	board_clear(pc)
	jsr	fade_to_palette(pc)
	rts

board_dim:
	move.w	target_colour4,target_colour2
	move.w	target_colour4,target_colour3
	move.w	target_colour4,target_colour10
	jsr	fade_to_palette(pc)
	rts

print_centred:
	moveq	#-1,d0
	move.l	a4,-(a7)

loc_1c104:
	addq.w	#$1,d0
	tst.b	(a4)+
	bne.s	loc_1c104
	movea.l	(a7)+,a4
	move.w	#$17,d1
	sub.w	d0,d1
	mulu.w	#$6,d1
	addi.w	#$15,d1
	move.w	d1,print_x
	jsr	print_string
	rts

menu_print_item:
	movem.l	d0-d1/a2,-(a7)

loc_1c12c:
	tst.w	d0
	beq.w	loc_1c13a
	addq.l	#$2,a2
	addq.l	#$1,a2
	subq.w	#$1,d0
	bra.s	loc_1c12c

loc_1c13a:
	move.b	(a2)+,d0
	move.b	(a2)+,d1
	ext.w	d0
	ext.w	d1
	tst.w	d0
	bpl.w	loc_1c17c
	move.w	d0,d0
	move.w	d1,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.b	(a2)+,d0
	ext.w	d0
	movea.w	d0,a4
	jsr	get_text
	jsr	print_centred(pc)
	bra.w	loc_1c1ae

loc_1c17c:
	move.w	d0,d0
	move.w	d1,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.b	(a2)+,d0
	ext.w	d0
	movea.w	d0,a4
	jsr	get_text
	jsr	print_string

loc_1c1ae:
	movea.l	d2,a4
	movem.l	(a7)+,d0-d1/a2
	rts

menu_print:
	move.l	d0,-(a7)
	move.w	(a2)+,d7

loc_1c1ba:
	move.w	(a2)+,d2
	move.w	d2,d0
	move.w	(a2)+,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	(a2)+,print_style
	move.w	(a2)+,d0
	movea.w	d0,a4
	jsr	get_text
	tst.w	d2
	bmi.w	loc_1c1fc
	jsr	print_string
	bra.w	loc_1c200

loc_1c1fc:
	jsr	print_centred(pc)

loc_1c200:
	dbra	d7,loc_1c1ba
	move.w	#$f00,target_colour2
	jsr	fade_to_palette(pc)
	move.w	#$103,print_style
	move.l	a2,-(a7)
	move.b	(a2)+,d0
	ext.w	d0

loc_1c21e:
	jsr	menu_print_item(pc)
	dbra	d0,loc_1c21e
	movea.l	(a7)+,a2
	move.l	(a7)+,d0
	rts

; A2 = menu (docs/DATA.md), A3 = joystick, D0 = first choice. Returns the choice in D0
menu_select:
	move.w	#$1,fade_speed
	jsr	board_dim(pc)
	jsr	board_clear(pc)

menu_select_shown:
	jsr	menu_print(pc)
	move.b	(a2)+,d7
	ext.w	d7
	move.w	#$10a,print_style
	jsr	menu_print_item(pc)
	move.w	#$f0,target_colour3
	move.w	#$ff0,target_colour10
	jsr	fade_to_palette(pc)
	move.w	#$ffff,menu_last_stick

menu_wait:
	jsr	wait_vblank
	jsr	random
	jsr	joystick_read
	move.w	(a3),d1
	cmp.w	menu_last_stick,d1
	beq.w	menu_fire_test
	move.w	d1,menu_last_stick
	move.w	d1,d2
	andi.w	#$3,d2
	bne.w	menu_fire_test
	move.w	#$103,print_style
	jsr	menu_print_item(pc)
	andi.w	#$4,d1
	lsr.w	#$1,d1
	subi.w	#$1,d1
	add.w	d1,d0
	bpl.w	loc_1c2ba
	move.w	#$0,d0

loc_1c2ba:
	cmp.w	d7,d0
	ble.w	loc_1c2c2
	move.w	d7,d0

loc_1c2c2:
	move.w	#$10a,print_style
	jsr	menu_print_item(pc)

menu_fire_test:
	tst.w	$2(a3)
	bpl.s	menu_wait
	move.w	target_colour4,target_colour3
	jsr	fade_to_palette(pc)
	rts

show_score:
	jsr	board_dim(pc)
	jsr	board_clear(pc)
	move.w	#$2,d0
	move.w	#$0,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$103,print_style
	movea.l	name_a,a4
	jsr	print_string
	move.w	#$2,d0
	move.w	#$1,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	movea.l	name_b,a4
	jsr	print_string
	move.w	#$11,d0
	move.w	#$0,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	$8e(a6),d0
	jsr	print_number
	move.w	#$11,d0
	move.w	#$1,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	$90(a6),d0
	jsr	print_number
	move.w	#$f00,target_colour2
	move.w	#$f0,target_colour3
	move.w	#$ff0,target_colour10
	jsr	fade_to_palette(pc)
	rts

referee_choose:
	jsr	board_dim(pc)
	jsr	board_clear(pc)
	move.w	#$0,d0
	move.w	#$0,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	movea.w	#$32,a4
	jsr	get_text
	jsr	print_centred(pc)
	move.w	#$0,d0
	move.w	#$1,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$103,print_style
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$20,d0
	swap	d0
	lea.l	referee_table,a2
	lsl.w	#$2,d0
	movea.l	(a2,d0.w),a4
	moveq	#0,d0
	move.b	(a4)+,d0
	move.w	d0,referee_limit
	move.b	(a4)+,d0
	move.w	d0,referee_after_card
	move.b	(a4)+,d0
	move.w	d0,referee_after_letoff
	move.b	(a4)+,d0
	move.w	d0,referee_foul_chance
	jsr	print_centred(pc)
	move.w	#$f00,target_colour2
	move.w	#$f0,target_colour3
	move.w	#$ff0,target_colour10
	jsr	fade_to_palette(pc)
	rts

wind_to_speed:
	asr.l	#$6,d0
	muls.w	#$32,d0
	divs.w	#$3000,d0
	rts

; new: shows the wind and the pitch before a match
conditions_screen:
	jsr	board_dim(pc)
	jsr	board_clear(pc)
	move.w	#$0,d0
	move.w	#$0,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	movea.w	#$41,a4
	jsr	get_text
	jsr	print_centred(pc)
	move.w	#$0,d0
	move.w	#$2,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$103,print_style
	movea.w	#$5b,a4
	jsr	get_text
	jsr	print_centred(pc)
	move.w	#$6,d0
	move.w	#$3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	tst.l	$fc(a6)
	bmi.w	loc_1c574
	movea.w	#$44,a4
	jsr	get_text
	jsr	print_string
	bra.w	loc_1c584

loc_1c574:
	movea.w	#$43,a4
	jsr	get_text
	jsr	print_string

loc_1c584:
	move.w	#$b,d0
	move.w	#$3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.l	$fc(a6),d0
	bpl.w	loc_1c5b2
	neg.l	d0

loc_1c5b2:
	jsr	wind_to_speed(pc)
	jsr	print_number
	move.w	#$6,d0
	move.w	#$4,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	tst.l	$f8(a6)
	bpl.w	loc_1c5fc
	movea.w	#$45,a4
	jsr	get_text
	jsr	print_string
	bra.w	loc_1c60c

loc_1c5fc:
	movea.w	#$46,a4
	jsr	get_text
	jsr	print_string

loc_1c60c:
	move.w	#$b,d0
	move.w	#$4,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.l	$f8(a6),d0
	bpl.w	loc_1c63a
	neg.l	d0

loc_1c63a:
	jsr	wind_to_speed(pc)
	jsr	print_number
	move.w	#$2,d0
	move.w	#$6,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$103,print_style
	movea.w	#$59,a4
	jsr	get_text
	jsr	print_centred(pc)
	move.w	#$2,d0
	move.w	#$7,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	move.w	$106(a6),d0
	addi.w	#$47,d0
	movea.w	d0,a4
	jsr	get_text
	jsr	print_centred(pc)
	move.w	#$f00,target_colour2
	move.w	#$f0,target_colour3
	move.w	#$ff0,target_colour10
	jsr	fade_to_palette(pc)
	jsr	wait_fire(pc)
	rts

toss:
	jsr	referee_choose(pc)
	movea.l	name_a,a4
	move.l	$92(a6),d6
	move.w	#$0,d5
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmpi.w	#$32,d0
	bge.w	loc_1c720
	movea.l	name_b,a4
	move.l	$96(a6),d6
	move.w	#$1,d5

loc_1c720:
	move.w	#$2,d0
	move.w	#$2,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	jsr	print_string
	move.w	#$2,d0
	move.w	#$3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	movea.w	#$13,a4
	jsr	get_text
	jsr	print_centred(pc)
	tst.l	d6
	bne.w	toss_choose
	move.w	d5,$a4(a6)
	eori.w	#$1,$a4(a6)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$2,d0
	swap	d0
	move.w	d0,$a2(a6)
	move.w	$a4(a6),first_kick_off
	move.w	#$96,d2
	jsr	wait_frames(pc)
	rts

toss_choose:
	lea.l	menu_toss,a2
	movea.l	d6,a3
	clr.w	d0
	jsr	menu_select_shown(pc)
	move.w	d5,$a2(a6)
	tst.w	d0
	beq.w	loc_1c7e0
	eori.w	#$1,$a2(a6)

loc_1c7e0:
	move.w	d5,$a4(a6)
	eori.w	#$1,$a4(a6)
	move.w	$a4(a6),first_kick_off
	rts

practice_formation:
	lea.l	menu_formation,a2
	movea.l	$92(a6),a3
	move.w	choice_formation_a,d0
	jsr	menu_select(pc)
	move.w	d0,choice_formation_a
	move.w	d0,$9a(a6)
	rts

choose_formations:
	jsr	show_score(pc)
	tst.l	$92(a6)
	bne.w	formation_a_choose
	move.w	$8e(a6),d0
	cmp.w	$90(a6),d0
	bgt.w	loc_1c8a0
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$8,d0
	swap	d0
	move.w	d0,$9a(a6)
	bra.w	loc_1c8a0

formation_a_choose:
	movea.l	name_a,a4
	move.w	#$4,d0
	move.w	#$3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	jsr	print_centred(pc)
	lea.l	menu_formation,a2
	movea.l	$92(a6),a3
	move.w	choice_formation_a,d0
	jsr	menu_select_shown(pc)
	move.w	d0,choice_formation_a
	move.w	d0,$9a(a6)

loc_1c8a0:
	tst.l	$96(a6)
	bne.w	formation_b_choose
	move.w	$90(a6),d0
	cmp.w	$8e(a6),d0
	bgt.w	loc_1c934
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$8,d0
	swap	d0
	move.w	d0,$9c(a6)
	bra.w	loc_1c934

formation_b_choose:
	move.w	#$2,d0
	move.w	#$5,d1
	jsr	board_clear_rows(pc)
	movea.l	name_b,a4
	move.w	#$4,d0
	move.w	#$3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	jsr	print_centred(pc)
	lea.l	menu_formation,a2
	movea.l	$96(a6),a3
	move.w	choice_formation_b,d0
	jsr	menu_select_shown(pc)
	move.w	d0,choice_formation_b
	move.w	d0,$9c(a6)

loc_1c934:
	rts

; new: how often players tire, by the length of the match
set_tiring_rate:
	move.w	#$3f,$10a(a6)
	cmpi.l	#$7530,match_length
	blt.w	loc_1c964
	move.w	#$7f,$10a(a6)
	cmpi.l	#$ea60,match_length
	blt.w	loc_1c964
	move.w	#$ff,$10a(a6)

loc_1c964:
	rts

; both halves, or match_simulate when no joystick is playing
play_match:
	tst.l	$92(a6)
	bne.w	loc_1c988
	tst.l	$96(a6)
	bne.w	loc_1c988
	jsr	match_simulate
	move.w	d0,$8e(a6)
	move.w	d1,$90(a6)
	bra.w	full_time_screen

loc_1c988:
	clr.w	$8e(a6)
	clr.w	$90(a6)
	clr.l	$a6(a6)
	move.l	match_length,$aa(a6)
	jsr	set_tiring_rate(pc)
	clr.w	$9a(a6)
	clr.w	$9c(a6)
	clr.w	$14(a6)
	clr.w	$104(a6)
	move.w	#$2,fade_speed
	jsr	show_scoreboard(pc)
	jsr	conditions_screen(pc)
	jsr	toss(pc)
	jsr	choose_formations(pc)
	jsr	play_half
	move.w	#$2,fade_speed
	jsr	show_scoreboard(pc)
	jsr	show_score(pc)
	move.w	#$7,d0
	move.w	#$3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	movea.w	#$1a,a4
	jsr	get_text
	jsr	print_centred(pc)
	move.w	#$7,d0
	move.w	#$6,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$10a,print_style
	movea.w	#$1b,a4
	jsr	get_text
	jsr	print_centred(pc)
	jsr	wait_fire(pc)
	jsr	choose_formations(pc)
	eori.w	#$1,$a2(a6)
	move.w	first_kick_off,$a4(a6)
	eori.w	#$1,$a4(a6)
	move.l	match_length,d0
	lsl.l	#$1,d0
	move.l	d0,$aa(a6)
	move.l	match_length,$a6(a6)
	jsr	play_half

full_time_screen:
	move.w	#$2,fade_speed
	jsr	show_scoreboard(pc)
	jsr	show_score(pc)
	move.w	#$7,d0
	move.w	#$3,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	movea.w	#$19,a4
	jsr	get_text
	jsr	print_centred(pc)
	move.w	#$6,d0
	move.w	#$4,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	$8e(a6),d0
	cmp.w	$90(a6),d0
	beq.w	loc_1cb88
	move.w	#$6,d0
	move.w	#$5,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	movea.w	#$20,a4
	jsr	get_text
	jsr	print_centred(pc)
	movea.l	name_a,a4
	move.w	$8e(a6),d0
	cmp.w	$90(a6),d0
	bgt.w	loc_1cb54
	movea.l	name_b,a4

loc_1cb54:
	move.w	#$4,d0
	move.w	#$6,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$10a,print_style
	jsr	print_centred(pc)
	bra.w	loc_1cbc2

loc_1cb88:
	move.w	#$8,d0
	move.w	#$5,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$10a,print_style
	movea.w	#$21,a4
	jsr	get_text
	jsr	print_centred(pc)

loc_1cbc2:
	jsr	wait_fire(pc)
	rts

play_half:
	movem.l	d0-d7/a0-a6,-(a7)
	jsr	hook_empty_1(pc)
	jsr	copy_team_names
	jsr	surface_change_skills
	movea.l	$4(a6),a2
	jsr	(a2)
	movea.l	scoreboard_picture,a2
	jsr	show_screen_4pl
	move.w	#$f,d0
	lea.l	$dff180.l,a0
	lea.l	current_colour1,a1

loc_1cbfe:
	clr.w	(a0)+
	clr.w	(a1)+
	dbra	d0,loc_1cbfe
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; new: adds the surface to the speed and stamina of all 22 players
surface_change_skills:
	move.w	$106(a6),d0
	lsl.w	#$2,d0
	lea.l	surface_skills,a2
	lea.l	$16(a6),a3
	movea.l	0(a3),a3
	move.w	#$15,d2

loc_1cc24:
	move.w	(a2,d0.w),d1
	add.w	d1,$24(a3)
	move.w	$2(a2,d0.w),d1
	add.w	d1,$2a(a3)
	adda.l	#$172,a3
	dbra	d2,loc_1cc24
	rts

copy_team_names:
	lea.l	$40(a6),a2
	movea.l	name_a,a3

loc_1cc4a:
	move.b	(a3)+,(a2)+
	bne.s	loc_1cc4a
	lea.l	$7c(a6),a2
	movea.l	name_b,a3

loc_1cc58:
	move.b	(a3)+,(a2)+
	bne.s	loc_1cc58
	rts

loc_1cc5e:
	rts
