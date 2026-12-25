; menus.s - program header, start-up, main menu, single game, options, team stats, wind

; Entry point, after the 28-byte GEMDOS header left over from the Atari ST
start:
	jmp	game_init

; The scoreboard menu. The choice picks a routine from menu_actions. Never returns: loops for ever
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

; One team, joystick 1, no opponents and no whistle (practice_mode = 1). Up or down the pitch
menu_practice_skills:
	lea.l	menu_practice,a2
	lea.l	joystick1,a3
	move.w	choice_practice_skills,d0
	jsr	menu_select
	move.w	d0,choice_practice_skills
	cmpi.w	#$2,d0
	beq.w	loc_1b15e
	move.w	d0,gb_ends_swapped(a6)
	move.w	#$0,gb_kick_off_team(a6)
	move.l	a3,gb_joystick_a(a6)
	move.l	#$0,gb_joystick_b(a6)
	move.w	#$1,gb_practice_mode(a6)
	move.w	#$0,gb_formation_a(a6)
	move.w	#$0,gb_formation_b(a6)
	move.w	#$0,gb_practice_penalties(a6)
	jsr	practice_formation
	move.l	#$2bf20,gb_match_end_time(a6)
	move.w	#$ff,gb_tiring_mask(a6)
	clr.l	gb_match_clock(a6)
	clr.w	gb_score_a(a6)
	clr.w	gb_score_b(a6)
	move.w	choice_wind,d3
	lea.l	wind_strengths,a0
	lsl.w	#$1,d3
	move.w	(a0,d3.w),d3
	jsr	match_random_wind
	move.w	choice_ball_control,gb_ball_control(a6)
	move.w	choice_pitch_type,gb_surface(a6)
	cmpi.w	#$5,choice_pitch_type
	bne.w	loc_1b120
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$5,d0
	swap	d0
	move.w	d0,gb_surface(a6)

loc_1b120:
	move.w	#$c00,gb_colour_a(a6)
	move.w	#$f,gb_colour_b(a6)
	lea.l	text_joystick1,a2
	move.l	a2,name_a
	lea.l	text_computer,a2
	move.l	a2,name_b
	movea.l	gb_team_a(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	clr.w	league_match_flag
	jsr	play_half

loc_1b15e:
	rts

; One or two players. Calls play_half twice with the sides changed: joystick 1 shoots first, then keeps goal. A2 = joystick 2, or 0 for the computer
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
	clr.w	gb_score_a(a6)
	clr.w	gb_score_b(a6)
	clr.l	gb_wind_x(a6)
	clr.l	gb_wind_y(a6)
	clr.w	gb_surface(a6)
	move.w	#$ff,gb_tiring_mask(a6)
	move.w	#$1,gb_ends_swapped(a6)
	move.w	#$0,gb_kick_off_team(a6)
	move.l	a2,gb_joystick_a(a6)
	move.l	a3,gb_joystick_b(a6)
	move.w	#$0,gb_practice_mode(a6)
	move.w	#$0,gb_formation_a(a6)
	move.w	#$0,gb_formation_b(a6)
	move.w	#$1,gb_practice_penalties(a6)
	move.l	#$2bf20,gb_match_end_time(a6)
	clr.l	gb_match_clock(a6)
	move.w	#$c00,gb_colour_a(a6)
	move.w	#$f,gb_colour_b(a6)
	lea.l	text_joystick1,a4
	move.l	a4,name_a
	lea.l	text_computer,a4
	move.l	a4,name_b
	movea.l	gb_team_a(a6),a5
	move.w	#$fffa,d0
	movem.l	a2-a3,-(a7)
	jsr	team_make_stats
	movea.l	gb_team_b(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	clr.w	league_match_flag
	jsr	play_half
	movem.l	(a7)+,a2-a3
	move.w	#$1,gb_ends_swapped(a6)
	move.w	#$0,gb_kick_off_team(a6)
	move.l	a3,gb_joystick_a(a6)
	move.l	a2,gb_joystick_b(a6)
	move.w	#$0,gb_practice_mode(a6)
	move.w	#$0,gb_formation_a(a6)
	move.w	#$0,gb_formation_b(a6)
	move.w	#$1,gb_practice_penalties(a6)
	move.l	#$2bf20,gb_match_end_time(a6)
	clr.l	gb_match_clock(a6)
	move.w	gb_score_a(a6),d0
	move.w	gb_score_b(a6),gb_score_a(a6)
	move.w	d0,gb_score_b(a6)
	move.w	#$f,gb_colour_a(a6)
	move.w	#$c00,gb_colour_b(a6)
	lea.l	text_joystick1,a2
	move.l	a2,name_b
	lea.l	text_computer,a2
	move.l	a2,name_a
	movea.l	gb_team_a(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	movea.l	gb_team_b(a6),a5
	move.w	#$fffa,d0
	jsr	team_make_stats
	clr.w	league_match_flag
	jsr	play_half

loc_1b2d0:
	rts

; One or two players: asks for the class of each side, sets names and joysticks, then single_game_run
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
	move.l	a3,gb_joystick_a(a6)
	clr.l	gb_joystick_b(a6)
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
	move.l	a3,gb_joystick_a(a6)
	move.w	choice_class_joystick1,d0
	jsr	menu_select
	move.w	d0,choice_class_joystick1
	move.w	d0,class_a
	lea.l	menu_class_b,a2
	lea.l	joystick2,a3
	move.l	a3,gb_joystick_b(a6)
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

; OPTIONS: match length, ball control, wind, pitch type and league level, each with a menu of its own. Comes back here until the last choice, exit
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

; Third choice of the main menu: menu_league with the league level and ball control chosen under OPTIONS
menu_league_start:
	move.w	choice_league_level,d0
	move.w	choice_ball_control,d1
	jmp	loc_1d02e

; Fills in the skills of both teams from class_a and class_b
single_game_stats:
	movea.l	gb_team_a(a6),a5
	move.w	class_a,d0
	neg.w	d0
	subi.w	#$1,d0
	jsr	team_make_stats
	movea.l	gb_team_b(a6),a5
	move.w	class_b,d0
	neg.w	d0
	subi.w	#$1,d0
	jsr	team_make_stats
	rts

; Colours, wind, ball control and pitch from the options, the match, then PLAY AGAIN?
single_game_run:
	move.w	#$f,gb_colour_a(a6)
	move.w	#$c00,gb_colour_b(a6)
	move.w	choice_ball_control,gb_ball_control(a6)
	move.w	choice_pitch_type,gb_surface(a6)
	cmpi.w	#$5,choice_pitch_type
	bne.w	loc_1b582
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$5,d0
	swap	d0
	move.w	d0,gb_surface(a6)

loc_1b582:
	move.w	choice_wind,d3
	lea.l	wind_strengths,a0
	lsl.w	#$1,d3
	move.w	(a0,d3.w),d3
	jsr	match_random_wind
	move.w	choice_ball_control,gb_ball_control(a6)
	jsr	single_game_stats(pc)
	jsr	play_match
	lea.l	menu_play_again,a2
	lea.l	joystick1,a3
	clr.w	d0
	jsr	menu_select
	cmpi.w	#$0,d0
	beq.w	single_game_run
	rts

; Every menu starts on its first choice, and a half lasts 5 minutes (15000 frames)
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
	cmpi.b	#$0,(custom+vhposr).l
	bne.s	game_init
	move.w	#$20,(custom+dmacon).l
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
	move.w	#$0,gb_ends_swapped(a6)
	move.w	#$0,gb_kick_off_team(a6)
	move.l	#$0,gb_joystick_a(a6)
	move.l	#$0,gb_joystick_b(a6)
	move.w	#$0,gb_practice_mode(a6)
	move.w	#$0,gb_formation_a(a6)
	move.w	#$0,gb_formation_b(a6)
	move.w	#$0,gb_practice_penalties(a6)
	jsr	credits_screen

loc_1b6be:
	jsr	main_menu(pc)
	bra.s	loc_1b6be

; D1 = D1 limited to 0-100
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

; D0 = row of team_class_table minus 6. Copies speed (+/- 5 at random), accuracy, ball control, stamina and aggression (+/- 15%) per player, and writes his name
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
	move.w	d1,pl_skill_speed(a5)
	move.w	(a3)+,d1
	move.w	d1,pl_skill_accuracy(a5)
	move.w	(a3)+,d1
	move.w	d1,pl_skill_control(a5)
	move.w	(a3)+,d1
	move.w	d1,pl_skill_stamina(a5)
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
	move.w	d1,pl_skill_aggression(a5)
	movea.l	a5,a2
	adda.l	#pl_name,a2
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
	clr.w	pl_cards(a5)
	clr.w	pl_fouls(a5)
	adda.l	#$172,a5
	dbra	d7,loc_1b6f6
	rts

; Prints the credits on the scoreboard, fades them in and waits 5 seconds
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

; Texts of the credits, each in the middle of the code that prints it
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

; As above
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

; As above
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

; As above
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

; As above
credit_copyright:
	dc.b	' COPYRIGHT ',0

loc_1b936:
	move.w	#$103,print_style
	lea.l	credit_publisher,a4
	jsr	print_string
	bra.w	loc_1b954

; As above
credit_publisher:
	dc.b	'ANCO ',0

loc_1b954:
	move.w	#$10a,print_style
	lea.l	credit_year,a4
	jsr	print_string
	bra.w	loc_1b972

; As above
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

; Loads the scoreboard picture. A6 = game_block from here on. Moves A5, the end of the memory in use
frontend_load:
	lea.l	game_block,a6
	move.l	a6,game_block_pointer
	movea.l	gb_engine_load(a6),a2
	jsr	(a2)
	lea.l	frame_hook_empty,a2
	move.l	a2,gb_frame_hook(a6)
	move.w	#$1f,d0
	lea.l	(custom+color).l,a0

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
	lea.l	(custom+color).l,a3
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
	move.w	#$4881,diwstrt(a4)
	move.w	#$10c1,diwstop(a4)
	rts

; empty. Called before every half, disk prompt and team edit: a hook that does nothing here
hook_empty_1:
	rts

; empty. Called at start-up and before each menu picture
hook_empty_2:
	rts
	dc.w	$4e75

; Leaves through fatal_exit
front_end_stop:
	lea.l	game_block,a6
	movea.l	gb_fatal_exit(a6),a2
	jmp	(a2)

; Sum of 20 random numbers 0-99, minus 1000: bell-shaped, -1000 to +980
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

; Rolls the match wind: wind_x, wind_y = rnd_bell * D3 (16.16)
match_random_wind:
	jsr	rnd_bell(pc)
	muls.w	d3,d1
	move.l	d1,gb_wind_x(a6)
	jsr	rnd_bell(pc)
	muls.w	d3,d1
	move.l	d1,gb_wind_y(a6)
	rts

; Reads the picture file named by A3 to menu_memory + $A028 and returns A4 there. Tries again until the file opens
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

; Unpacks the picture file A3 into the league screen at x D0, y D1. D3 = bytes to unpack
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

; Choose a button on a league screen with joystick 1, starting at the first. A2 = list of buttons. Returns D6
button_select:
	move.w	#$0,d6

; The same, starting at button D6
button_select_from:
	movea.l	a2,a5
	adda.l	#$2,a2
	move.w	(a2)+,d5
	move.w	#$ffff,menu_last_stick

; Draws the box round button D6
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

; Loop until the stick moves (next button, does not wrap) or FIRE is down
button_wait:
	jsr	joystick_read
	tst.w	js_fire(a4)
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

; FIRE: takes the box away again
button_chosen:
	jsr	box_draw_xor
	rts

; Waits D2 + 1 frames
wait_frames:
	movem.l	d0-d2/a0-a2,-(a7)

loc_1bdfc:
	jsr	wait_vblank
	dbra	d2,loc_1bdfc
	movem.l	(a7)+,d0-d2/a0-a2
	rts

; Waits until FIRE is up on both joysticks, then until it is down on either
wait_fire:
	movem.l	d0-d2/a0-a3,-(a7)

loc_1be10:
	lea.l	joystick1,a3
	jsr	joystick_read
	jsr	wait_vblank
	tst.w	js_fire(a3)
	bmi.s	loc_1be10
	lea.l	joystick2,a3
	tst.w	js_fire(a3)
	bmi.s	loc_1be10

loc_1be34:
	lea.l	joystick1,a3
	jsr	joystick_read
	jsr	wait_vblank
	tst.w	js_fire(a3)
	bmi.w	loc_1be5a
	lea.l	joystick2,a3
	tst.w	js_fire(a3)
	bpl.s	loc_1be34

loc_1be5a:
	movem.l	(a7)+,d0-d2/a0-a3
	rts
