; menus.s - program header, start-up, main menu, single game, options, team stats, wind

; Entry point, after the 28-byte GEMDOS header left over from the Atari ST
start:
	jmp	game_init                           	; 1b01c

; The scoreboard menu. The choice picks a routine from menu_actions. Never returns: loops for ever
main_menu:
	jsr	show_scoreboard                           	; 1b022
	lea.l	menu_main,a2                        	; 1b028
	lea.l	joystick1,a3                        	; 1b02e
	move.w	last_main_choice,d0                        	; 1b034
	jsr	menu_select                         	; 1b03a
	move.w	d0,last_main_choice                        	; 1b040
	lea.l	menu_actions,a4                     	; 1b046
	move.w	d0,d1                               	; 1b04c
	lsl.w	#$2,d1                              	; 1b04e
	movea.l	(a4,d1.w),a4                        	; 1b050
	jsr	(a4)                                	; 1b054
	jmp	main_menu(pc)                       	; 1b056
	dc.w	$4e75                               	; 1b05a

; One team, joystick 1, no opponents and no whistle (practice_mode = 1). Up or down the pitch
menu_practice_skills:
	lea.l	menu_practice,a2                        	; 1b05c
	lea.l	joystick1,a3                        	; 1b062
	move.w	choice_practice_skills,d0                        	; 1b068
	jsr	menu_select                         	; 1b06e
	move.w	d0,choice_practice_skills                        	; 1b074
	cmpi.w	#$2,d0                              	; 1b07a
	beq.w	loc_1b10a                           	; 1b07e
	move.w	d0,gb_ends_swapped(a6)              	; 1b082
	move.w	#$0,gb_kick_off_team(a6)            	; 1b086
	move.l	a3,gb_joystick_a(a6)                	; 1b08c
	move.l	#$0,gb_joystick_b(a6)               	; 1b090
	move.w	#$1,gb_practice_mode(a6)            	; 1b098
	move.w	#$0,gb_formation_a(a6)              	; 1b09e
	move.w	#$0,gb_formation_b(a6)              	; 1b0a4
	move.w	#$0,gb_practice_penalties(a6)       	; 1b0aa
	move.l	#$2bf20,gb_match_end_time(a6)       	; 1b0b0
	clr.l	gb_match_clock(a6)                  	; 1b0b8
	clr.w	gb_score_a(a6)                      	; 1b0bc
	clr.w	gb_score_b(a6)                      	; 1b0c0
	clr.l	gb_wind_x(a6)                       	; 1b0c4
	clr.l	gb_wind_y(a6)                       	; 1b0c8
	move.w	#$c00,gb_colour_a(a6)               	; 1b0cc
	move.w	#$f,gb_colour_b(a6)                 	; 1b0d2
	lea.l	text_joystick1,a2                        	; 1b0d8
	move.l	a2,name_a                        	; 1b0de
	lea.l	text_computer,a2                        	; 1b0e4
	move.l	a2,name_b                        	; 1b0ea
	movea.l	gb_team_a(a6),a5                    	; 1b0f0
	move.w	#$fffa,d0                           	; 1b0f4
	jsr	team_make_stats                     	; 1b0f8
	clr.w	league_match_flag                           	; 1b0fe
	jsr	play_half                           	; 1b104

loc_1b10a:
	rts	                                    	; 1b10a

; One or two players. Calls play_half twice with the sides changed: joystick 1 shoots first, then keeps goal. A2 = joystick 2, or 0 for the computer
menu_practice_penalties:
	lea.l	menu_penalties,a2                        	; 1b10c
	lea.l	joystick1,a3                        	; 1b112
	move.w	choice_practice_penalties,d0                        	; 1b118
	jsr	menu_select                         	; 1b11e
	move.w	d0,choice_practice_penalties                        	; 1b124
	movea.l	#$0,a2                              	; 1b12a
	cmpi.w	#$2,d0                              	; 1b130
	beq.w	loc_1b272                           	; 1b134
	tst.w	d0                                  	; 1b138
	beq.w	loc_1b144                           	; 1b13a
	lea.l	joystick2,a2                        	; 1b13e

loc_1b144:
	clr.w	gb_score_a(a6)                      	; 1b144
	clr.w	gb_score_b(a6)                      	; 1b148
	clr.l	gb_wind_x(a6)                       	; 1b14c
	clr.l	gb_wind_y(a6)                       	; 1b150
	move.w	#$1,gb_ends_swapped(a6)             	; 1b154
	move.w	#$0,gb_kick_off_team(a6)            	; 1b15a
	move.l	a2,gb_joystick_a(a6)                	; 1b160
	move.l	a3,gb_joystick_b(a6)                	; 1b164
	move.w	#$0,gb_practice_mode(a6)            	; 1b168
	move.w	#$0,gb_formation_a(a6)              	; 1b16e
	move.w	#$0,gb_formation_b(a6)              	; 1b174
	move.w	#$1,gb_practice_penalties(a6)       	; 1b17a
	move.l	#$2bf20,gb_match_end_time(a6)       	; 1b180
	clr.l	gb_match_clock(a6)                  	; 1b188
	move.w	#$c00,gb_colour_a(a6)               	; 1b18c
	move.w	#$f,gb_colour_b(a6)                 	; 1b192
	lea.l	text_joystick1,a4                        	; 1b198
	move.l	a4,name_a                        	; 1b19e
	lea.l	text_computer,a4                        	; 1b1a4
	move.l	a4,name_b                        	; 1b1aa
	movea.l	gb_team_a(a6),a5                    	; 1b1b0
	move.w	#$fffa,d0                           	; 1b1b4
	movem.l	a2-a3,-(a7)                         	; 1b1b8
	jsr	team_make_stats                     	; 1b1bc
	movea.l	gb_team_b(a6),a5                    	; 1b1c2
	move.w	#$fffa,d0                           	; 1b1c6
	jsr	team_make_stats                     	; 1b1ca
	clr.w	league_match_flag                           	; 1b1d0
	jsr	play_half                           	; 1b1d6
	movem.l	(a7)+,a2-a3                         	; 1b1dc
	move.w	#$1,gb_ends_swapped(a6)             	; 1b1e0
	move.w	#$0,gb_kick_off_team(a6)            	; 1b1e6
	move.l	a3,gb_joystick_a(a6)                	; 1b1ec
	move.l	a2,gb_joystick_b(a6)                	; 1b1f0
	move.w	#$0,gb_practice_mode(a6)            	; 1b1f4
	move.w	#$0,gb_formation_a(a6)              	; 1b1fa
	move.w	#$0,gb_formation_b(a6)              	; 1b200
	move.w	#$1,gb_practice_penalties(a6)       	; 1b206
	move.l	#$2bf20,gb_match_end_time(a6)       	; 1b20c
	clr.l	gb_match_clock(a6)                  	; 1b214
	move.w	gb_score_a(a6),d0                   	; 1b218
	move.w	gb_score_b(a6),gb_score_a(a6)       	; 1b21c
	move.w	d0,gb_score_b(a6)                   	; 1b222
	move.w	#$f,gb_colour_a(a6)                 	; 1b226
	move.w	#$c00,gb_colour_b(a6)               	; 1b22c
	lea.l	text_joystick1,a2                        	; 1b232
	move.l	a2,name_b                        	; 1b238
	lea.l	text_computer,a2                        	; 1b23e
	move.l	a2,name_a                        	; 1b244
	movea.l	gb_team_a(a6),a5                    	; 1b24a
	move.w	#$fffa,d0                           	; 1b24e
	jsr	team_make_stats                     	; 1b252
	movea.l	gb_team_b(a6),a5                    	; 1b258
	move.w	#$fffa,d0                           	; 1b25c
	jsr	team_make_stats                     	; 1b260
	clr.w	league_match_flag                           	; 1b266
	jsr	play_half                           	; 1b26c

loc_1b272:
	rts	                                    	; 1b272

; One or two players: asks for the class of each side, sets names and joysticks, then single_game_run
menu_single_game:
	lea.l	menu_single,a2                        	; 1b274
	lea.l	joystick1,a3                        	; 1b27a
	move.w	choice_single_game,d0                        	; 1b280
	jsr	menu_select                         	; 1b286
	move.w	d0,choice_single_game                        	; 1b28c
	cmpi.w	#$3,d0                              	; 1b292
	beq.w	loc_1b2ae                           	; 1b296
	cmpi.w	#$2,d0                              	; 1b29a
	beq.w	loc_1b39c                           	; 1b29e
	cmpi.w	#$0,d0                              	; 1b2a2
	beq.w	loc_1b2b0                           	; 1b2a6
	bra.w	loc_1b326                           	; 1b2aa

loc_1b2ae:
	rts	                                    	; 1b2ae

loc_1b2b0:
	lea.l	menu_class_computer,a2                        	; 1b2b0
	lea.l	joystick1,a3                        	; 1b2b6
	move.l	a3,gb_joystick_a(a6)                	; 1b2bc
	clr.l	gb_joystick_b(a6)                   	; 1b2c0
	move.w	choice_class_computer,d0                        	; 1b2c4
	jsr	menu_select                         	; 1b2ca
	move.w	d0,choice_class_computer                        	; 1b2d0
	move.w	d0,class_b                        	; 1b2d6
	lea.l	menu_class_joystick1,a2                        	; 1b2dc
	lea.l	joystick1,a3                        	; 1b2e2
	move.w	choice_class_joystick1,d0                        	; 1b2e8
	jsr	menu_select                         	; 1b2ee
	move.w	d0,choice_class_joystick1                        	; 1b2f4
	move.w	d0,class_a                        	; 1b2fa
	lea.l	text_joystick1,a2                        	; 1b300
	move.l	a2,name_a                        	; 1b306
	lea.l	text_computer,a2                        	; 1b30c
	move.l	a2,name_b                        	; 1b312
	clr.w	league_match_flag                           	; 1b318
	jsr	single_game_run                           	; 1b31e
	rts	                                    	; 1b324

loc_1b326:
	lea.l	menu_class_joystick1,a2                        	; 1b326
	lea.l	joystick1,a3                        	; 1b32c
	move.l	a3,gb_joystick_a(a6)                	; 1b332
	move.w	choice_class_joystick1,d0                        	; 1b336
	jsr	menu_select                         	; 1b33c
	move.w	d0,choice_class_joystick1                        	; 1b342
	move.w	d0,class_a                        	; 1b348
	lea.l	menu_class_b,a2                        	; 1b34e
	lea.l	joystick2,a3                        	; 1b354
	move.l	a3,gb_joystick_b(a6)                	; 1b35a
	move.w	choice_class_joystick2,d0                        	; 1b35e
	jsr	menu_select                         	; 1b364
	move.w	d0,choice_class_joystick2                        	; 1b36a
	move.w	d0,class_b                        	; 1b370
	lea.l	text_joystick1,a2                        	; 1b376
	move.l	a2,name_a                        	; 1b37c
	lea.l	text_joystick2,a2                        	; 1b382
	move.l	a2,name_b                        	; 1b388
	clr.w	league_match_flag                           	; 1b38e
	jsr	single_game_run                           	; 1b394
	rts	                                    	; 1b39a

loc_1b39c:
	rts	                                    	; 1b39c

; Sets match_length, frames in a half, from match_lengths
menu_match_length:
	lea.l	menu_length,a2                        	; 1b39e
	lea.l	joystick1,a3                        	; 1b3a4
	move.w	choice_match_length,d0                        	; 1b3aa
	jsr	menu_select                         	; 1b3b0
	move.w	d0,choice_match_length                        	; 1b3b6
	lsl.w	#$2,d0                              	; 1b3bc
	lea.l	match_lengths,a2                        	; 1b3be
	move.l	(a2,d0.w),match_length                 	; 1b3c4
	rts	                                    	; 1b3cc

; Fills in the skills of both teams from class_a and class_b
single_game_stats:
	movea.l	gb_team_a(a6),a5                    	; 1b3ce
	move.w	class_a,d0                        	; 1b3d2
	neg.w	d0                                  	; 1b3d8
	subi.w	#$1,d0                              	; 1b3da
	jsr	team_make_stats                     	; 1b3de
	movea.l	gb_team_b(a6),a5                    	; 1b3e4
	move.w	class_b,d0                        	; 1b3e8
	neg.w	d0                                  	; 1b3ee
	subi.w	#$1,d0                              	; 1b3f0
	jsr	team_make_stats                     	; 1b3f4
	rts	                                    	; 1b3fa

; Colours, wind (only if both classes are National or International), the match, then PLAY AGAIN?
single_game_run:
	move.w	#$f,gb_colour_a(a6)                 	; 1b3fc
	move.w	#$c00,gb_colour_b(a6)               	; 1b402
	clr.l	gb_wind_x(a6)                       	; 1b408
	clr.l	gb_wind_y(a6)                       	; 1b40c
	cmpi.w	#$2,class_a                       	; 1b410
	bgt.w	loc_1b42e                           	; 1b418
	cmpi.w	#$2,class_b                       	; 1b41c
	bgt.w	loc_1b42e                           	; 1b424
	jsr	match_random_wind                   	; 1b428

loc_1b42e:
	jsr	single_game_stats(pc)                       	; 1b42e
	jsr	play_match                           	; 1b432
	lea.l	menu_play_again,a2                        	; 1b438
	lea.l	joystick1,a3                        	; 1b43e
	clr.w	d0                                  	; 1b444
	jsr	menu_select                         	; 1b446
	cmpi.w	#$0,d0                              	; 1b44c
	beq.s	single_game_run                           	; 1b450
	rts	                                    	; 1b452

; Every menu starts on its first choice, and a half lasts 5 minutes (15000 frames)
menu_vars_reset:
	clr.w	last_main_choice                           	; 1b454
	clr.w	choice_practice_skills                           	; 1b45a
	clr.w	choice_practice_penalties                           	; 1b460
	clr.w	choice_single_game                           	; 1b466
	clr.w	choice_class_computer                           	; 1b46c
	clr.w	choice_class_joystick1                           	; 1b472
	clr.w	choice_class_joystick2                           	; 1b478
	clr.w	choice_unused                           	; 1b47e
	clr.w	choice_match_length                           	; 1b484
	move.l	#$3a98,match_length                    	; 1b48a
	rts	                                    	; 1b494

; wait for top of frame, sprites off, load everything, then loop forever on main_menu
game_init:

loc_1b49e:
	cmpi.b	#$0,(custom+vhposr).l               	; 1b49e
	bne.s	loc_1b49e                           	; 1b4a6
	move.w	#$20,(custom+dmacon).l              	; 1b4a8
	jsr	save_exit_sp                        	; 1b4b0
	jsr	frontend_load                       	; 1b4bc
	jsr	loading_done
	move.l	a5,engine_memory                        	; 1b4c2
	jsr	show_scoreboard                           	; 1b4c8
	clr.w	language                           	; 1b4ce
	lea.l	menu_language,a2                        	; 1b4d4
	lea.l	joystick1,a3                        	; 1b4da
	clr.w	d0                                  	; 1b4e0
	jsr	menu_select                         	; 1b4e2
	move.w	d0,language                        	; 1b4e8
	jsr	hook_empty_2                           	; 1b4ee
	jsr	league_init                           	; 1b4f4
	jsr	menu_vars_reset(pc)                 	; 1b4fa
	move.w	#$0,gb_ends_swapped(a6)             	; 1b4fe
	move.w	#$0,gb_kick_off_team(a6)            	; 1b504
	move.l	#$0,gb_joystick_a(a6)               	; 1b50a
	move.l	#$0,gb_joystick_b(a6)               	; 1b512
	move.w	#$0,gb_practice_mode(a6)            	; 1b51a
	move.w	#$0,gb_formation_a(a6)              	; 1b520
	move.w	#$0,gb_formation_b(a6)              	; 1b526
	move.w	#$0,gb_practice_penalties(a6)       	; 1b52c
	jsr	credits_screen                           	; 1b532

loc_1b538:
	jsr	main_menu(pc)                       	; 1b538
	bra.s	loc_1b538                           	; 1b53c
	dc.w	$0000                               	; 1b53e

; D1 = D1 limited to 0-100
clamp_0_100:
	tst.w	d1                                  	; 1b540
	bge.w	loc_1b54e                           	; 1b542
	move.w	#$0,d1                              	; 1b546
	bra.w	loc_1b55a                           	; 1b54a

loc_1b54e:
	cmpi.w	#$64,d1                             	; 1b54e
	ble.w	loc_1b55a                           	; 1b552
	move.w	#$64,d1                             	; 1b556

loc_1b55a:
	rts	                                    	; 1b55a

; D0 = row of team_class_table minus 6: -6..-1 the classes, 0..7 the league countries. Copies speed/accuracy/stamina/aggression per player, each +/- 10 at random
team_make_stats:
	addi.w	#$6,d0                              	; 1b55c
	mulu.w	#$4,d0                              	; 1b560
	lea.l	team_class_table,a2                 	; 1b564
	movea.l	(a2,d0.w),a3                        	; 1b56a
	moveq	#10,d7                              	; 1b56e

loc_1b570:
	move.w	(a3)+,d1                            	; 1b570
	jsr	random                              	; 1b572
	move.w	rnd_seed,d2                         	; 1b578
	andi.l	#$ffff,d2                           	; 1b57e
	divu.w	#$14,d2                             	; 1b584
	swap	d2                                  	; 1b588
	add.w	d2,d1                               	; 1b58a
	subi.w	#$a,d1                              	; 1b58c
	move.w	d1,pl_skill_speed(a5)               	; 1b590
	move.w	(a3)+,d1                            	; 1b594
	jsr	random                              	; 1b596
	move.w	rnd_seed,d2                         	; 1b59c
	andi.l	#$ffff,d2                           	; 1b5a2
	divu.w	#$14,d2                             	; 1b5a8
	swap	d2                                  	; 1b5ac
	add.w	d2,d1                               	; 1b5ae
	subi.w	#$a,d1                              	; 1b5b0
	jsr	clamp_0_100(pc)                       	; 1b5b4
	move.w	d1,pl_skill_accuracy(a5)            	; 1b5b8
	move.w	(a3)+,d1                            	; 1b5bc
	jsr	random                              	; 1b5be
	move.w	rnd_seed,d2                         	; 1b5c4
	andi.l	#$ffff,d2                           	; 1b5ca
	divu.w	#$14,d2                             	; 1b5d0
	swap	d2                                  	; 1b5d4
	add.w	d2,d1                               	; 1b5d6
	subi.w	#$a,d1                              	; 1b5d8
	jsr	clamp_0_100(pc)                       	; 1b5dc
	move.w	d1,pl_skill_stamina(a5)             	; 1b5e0
	move.w	(a3)+,d1                            	; 1b5e4
	move.w	d1,d3                               	; 1b5e6
	jsr	random                              	; 1b5e8
	move.w	rnd_seed,d2                         	; 1b5ee
	andi.l	#$ffff,d2                           	; 1b5f4
	divu.w	#$14,d2                             	; 1b5fa
	swap	d2                                  	; 1b5fe
	subi.w	#$a,d2                              	; 1b600
	muls.w	d2,d3                               	; 1b604
	divs.w	#$64,d3                             	; 1b606
	add.w	d3,d1                               	; 1b60a
	jsr	clamp_0_100(pc)                       	; 1b60c
	move.w	d1,pl_skill_aggression(a5)          	; 1b610
	movea.l	a5,a2                               	; 1b614
	adda.l	#pl_name,a2                         	; 1b616
		; text 43: PLAYER
	movea.l	#$2b,a4                             	; 1b61c
	jsr	get_text                           	; 1b622

loc_1b628:
	move.b	(a4)+,(a2)+                         	; 1b628
	bne.s	loc_1b628                           	; 1b62a
	move.w	#$b,d0                              	; 1b62c
	sub.w	d7,d0                               	; 1b630
	lsl.w	#$1,d0                              	; 1b632
	lea.l	player_number_text,a4                        	; 1b634
	move.b	(a4,d0.w),-(a2)                     	; 1b63a
	move.b	$1(a4,d0.w),$1(a2)                  	; 1b63e
	clr.b	$2(a2)                              	; 1b644
	clr.w	pl_cards(a5)                        	; 1b648
	clr.w	pl_fouls(a5)                        	; 1b64c
	adda.l	#$172,a5                            	; 1b650
	dbra	d7,loc_1b570                        	; 1b656
	rts	                                    	; 1b65a

; Prints the credits on the scoreboard, fades them in and waits 5 seconds
credits_screen:
	jsr	show_scoreboard                           	; 1b65c
	jsr	board_clear                           	; 1b662
	jsr	board_dim                           	; 1b668
	move.w	#$1,d0                              	; 1b66e
	move.w	#$0,d1                              	; 1b672
	mulu.w	#$c,d0                              	; 1b676
	addi.w	#$15,d0                             	; 1b67a
	mulu.w	#$10,d1                             	; 1b67e
	addi.w	#$1c,d1                             	; 1b682
	move.w	d0,print_x                        	; 1b686
	move.w	d1,print_y                        	; 1b68c
	move.w	#$102,print_style                     	; 1b692
	lea.l	credit_title,a4                        	; 1b69a
	jsr	print_centred                           	; 1b6a0
	bra.w	loc_1b6ba                           	; 1b6a6

; Texts of the credits, each in the middle of the code that prints it
credit_title:
	dc.b	'K-I-C-K   O-F-F',0                 	; 1b6aa

loc_1b6ba:
	move.w	#$0,d0                              	; 1b6ba
	move.w	#$2,d1                              	; 1b6be
	mulu.w	#$c,d0                              	; 1b6c2
	addi.w	#$15,d0                             	; 1b6c6
	mulu.w	#$10,d1                             	; 1b6ca
	addi.w	#$1c,d1                             	; 1b6ce
	move.w	d0,print_x                        	; 1b6d2
	move.w	d1,print_y                        	; 1b6d8
	move.w	#$10a,print_style                     	; 1b6de
	lea.l	credit_written_by,a4                        	; 1b6e6
	jsr	print_centred                           	; 1b6ec
	bra.w	loc_1b702                           	; 1b6f2

; Second line
credit_written_by:
	dc.b	'WRITTEN BY',0                      	; 1b6f6
	dc.b	$00                                 	; 1b701

loc_1b702:
	move.w	#$0,d0                              	; 1b702
	move.w	#$4,d1                              	; 1b706
	mulu.w	#$c,d0                              	; 1b70a
	addi.w	#$15,d0                             	; 1b70e
	mulu.w	#$10,d1                             	; 1b712
	addi.w	#$1c,d1                             	; 1b716
	move.w	d0,print_x                        	; 1b71a
	move.w	d1,print_y                        	; 1b720
	move.w	#$202,print_style                     	; 1b726
	lea.l	credit_author,a4                        	; 1b72e
	jsr	print_centred                           	; 1b734
	bra.w	loc_1b748                           	; 1b73a

; Third line
credit_author:
	dc.b	'DINO DINI',0                       	; 1b73e

loc_1b748:
	move.w	#$0,d0                              	; 1b748
	move.w	#$7,d1                              	; 1b74c
	mulu.w	#$c,d0                              	; 1b750
	addi.w	#$15,d0                             	; 1b754
	mulu.w	#$10,d1                             	; 1b758
	addi.w	#$1c,d1                             	; 1b75c
	move.w	d0,print_x                        	; 1b760
	move.w	d1,print_y                        	; 1b766
	move.w	#$10a,print_style                     	; 1b76c
	lea.l	credit_copyright,a4                        	; 1b774
	jsr	print_string                        	; 1b77a
	bra.w	loc_1b790                           	; 1b780

; As above
credit_copyright:
	dc.b	' COPYRIGHT ',0                     	; 1b784

loc_1b790:
	move.w	#$103,print_style                     	; 1b790
	lea.l	credit_publisher,a4                        	; 1b798
	jsr	print_string                        	; 1b79e
	bra.w	loc_1b7ae                           	; 1b7a4

; As above
credit_publisher:
	dc.b	'ANCO ',0                           	; 1b7a8

loc_1b7ae:
	move.w	#$10a,print_style                     	; 1b7ae
	lea.l	credit_year,a4                        	; 1b7b6
	jsr	print_string                        	; 1b7bc
	bra.w	loc_1b7cc                           	; 1b7c2

; As above
credit_year:
	dc.b	'1989',0                            	; 1b7c6
	dc.b	$00                                 	; 1b7cb

loc_1b7cc:
	move.w	#$12c,d2                            	; 1b7cc
	move.w	#$f0,target_colour2                      	; 1b7d0
	move.w	#$f00,target_colour3                     	; 1b7d8
	move.w	#$ff0,target_colour10                     	; 1b7e0
	jsr	fade_to_palette                           	; 1b7e8
	move.w	#$fa,d2                             	; 1b7ee
	jsr	wait_frames                           	; 1b7f2
	rts	                                    	; 1b7f8

; Calls engine_load, then loads the scoreboard picture. A6 = game_block from here on. Moves A5, the end of the memory in use
frontend_load:
	lea.l	game_block,a6                       	; 1b7fa
	move.l	a6,game_block_pointer                        	; 1b800
	movea.l	gb_engine_load(a6),a2               	; 1b806
	jsr	(a2)                                	; 1b80a
	lea.l	frame_hook_empty,a2                        	; 1b80c
	move.l	a2,gb_frame_hook(a6)                	; 1b812
	move.w	#$1f,d0                             	; 1b816
	lea.l	(custom+color).l,a0                 	; 1b81a

loc_1b820:
	clr.w	(a0)+                               	; 1b820
	dbra	d0,loc_1b820                        	; 1b822
	clr.w	choice_formation_b                           	; 1b826
	clr.w	choice_formation_a                           	; 1b82c
	movea.l	a5,a4                               	; 1b832
	lea.l	file_scoreboard,a2                        	; 1b83a
	move.l	a2,d1                               	; 1b840
	move.l	a5,scoreboard_picture                        	; 1b852
	movea.l	menu_memory,a4                        	; 1b858
	move.l	a4,d2                               	; 1b85e
	jsr	load_file
	movea.l	scoreboard_picture,a3                        	; 1b87e
	movea.l	a4,a2                               	; 1b884
	move.w	#$f,d3                              	; 1b886
	jsr	iff_palette                         	; 1b88a
	adda.l	#$118,a4                            	; 1b890
	move.l	#$7d00,d3                           	; 1b896
	jsr	iff_unpack                          	; 1b89c
	movea.l	a3,a5                               	; 1b8a2
	rts	                                    	; 1b8a4

; Loads and shows the title picture, 32 colours, while the rest loads. Uses the memory at A5 for the file but does not keep it
loading_picture:
	lea.l	file_title,a0                        	; 1b8a6
	move.l	a0,d1                               	; 1b8ac
	move.l	a5,d2                               	; 1b8c0
	jsr	load_file
	lea.l	(custom+color).l,a3                 	; 1b8e0
	movea.l	a5,a4                               	; 1b8e6
	movea.l	a4,a2                               	; 1b8e8
	move.w	#$1f,d3                             	; 1b8ea
	jsr	iff_palette                         	; 1b8ee
	movea.l	menu_memory,a3                        	; 1b8f4
	adda.l	#$e4,a4                             	; 1b8fa
	move.l	#$9c40,d3                           	; 1b900
	jsr	iff_unpack                          	; 1b906
	movea.l	menu_memory,a2                        	; 1b90c
	jsr	show_screen_5pl                           	; 1b912
	move.w	#$4881,diwstrt(a4)                  	; 1b918
	move.w	#$10c1,diwstop(a4)                  	; 1b91e
	rts	                                    	; 1b924

; empty. Called before every half, disk prompt and team edit: a hook that does nothing here
hook_empty_1:
	rts	                                    	; 1b926

; empty. Called at start-up and before each menu picture
hook_empty_2:
	rts	                                    	; 1b928
	dc.w	$4e75                               	; 1b92a

; Leaves through fatal_exit
front_end_stop:
	lea.l	game_block,a6                       	; 1b92c
	movea.l	gb_fatal_exit(a6),a2                	; 1b932
	jmp	(a2)                                	; 1b936

; sum of five rnd(400) minus 1000: bell-shaped, -1000..+995
rnd_bell:
	jsr	random                              	; 1b938
	move.w	rnd_seed,d0                         	; 1b93e
	andi.l	#$ffff,d0                           	; 1b944
	divu.w	#$190,d0                            	; 1b94a
	swap	d0                                  	; 1b94e
	jsr	random                              	; 1b950
	move.w	rnd_seed,d1                         	; 1b956
	andi.l	#$ffff,d1                           	; 1b95c
	divu.w	#$190,d1                            	; 1b962
	swap	d1                                  	; 1b966
	add.w	d0,d1                               	; 1b968
	jsr	random                              	; 1b96a
	move.w	rnd_seed,d0                         	; 1b970
	andi.l	#$ffff,d0                           	; 1b976
	divu.w	#$190,d0                            	; 1b97c
	swap	d0                                  	; 1b980
	add.w	d0,d1                               	; 1b982
	jsr	random                              	; 1b984
	move.w	rnd_seed,d0                         	; 1b98a
	andi.l	#$ffff,d0                           	; 1b990
	divu.w	#$190,d0                            	; 1b996
	swap	d0                                  	; 1b99a
	add.w	d0,d1                               	; 1b99c
	jsr	random                              	; 1b99e
	move.w	rnd_seed,d0                         	; 1b9a4
	andi.l	#$ffff,d0                           	; 1b9aa
	divu.w	#$190,d0                            	; 1b9b0
	swap	d0                                  	; 1b9b4
	add.w	d0,d1                               	; 1b9b6
	subi.w	#$3e8,d1                            	; 1b9b8
	rts	                                    	; 1b9bc

; rolls the match wind: wind_x/y = rnd_bell * 100 (16.16), i.e. up to about +/-1.5 px per frame
match_random_wind:
	jsr	rnd_bell(pc)                        	; 1b9be
	muls.w	#$64,d1                             	; 1b9c2
	move.l	d1,gb_wind_x(a6)                    	; 1b9c6
	jsr	rnd_bell(pc)                        	; 1b9ca
	muls.w	#$64,d1                             	; 1b9ce
	move.l	d1,gb_wind_y(a6)                    	; 1b9d2
	rts	                                    	; 1b9d6

; Reads the picture file named by A3 to menu_memory + $A028 and returns A4 there. Tries again until the file opens
load_league_strip:
	movem.l	d0-d7/a0-a3/a5-a6,-(a7)             	; 1b9d8

loc_1b9dc:
	move.l	a3,d1                               	; 1b9dc
	move.l	menu_memory,d2                        	; 1b9f2
	addi.l	#$a028,d2                           	; 1b9f8
	jsr	load_file
	movea.l	d2,a4                               	; 1ba1c
	movem.l	(a7)+,d0-d7/a0-a3/a5-a6             	; 1ba1e
	rts	                                    	; 1ba22

; Unpacks the picture file A3 into the league screen at x D0, y D1. D3 = bytes to unpack
draw_league_strip:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1ba24
	jsr	load_league_strip(pc)                       	; 1ba28
	mulu.w	#$a0,d1                             	; 1ba2c
	ext.l	d0                                  	; 1ba30
	divu.w	#$10,d0                             	; 1ba32
	lsl.w	#$1,d0                              	; 1ba36
	add.w	d0,d1                               	; 1ba38
	movea.l	menu_memory,a3                        	; 1ba3a
	adda.l	d1,a3                               	; 1ba40
	swap	d0                                  	; 1ba42
	adda.l	#$b4,a4                             	; 1ba44
	jsr	iff_unpack                          	; 1ba4a
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1ba50
	rts	                                    	; 1ba54

; Choose a button on a league screen with joystick 1, starting at the first. A2 = list of buttons. Returns D6
button_select:
	move.w	#$0,d6                              	; 1ba56

; The same, starting at button D6
button_select_from:
	movea.l	a2,a5                               	; 1ba5a
	adda.l	#$2,a2                              	; 1ba5c
	move.w	(a2)+,d5                            	; 1ba62
	move.w	#$ffff,menu_last_stick                    	; 1ba64

; Draws the box round button D6
button_highlight:
	movea.l	a2,a3                               	; 1ba6c
	move.w	d6,d7                               	; 1ba6e
	lsl.w	#$3,d7                              	; 1ba70
	add.w	d6,d7                               	; 1ba72
	add.w	d6,d7                               	; 1ba74
	ext.l	d7                                  	; 1ba76
	adda.l	d7,a3                               	; 1ba78
	move.w	(a3)+,d0                            	; 1ba7a
	move.w	(a3)+,d1                            	; 1ba7c
	move.w	(a3)+,d3                            	; 1ba7e
	move.w	(a3)+,d4                            	; 1ba80
	move.w	(a3)+,d2                            	; 1ba82
	jsr	box_draw_xor                           	; 1ba84
	lea.l	joystick1,a4                        	; 1ba8a

; Loop until the stick moves (next button, does not wrap) or FIRE is down
button_wait:
	jsr	joystick_read                       	; 1ba90
	tst.w	js_fire(a4)                         	; 1ba96
	bmi.w	button_chosen                           	; 1ba9a
	move.w	(a4),d7                             	; 1ba9e
	cmp.w	menu_last_stick,d7                        	; 1baa0
	beq.s	button_wait                           	; 1baa6
	move.w	d7,menu_last_stick                        	; 1baa8
	tst.w	(a5)                                	; 1baae
	beq.w	loc_1babc                           	; 1bab0
	subi.w	#$2,d7                              	; 1bab4
	andi.w	#$7,d7                              	; 1bab8

loc_1babc:
	cmpi.w	#$2,d7                              	; 1babc
	beq.w	loc_1baca                           	; 1bac0
	cmpi.w	#$6,d7                              	; 1bac4
	bne.s	button_wait                           	; 1bac8

loc_1baca:
	lsr.w	#$1,d7                              	; 1baca
	subi.w	#$2,d7                              	; 1bacc
	sub.w	d7,d6                               	; 1bad0
	bpl.w	loc_1bada                           	; 1bad2
	move.w	#$0,d6                              	; 1bad6

loc_1bada:
	cmp.w	d5,d6                               	; 1bada
	ble.w	loc_1bae2                           	; 1badc
	move.w	d5,d6                               	; 1bae0

loc_1bae2:
	jsr	box_draw_xor                           	; 1bae2
	bra.s	button_highlight                           	; 1bae8

; FIRE: takes the box away again
button_chosen:
	jsr	box_draw_xor                           	; 1baea
	rts	                                    	; 1baf0

; Waits D2 + 1 frames
wait_frames:
	movem.l	d0-d2/a0-a2,-(a7)                   	; 1baf2

loc_1baf6:
	jsr	wait_vblank                         	; 1baf6
	dbra	d2,loc_1baf6                        	; 1bafc
	movem.l	(a7)+,d0-d2/a0-a2                   	; 1bb00
	rts	                                    	; 1bb04

; Waits until FIRE is up on both joysticks, then until it is down on either
wait_fire:
	movem.l	d0-d2/a0-a3,-(a7)                   	; 1bb06

loc_1bb0a:
	lea.l	joystick1,a3                        	; 1bb0a
	jsr	joystick_read                       	; 1bb10
	jsr	wait_vblank                         	; 1bb16
	tst.w	js_fire(a3)                         	; 1bb1c
	bmi.s	loc_1bb0a                           	; 1bb20
	lea.l	joystick2,a3                        	; 1bb22
	tst.w	js_fire(a3)                         	; 1bb28
	bmi.s	loc_1bb0a                           	; 1bb2c

loc_1bb2e:
	lea.l	joystick1,a3                        	; 1bb2e
	jsr	joystick_read                       	; 1bb34
	jsr	wait_vblank                         	; 1bb3a
	tst.w	js_fire(a3)                         	; 1bb40
	bmi.w	loc_1bb54                           	; 1bb44
	lea.l	joystick2,a3                        	; 1bb48
	tst.w	js_fire(a3)                         	; 1bb4e
	bpl.s	loc_1bb2e                           	; 1bb52

loc_1bb54:
	movem.l	(a7)+,d0-d2/a0-a3                   	; 1bb54
	rts	                                    	; 1bb58
