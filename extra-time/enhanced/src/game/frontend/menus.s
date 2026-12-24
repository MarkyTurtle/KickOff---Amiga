; menus.s - program header, start-up, main menu, single game, options, team stats, wind

start:
	jmp	game_init

main_menu:
	jsr	show_scoreboard
	lea.l	menu_main,a2
	lea.l	joystick1,a3
	move.w	last_main_choice,d0
	jsr	menu_select
	move.w	d0,last_main_choice
	lea.l	menu_actions,a4
	move.w	d0,d1
	lsl.w	#$2,d1
	movea.l	(a4,d1.w),a4
	jsr	(a4)
	jmp	main_menu(pc)
	dc.w	$4e75

menu_practice_skills:
	lea.l	menu_practice,a2
	lea.l	joystick1,a3
	move.w	choice_practice_skills,d0
	jsr	menu_select
	move.w	d0,choice_practice_skills
	cmpi.w	#$2,d0
	beq.w	loc_1b15e
	move.w	d0,$a2(a6)
	move.w	#$0,$a4(a6)
	move.l	a3,$92(a6)
	move.l	#$0,$96(a6)
	move.w	#$1,$14(a6)
	move.w	#$0,$9a(a6)
	move.w	#$0,$9c(a6)
	move.w	#$0,$104(a6)
	jsr	practice_formation
	move.l	#$2bf20,$aa(a6)
	move.w	#$ff,$10a(a6)
	clr.l	$a6(a6)
	clr.w	$8e(a6)
	clr.w	$90(a6)
	move.w	choice_wind,d3
	lea.l	wind_strengths,a0
	lsl.w	#$1,d3
	move.w	(a0,d3.w),d3
	jsr	match_random_wind
	move.w	choice_ball_control,$108(a6)
	move.w	choice_pitch_type,$106(a6)
	cmpi.w	#$5,choice_pitch_type
	bne.w	loc_1b120
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$5,d0
	swap	d0
	move.w	d0,$106(a6)

loc_1b120:
	move.w	#$c00,$9e(a6)
	move.w	#$f,$a0(a6)
	lea.l	text_joystick1,a2
	move.l	a2,name_a
	lea.l	text_computer,a2
	move.l	a2,name_b
	movea.l	$16(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	clr.w	league_match_flag
	jsr	play_half

loc_1b15e:
	rts

menu_practice_penalties:
	lea.l	menu_penalties,a2
	lea.l	joystick1,a3
	move.w	choice_practice_penalties,d0
	jsr	menu_select
	move.w	d0,choice_practice_penalties
	movea.l	#$0,a2
	cmpi.w	#$2,d0
	beq.w	loc_1b2d0
	tst.w	d0
	beq.w	loc_1b198
	lea.l	joystick2,a2

loc_1b198:
	clr.w	$8e(a6)
	clr.w	$90(a6)
	clr.l	$f8(a6)
	clr.l	$fc(a6)
	clr.w	$106(a6)
	move.w	#$ff,$10a(a6)
	move.w	#$1,$a2(a6)
	move.w	#$0,$a4(a6)
	move.l	a2,$92(a6)
	move.l	a3,$96(a6)
	move.w	#$0,$14(a6)
	move.w	#$0,$9a(a6)
	move.w	#$0,$9c(a6)
	move.w	#$1,$104(a6)
	move.l	#$2bf20,$aa(a6)
	clr.l	$a6(a6)
	move.w	#$c00,$9e(a6)
	move.w	#$f,$a0(a6)
	lea.l	text_joystick1,a4
	move.l	a4,name_a
	lea.l	text_computer,a4
	move.l	a4,name_b
	movea.l	$16(a6),a5
	move.w	#$fffa,d0
	movem.l	a2-a3,-(a7)
	jsr	team_make_stats
	movea.l	$52(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	clr.w	league_match_flag
	jsr	play_half
	movem.l	(a7)+,a2-a3
	move.w	#$1,$a2(a6)
	move.w	#$0,$a4(a6)
	move.l	a3,$92(a6)
	move.l	a2,$96(a6)
	move.w	#$0,$14(a6)
	move.w	#$0,$9a(a6)
	move.w	#$0,$9c(a6)
	move.w	#$1,$104(a6)
	move.l	#$2bf20,$aa(a6)
	clr.l	$a6(a6)
	move.w	$8e(a6),d0
	move.w	$90(a6),$8e(a6)
	move.w	d0,$90(a6)
	move.w	#$f,$9e(a6)
	move.w	#$c00,$a0(a6)
	lea.l	text_joystick1,a2
	move.l	a2,name_b
	lea.l	text_computer,a2
	move.l	a2,name_a
	movea.l	$16(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	movea.l	$52(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	clr.w	league_match_flag
	jsr	play_half

loc_1b2d0:
	rts

menu_single_game:
	lea.l	menu_single,a2
	lea.l	joystick1,a3
	move.w	choice_single_game,d0
	jsr	menu_select
	move.w	d0,choice_single_game
	cmpi.w	#$3,d0
	beq.w	loc_1b30c
	cmpi.w	#$2,d0
	beq.w	loc_1b3fa
	cmpi.w	#$0,d0
	beq.w	loc_1b30e
	bra.w	loc_1b384

loc_1b30c:
	rts

loc_1b30e:
	lea.l	menu_class_computer,a2
	lea.l	joystick1,a3
	move.l	a3,$92(a6)
	clr.l	$96(a6)
	move.w	choice_class_computer,d0
	jsr	menu_select
	move.w	d0,choice_class_computer
	move.w	d0,class_b
	lea.l	menu_class_joystick1,a2
	lea.l	joystick1,a3
	move.w	choice_class_joystick1,d0
	jsr	menu_select
	move.w	d0,choice_class_joystick1
	move.w	d0,class_a
	lea.l	text_joystick1,a2
	move.l	a2,name_a
	lea.l	text_computer,a2
	move.l	a2,name_b
	clr.w	league_match_flag
	jsr	single_game_run
	rts

loc_1b384:
	lea.l	menu_class_joystick1,a2
	lea.l	joystick1,a3
	move.l	a3,$92(a6)
	move.w	choice_class_joystick1,d0
	jsr	menu_select
	move.w	d0,choice_class_joystick1
	move.w	d0,class_a
	lea.l	menu_class_b,a2
	lea.l	joystick2,a3
	move.l	a3,$96(a6)
	move.w	choice_class_joystick2,d0
	jsr	menu_select
	move.w	d0,choice_class_joystick2
	move.w	d0,class_b
	lea.l	text_joystick1,a2
	move.l	a2,name_a
	lea.l	text_joystick2,a2
	move.l	a2,name_b
	clr.w	league_match_flag
	jsr	single_game_run
	rts

loc_1b3fa:
	rts

menu_match_length:
	lea.l	menu_options,a2
	lea.l	joystick1,a3
	move.w	choice_unused,d0
	jsr	menu_select
	move.w	d0,choice_unused
	cmpi.w	#$0,d0
	beq.w	loc_1b4cc
	cmpi.w	#$1,d0
	beq.w	loc_1b466
	cmpi.w	#$2,d0
	beq.w	loc_1b444
	cmpi.w	#$3,d0
	beq.w	loc_1b488
	cmpi.w	#$4,d0
	beq.w	loc_1b4aa
	rts

loc_1b444:
	lea.l	menu_ball_control,a2
	lea.l	joystick1,a3
	move.w	choice_ball_control,d0
	jsr	menu_select
	move.w	d0,choice_ball_control
	jmp	menu_match_length(pc)

loc_1b466:
	lea.l	menu_wind,a2
	lea.l	joystick1,a3
	move.w	choice_wind,d0
	jsr	menu_select
	move.w	d0,choice_wind
	jmp	menu_match_length(pc)

loc_1b488:
	lea.l	menu_pitch_type,a2
	lea.l	joystick1,a3
	move.w	choice_pitch_type,d0
	jsr	menu_select
	move.w	d0,choice_pitch_type
	jmp	menu_match_length(pc)

loc_1b4aa:
	lea.l	menu_league_level,a2
	lea.l	joystick1,a3
	move.w	choice_league_level,d0
	jsr	menu_select
	move.w	d0,choice_league_level
	jmp	menu_match_length(pc)

loc_1b4cc:
	lea.l	menu_length,a2
	lea.l	joystick1,a3
	move.w	choice_match_length,d0
	jsr	menu_select
	move.w	d0,choice_match_length
	lsl.w	#$2,d0
	lea.l	match_lengths,a2
	move.l	(a2,d0.w),match_length
	jmp	menu_match_length(pc)

menu_league_start:
	move.w	choice_league_level,d0
	move.w	choice_ball_control,d1
	jmp	loc_1d02e

single_game_stats:
	movea.l	$16(a6),a5
	move.w	class_a,d0
	neg.w	d0
	subi.w	#$1,d0
	jsr	team_make_stats
	movea.l	$52(a6),a5
	move.w	class_b,d0
	neg.w	d0
	subi.w	#$1,d0
	jsr	team_make_stats
	rts

single_game_run:
	move.w	#$f,$9e(a6)
	move.w	#$c00,$a0(a6)
	move.w	choice_ball_control,$108(a6)
	move.w	choice_pitch_type,$106(a6)
	cmpi.w	#$5,choice_pitch_type
	bne.w	loc_1b582
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$5,d0
	swap	d0
	move.w	d0,$106(a6)

loc_1b582:
	move.w	choice_wind,d3
	lea.l	wind_strengths,a0
	lsl.w	#$1,d3
	move.w	(a0,d3.w),d3
	jsr	match_random_wind
	move.w	choice_ball_control,$108(a6)
	jsr	single_game_stats(pc)
	jsr	play_match
	lea.l	menu_play_again,a2
	lea.l	joystick1,a3
	clr.w	d0
	jsr	menu_select
	cmpi.w	#$0,d0
	beq.w	single_game_run
	rts

menu_vars_reset:
	clr.w	last_main_choice
	clr.w	choice_practice_skills
	clr.w	choice_practice_penalties
	clr.w	choice_single_game
	clr.w	choice_class_computer
	clr.w	choice_class_joystick1
	clr.w	choice_class_joystick2
	clr.w	choice_unused
	clr.w	choice_match_length
	clr.w	choice_pitch_type
	clr.w	choice_league_level
	clr.w	choice_wind
	clr.w	choice_ball_control
	move.l	#$3a98,match_length
	rts

; wait for top of frame, sprites off, load everything, then loop forever on main_menu
game_init:
	cmpi.b	#$0,$dff006.l
	bne.s	game_init
	move.w	#$20,$dff096.l
	jsr	save_exit_sp
	jsr	frontend_load
	jsr	loading_done
	move.l	a5,engine_memory
	jsr	show_scoreboard
	clr.w	language
	lea.l	menu_language,a2
	lea.l	joystick1,a3
	clr.w	d0
	jsr	menu_select
	move.w	d0,language
	jsr	hook_empty_2
	jsr	league_init
	jsr	menu_vars_reset(pc)
	move.w	#$0,$a2(a6)
	move.w	#$0,$a4(a6)
	move.l	#$0,$92(a6)
	move.l	#$0,$96(a6)
	move.w	#$0,$14(a6)
	move.w	#$0,$9a(a6)
	move.w	#$0,$9c(a6)
	move.w	#$0,$104(a6)
	jsr	credits_screen

loc_1b6be:
	jsr	main_menu(pc)
	bra.s	loc_1b6be

clamp_0_100:
	tst.w	d1
	bge.w	loc_1b6d2
	move.w	#$0,d1
	bra.w	loc_1b6de

loc_1b6d2:
	cmpi.w	#$64,d1
	ble.w	loc_1b6de
	move.w	#$64,d1

loc_1b6de:
	rts

; D0 = row of team_class_table minus 6: -6..-1 the classes, 0..7 the league countries. Copies speed/accuracy/stamina/aggression per player, each +/- 10 at random
team_make_stats:
	addi.w	#$6,d0
	mulu.w	#$4,d0
	lea.l	team_class_table,a2
	movea.l	(a2,d0.w),a3
	move.w	#$a,d7

loc_1b6f6:
	move.w	(a3)+,d1
	jsr	random
	move.w	rnd_seed,d2
	andi.l	#$ffff,d2
	divu.w	#$a,d2
	swap	d2
	add.w	d2,d1
	subi.w	#$5,d1
	move.w	d1,$24(a5)
	move.w	(a3)+,d1
	move.w	d1,$28(a5)
	move.w	(a3)+,d1
	move.w	d1,$2e(a5)
	move.w	(a3)+,d1
	move.w	d1,$2a(a5)
	move.w	(a3)+,d1
	move.w	d1,d3
	jsr	random
	move.w	rnd_seed,d2
	andi.l	#$ffff,d2
	divu.w	#$1e,d2
	swap	d2
	subi.w	#$f,d2
	muls.w	d2,d3
	divs.w	#$64,d3
	add.w	d3,d1
	jsr	clamp_0_100(pc)
	move.w	d1,$2c(a5)
	movea.l	a5,a2
	adda.l	#$36,a2
	movea.l	#$2b,a4
	jsr	get_text

loc_1b770:
	move.b	(a4)+,(a2)+
	bne.s	loc_1b770
	move.w	#$b,d0
	sub.w	d7,d0
	lsl.w	#$1,d0
	lea.l	player_number_text,a4
	move.b	(a4,d0.w),-(a2)
	move.b	$1(a4,d0.w),$1(a2)
	clr.b	$2(a2)
	clr.w	$9e(a5)
	clr.w	$9c(a5)
	adda.l	#$172,a5
	dbra	d7,loc_1b6f6
	rts

credits_screen:
	jsr	show_scoreboard
	jsr	board_clear
	jsr	board_dim
	move.w	#$0,d0
	move.w	#$0,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$102,print_style
	lea.l	credit_title,a4
	jsr	print_centred
	bra.w	loc_1b808

credit_title:
	dc.b	'KICK OFF - EXTRA TIME',0

loc_1b808:
	move.w	#$0,d0
	move.w	#$2,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$10a,print_style
	lea.l	credit_written_by,a4
	jsr	print_centred
	bra.w	loc_1b852

credit_written_by:
	dc.b	'BY DINO DINI',0
	dc.b	$00

loc_1b852:
	move.w	#$0,d0
	move.w	#$4,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$10a,print_style
	lea.l	credit_author,a4
	jsr	print_centred
	bra.w	loc_1b8a4

credit_author:
	dc.b	'ADVICE / PLAYTESTING',0
	dc.b	$00

loc_1b8a4:
	move.w	#$0,d0
	move.w	#$5,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$10a,print_style
	lea.l	credit_steve_screech,a4
	jsr	print_centred
	bra.w	loc_1b8ee

credit_steve_screech:
	dc.b	'STEVE SCREECH',0

loc_1b8ee:
	move.w	#$1,d0
	move.w	#$7,d1
	mulu.w	#$c,d0
	addi.w	#$15,d0
	mulu.w	#$10,d1
	addi.w	#$1c,d1
	move.w	d0,print_x
	move.w	d1,print_y
	move.w	#$10a,print_style
	lea.l	credit_copyright,a4
	jsr	print_string
	bra.w	loc_1b936

credit_copyright:
	dc.b	' COPYRIGHT ',0

loc_1b936:
	move.w	#$103,print_style
	lea.l	credit_publisher,a4
	jsr	print_string
	bra.w	loc_1b954

credit_publisher:
	dc.b	'ANCO ',0

loc_1b954:
	move.w	#$10a,print_style
	lea.l	credit_year,a4
	jsr	print_string
	bra.w	loc_1b972

credit_year:
	dc.b	'1989',0
	dc.b	$00

loc_1b972:
	move.w	#$12c,d2
	move.w	#$f0,target_colour2
	move.w	#$f00,target_colour3
	move.w	#$ff0,target_colour10
	jsr	fade_to_palette
	move.w	#$fa,d2
	jsr	wait_frames
	rts

frontend_load:
	lea.l	game_block,a6
	move.l	a6,game_block_pointer
	movea.l	0(a6),a2
	jsr	(a2)
	lea.l	loc_1cc5e,a2
	move.l	a2,$c(a6)
	move.w	#$1f,d0
	lea.l	$dff180.l,a0

loc_1bb64:
	clr.w	(a0)+
	dbra	d0,loc_1bb64
	clr.w	choice_formation_b
	clr.w	choice_formation_a
	movea.l	a5,a4
	lea.l	file_scoreboard,a2
	move.l	a2,d1
	move.l	a5,scoreboard_picture
	movea.l	menu_memory,a4
	move.l	a4,d2
	jsr	load_file
	movea.l	scoreboard_picture,a3
	movea.l	a4,a2
	move.w	#$f,d3
	jsr	iff_palette
	adda.l	#$118,a4
	move.l	#$7d00,d3
	jsr	iff_unpack
	movea.l	a3,a5
	rts

; as in the enhanced Kick Off: the picture stays up while the rest is loaded
loading_picture:
	lea.l	file_title,a0
	move.l	a0,d1
	move.l	a5,d2
	jsr	load_file
	lea.l	$dff180.l,a3
	movea.l	a5,a4
	movea.l	a4,a2
	move.w	#$1f,d3
	jsr	iff_palette
	movea.l	menu_memory,a3
	adda.l	#$148,a4
	move.l	#$9c40,d3
	jsr	iff_unpack
	movea.l	menu_memory,a2
	jsr	show_screen_5pl
	move.w	#$4881,$8e(a4)
	move.w	#$10c1,$90(a4)
	rts

; empty. Called before every half, disk prompt and team edit: a hook that does nothing here
hook_empty_1:
	rts

; empty. Called at start-up and before each menu picture
hook_empty_2:
	rts
	dc.w	$4e75

front_end_stop:
	lea.l	game_block,a6
	movea.l	$8(a6),a2
	jmp	(a2)

rnd_bell:
	move.w	#$13,d2
	moveq	#0,d1

; sum of five rnd(400) minus 1000: bell-shaped, -1000..+995
loc_1bca4:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	add.w	d0,d1
	dbra	d2,loc_1bca4
	subi.w	#$3e8,d1
	rts

; rolls the match wind: wind_x/y = rnd_bell * 100 (16.16), i.e. up to about +/-1.5 px per frame
match_random_wind:
	jsr	rnd_bell(pc)
	muls.w	d3,d1
	move.l	d1,$f8(a6)
	jsr	rnd_bell(pc)
	muls.w	d3,d1
	move.l	d1,$fc(a6)
	rts

load_league_strip:
	movem.l	d0-d7/a0-a3/a5-a6,-(a7)

loc_1bce2:
	move.l	a3,d1
	move.l	menu_memory,d2
	addi.l	#$a028,d2
	jsr	load_file
	movea.l	d2,a4
	movem.l	(a7)+,d0-d7/a0-a3/a5-a6
	rts

draw_league_strip:
	movem.l	d0-d7/a0-a6,-(a7)
	jsr	load_league_strip(pc)
	mulu.w	#$a0,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	menu_memory,a3
	adda.l	d1,a3
	swap	d0
	adda.l	#$b4,a4
	jsr	iff_unpack
	movem.l	(a7)+,d0-d7/a0-a6
	rts

button_select:
	move.w	#$0,d6

button_select_from:
	movea.l	a2,a5
	adda.l	#$2,a2
	move.w	(a2)+,d5
	move.w	#$ffff,menu_last_stick

button_highlight:
	movea.l	a2,a3
	move.w	d6,d7
	lsl.w	#$3,d7
	add.w	d6,d7
	add.w	d6,d7
	ext.l	d7
	adda.l	d7,a3
	move.w	(a3)+,d0
	move.w	(a3)+,d1
	move.w	(a3)+,d3
	move.w	(a3)+,d4
	move.w	(a3)+,d2
	jsr	box_draw_xor
	lea.l	joystick1,a4

button_wait:
	jsr	joystick_read
	tst.w	$2(a4)
	bmi.w	button_chosen
	move.w	(a4),d7
	cmp.w	menu_last_stick,d7
	beq.s	button_wait
	move.w	d7,menu_last_stick
	tst.w	(a5)
	beq.w	loc_1bdc2
	subi.w	#$2,d7
	andi.w	#$7,d7

loc_1bdc2:
	cmpi.w	#$2,d7
	beq.w	loc_1bdd0
	cmpi.w	#$6,d7
	bne.s	button_wait

loc_1bdd0:
	lsr.w	#$1,d7
	subi.w	#$2,d7
	sub.w	d7,d6
	bpl.w	loc_1bde0
	move.w	#$0,d6

loc_1bde0:
	cmp.w	d5,d6
	ble.w	loc_1bde8
	move.w	d5,d6

loc_1bde8:
	jsr	box_draw_xor
	bra.s	button_highlight

button_chosen:
	jsr	box_draw_xor
	rts

wait_frames:
	movem.l	d0-d2/a0-a2,-(a7)

loc_1bdfc:
	jsr	wait_vblank
	dbra	d2,loc_1bdfc
	movem.l	(a7)+,d0-d2/a0-a2
	rts

wait_fire:
	movem.l	d0-d2/a0-a3,-(a7)

loc_1be10:
	lea.l	joystick1,a3
	jsr	joystick_read
	jsr	wait_vblank
	tst.w	$2(a3)
	bmi.s	loc_1be10
	lea.l	joystick2,a3
	tst.w	$2(a3)
	bmi.s	loc_1be10

loc_1be34:
	lea.l	joystick1,a3
	jsr	joystick_read
	jsr	wait_vblank
	tst.w	$2(a3)
	bmi.w	loc_1be5a
	lea.l	joystick2,a3
	tst.w	$2(a3)
	bpl.s	loc_1be34

loc_1be5a:
	movem.l	(a7)+,d0-d2/a0-a3
	rts
