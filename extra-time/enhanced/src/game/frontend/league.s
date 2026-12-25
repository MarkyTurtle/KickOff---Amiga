; league.s - league competition: tables, fixtures, results, load and save

; A file at the start could not be opened: error number in D0, then stops
; Not used here: belonged to the original's loader
load_failed:
	move.l	#$ff88ee8f,d0
	jmp	fatal_exit
	dc.w	$203c,$ffff,$0001
	jmp	fatal_exit

; Prints the text at A4 (small font) in the middle of the screen
print_middle:
	movem.l	d0-d7/a0-a6,-(a7)
	moveq	#-1,d0
	move.l	a4,-(a7)

loc_1cc80:
	addq.w	#$1,d0
	tst.b	(a4)+
	bne.s	loc_1cc80
	movea.l	(a7)+,a4
	lsr.w	#$1,d0
	move.w	#$1a,d1
	sub.w	d0,d1
	mulu.w	#$6,d1
	move.w	d1,print_x
	jsr	print_string
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Start-up: names in the chosen language, all played by the computer, and league_disk_init
league_init:
	jsr	league_default_names
	lea.l	league_table,a3
	move.w	#$7,d7

loc_1ccb6:
	clr.w	lr_who(a3)
	adda.l	#$10,a3
	dbra	d7,loc_1ccb6
	jsr	league_disk_init
	rts

; Copies the 8 country names of the chosen language to league_names
league_default_names:
	lea.l	country_names,a3
	move.w	language,d7
	lsl.w	#$2,d7
	movea.l	(a3,d7.w),a3
	lea.l	league_names,a2
	move.w	#$0,d7

loc_1cce8:
	move.w	d7,d6
	lsl.w	#$4,d6

loc_1ccec:
	move.b	(a3)+,(a2,d6.w)
	beq.w	loc_1ccf8
	addq.w	#$1,d6
	bra.s	loc_1ccec

loc_1ccf8:
	addq.w	#$1,d7
	cmpi.w	#$8,d7
	bne.s	loc_1cce8
	rts

; Prints the name of row D7 at its place in the table. XOR: a second call removes it
league_name_draw:
	lea.l	league_table,a3
	move.w	d7,d6
	mulu.w	#$10,d6
	adda.l	d6,a3
	lea.l	league_names,a4
	move.w	lr_position(a3),d1
	mulu.w	#$10,d1
	addi.w	#$58,d1
	move.w	d1,print_y
	move.w	#$20,print_x
	move.w	#$56,print_style
	move.w	d7,d0
	mulu.w	#$10,d0
	adda.l	d0,a4
	jsr	print_string
	rts

; Draws row D7 of the table: who plays, name, played, won, drawn, lost, points, and its colour
league_row_draw:
	movem.l	d0-d7/a0-a6,-(a7)
	jsr	league_name_draw(pc)
	lea.l	league_columns,a2
	lea.l	league_table,a3
	move.w	d7,d6
	mulu.w	#$10,d6
	adda.l	d6,a3
	lea.l	league_colours,a4
	move.w	d7,d5
	lsl.w	#$1,d5
	move.w	lr_position(a3),d4
	lsl.w	#$1,d4
	lea.l	target_colour1,a5
	move.w	(a4,d5.w),(a5,d4.w)
	move.w	(a2)+,print_x
	addi.w	#$2,print_x
	move.w	(a3)+,d0
	cmpi.w	#$3,d0
	beq.w	loc_1cda8
	cmpi.w	#$0,d0
	beq.w	loc_1cdb0
	addi.w	#$30,d0
	bra.w	loc_1cdb4

loc_1cda8:
	move.w	#$4a,d0
	bra.w	loc_1cdb4

loc_1cdb0:
	move.w	#$43,d0

loc_1cdb4:
	jsr	print_char
	move.w	#$4,d6

loc_1cdbe:
	move.w	(a2)+,print_x
	subi.w	#$18,print_x
	move.w	(a3)+,d0
	jsr	print_number
	dbra	d6,loc_1cdbe
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Toggles the cursor if it is showing: call before and after changing the name
name_cursor_if_shown:
	tst.w	name_cursor_shown
	bne.w	name_cursor_toggle
	rts

; draws the asterisk with XOR: once shows it, twice removes it
name_cursor_toggle:
	move.w	#$2a,d0
	jsr	print_char
	subi.w	#$6,print_x
	rts

; Takes the last letter off the name of row D7 and redraws it
name_backspace:
	jsr	league_name_draw(pc)
	jsr	name_cursor_if_shown(pc)
	lea.l	league_names,a4
	move.w	d7,d0
	mulu.w	#$10,d0
	adda.l	d0,a4
	move.w	#$ffff,d1

loc_1ce18:
	addq.w	#$1,d1
	tst.b	(a4)+
	bne.s	loc_1ce18
	tst.w	d1
	ble.w	loc_1ce28
	subq.l	#$2,a4
	clr.b	(a4)

loc_1ce28:
	jsr	league_name_draw(pc)
	jsr	name_cursor_if_shown(pc)
	rts

; Adds letter D2 to the name of row D7, up to 15, and redraws it
name_add_char:
	jsr	league_name_draw(pc)
	jsr	name_cursor_if_shown(pc)
	lea.l	league_names,a4
	move.w	d7,d0
	mulu.w	#$10,d0
	adda.l	d0,a4
	move.w	#$ffff,d1

loc_1ce4c:
	addq.w	#$1,d1
	tst.b	(a4)+
	bne.s	loc_1ce4c
	cmpi.w	#$f,d1
	bge.w	loc_1ce5e
	clr.b	(a4)
	move.b	d2,-(a4)

loc_1ce5e:
	jsr	league_name_draw(pc)
	jsr	name_cursor_if_shown(pc)
	rts

; Edits the team at position D7: type a name, F1 changes computer/person. Return or FIRE ends
league_edit_team:
	movem.l	d0-d7/a0-a6,-(a7)
	jsr	hook_empty_1
	lea.l	league_table,a3
	move.w	#$0,d6

loc_1ce7c:
	cmp.w	lr_position(a3),d7
	beq.w	loc_1ce8e
	addq.w	#$1,d6
	adda.l	#$10,a3
	bra.s	loc_1ce7c

loc_1ce8e:
	move.w	d6,d7
	jsr	league_name_draw(pc)
	jsr	league_name_draw(pc)
	move.w	#$1,input_held
	move.w	#$1,name_cursor_shown
	jsr	name_cursor_toggle(pc)
	move.w	#$19,d6

; Once a frame: blinks the cursor every 26 frames, reads FIRE and the keyboard
name_edit_loop:
	subi.w	#$1,d6
	bpl.w	loc_1cec8
	jsr	name_cursor_toggle(pc)
	eori.w	#$1,name_cursor_shown
	move.w	#$19,d6

loc_1cec8:
	jsr	wait_vblank
	jsr	joystick_read
	lea.l	joystick1,a3
	tst.w	js_fire(a3)
	bpl.w	loc_1cef0
	tst.w	input_held
	beq.w	name_edit_done
	bra.w	loc_1cef6

loc_1cef0:
	clr.w	input_held

loc_1cef6:
	jsr	key_poll
	tst.w	d0
	bmi.s	name_edit_loop
	jsr	key_to_ascii
	cmpi.w	#$80,d0
	bne.w	loc_1cf58
	move.w	print_x,-(a7)
	move.w	print_y,-(a7)
	jsr	league_row_draw(pc)
	lea.l	league_table,a4
	move.w	d7,d0
	mulu.w	#$10,d0
	adda.l	d0,a4
	tst.w	lr_who(a4)
	beq.w	loc_1cf3e
	move.w	#$0,lr_who(a4)
	bra.w	loc_1cf44

loc_1cf3e:
	move.w	#$3,lr_who(a4)

loc_1cf44:
	jsr	league_row_draw(pc)
	move.w	(a7)+,print_y
	move.w	(a7)+,print_x
	bra.w	name_edit_loop

loc_1cf58:
	cmpi.w	#$2d,d0
	beq.w	loc_1cfac
	cmpi.w	#$20,d0
	beq.w	loc_1cfac
	cmpi.w	#$30,d0
	blt.w	loc_1cf78
	cmpi.w	#$39,d0
	ble.w	loc_1cfac

loc_1cf78:
	cmpi.w	#$d,d0
	beq.w	name_edit_done
	cmpi.w	#$7f,d0
	beq.w	loc_1cf90
	cmpi.w	#$8,d0
	bne.w	loc_1cf98

loc_1cf90:
	jsr	name_backspace(pc)
	bra.w	name_edit_loop

loc_1cf98:
	andi.w	#$5f,d0
	cmpi.w	#$41,d0
	blt.w	name_edit_loop
	cmpi.w	#$5a,d0
	bgt.w	name_edit_loop

loc_1cfac:
	move.w	d0,d2
	jsr	name_add_char(pc)
	bra.w	name_edit_loop

; Removes the cursor
name_edit_done:
	jsr	name_cursor_if_shown(pc)
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Draws all 8 rows and the league level: L1 to L3
league_table_draw:
	move.w	#$48,print_y
	move.w	#$e,print_x
	move.w	#$56,print_style
	move.w	#$4c,d0
	jsr	print_char
	move.w	league_level,d0
	addi.w	#$31,d0
	jsr	print_char
	move.w	#$7,d7

loc_1cff6:
	jsr	league_row_draw(pc)
	dbra	d7,loc_1cff6
	rts

; new: league level, +40, 0 or -40 on the speed of all 22
league_level_change_speed:
	move.w	league_level,d0
	lsl.w	#$1,d0
	lea.l	league_level_speeds,a2
	lea.l	gb_team_a(a6),a3
	movea.l	tm_players(a3),a3
	move.w	#$15,d2

loc_1d01a:
	move.w	(a2,d0.w),d1
	add.w	d1,pl_skill_speed(a3)
	adda.l	#$172,a3
	dbra	d2,loc_1d01a
	rts

loc_1d02e:
	move.w	d0,league_level
	move.w	d1,league_ball_control

; clears the table and shuffles the starting order; the order decides the fixtures and settles ties
menu_league:
	move.w	#$0,d7

loc_1d03e:
	move.w	d7,d5
	mulu.w	#$10,d5
	lea.l	league_table,a2
	adda.l	d5,a2
	adda.l	#$2,a2
	move.w	#$4,d6

loc_1d056:
	clr.w	(a2)+
	dbra	d6,loc_1d056
	move.w	d7,(a2)+
	addq.w	#$1,d7
	cmpi.w	#$8,d7
	bne.s	loc_1d03e
	lea.l	league_table,a2
	move.w	#$c8,d7

loc_1d070:
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$8,d0
	swap	d0
	jsr	random
	move.w	rnd_seed,d1
	andi.l	#$ffff,d1
	divu.w	#$8,d1
	swap	d1
	mulu.w	#$10,d0
	mulu.w	#$10,d1
	move.w	lr_position(a2,d0.w),d2
	move.w	lr_position(a2,d1.w),lr_position(a2,d0.w)
	move.w	d2,lr_position(a2,d1.w)
	move.w	d2,lr_order(a2,d1.w)
	move.w	lr_position(a2,d0.w),lr_order(a2,d0.w)
	dbra	d7,loc_1d070
	clr.w	league_match

; Loads and draws the league screen, before the first match
league_screen:
	lea.l	file_mainleague,a2
	jsr	load_menu_picture
	lea.l	files_topleague,a3
	move.w	#$e,d0
	mulu.w	language,d0
	beq.w	loc_1d106
	subi.l	#$e,d0
	adda.l	d0,a3
	move.w	#$0,d0
	move.w	#$23,d1
	move.l	#$1e00,d3
	jsr	draw_league_strip

loc_1d106:
	jsr	league_table_draw(pc)

; Modify, load, or done
league_buttons:
	lea.l	files_lmenu1,a3
	move.w	#$b,d0
	mulu.w	language,d0
	adda.l	d0,a3
	move.w	#$0,d0
	move.w	#$d6,d1
	move.l	#$dc0,d3
	jsr	draw_league_strip
	jsr	fade_to_palette
	lea.l	buttons_league,a2
	jsr	button_select
	cmpi.w	#$2,d6
	beq.w	league_next_match
	cmpi.w	#$1,d6
	bne.w	loc_1d15c
	jsr	league_load
	bra.w	league_screen

loc_1d15c:
	jsr	league_modify
	bra.s	league_buttons

; Returns in D2 the row whose starting order is D1
league_find_team:
	lea.l	league_table,a3
	move.w	#$7,d2

loc_1d16e:
	move.w	d2,d3
	mulu.w	#$10,d3
	cmp.w	lr_order(a3,d3.w),d1
	dbeq	d2,loc_1d16e
	rts

; Draws or removes a box round team D1 in the table
league_mark_team:
	lea.l	league_table,a3
	mulu.w	#$10,d1
	adda.l	d1,a3
	move.w	lr_position(a3),d1
	mulu.w	#$10,d1
	addi.w	#$55,d1
	move.w	#$15,d0
	move.w	#$7,d2
	move.w	#$96,d3
	move.w	#$d,d4
	jsr	box_draw_xor
	rts

; Works out the positions: points, then played, won, lost, starting order
league_sort:
	move.w	#$7,d7

loc_1d1b2:
	move.w	#$7,d6
	clr.w	d5

loc_1d1b8:
	lea.l	league_table,a3
	move.w	d6,d0
	mulu.w	#$10,d0
	movea.l	a3,a4
	adda.l	d0,a3
	move.w	d7,d0
	mulu.w	#$10,d0
	adda.l	d0,a4
	cmp.w	d6,d7
	beq.w	loc_1d230
	move.w	lr_points(a4),d0
	cmp.w	lr_points(a3),d0
	bgt.w	loc_1d230
	blt.w	loc_1d22c
	move.w	lr_played(a4),d0
	cmp.w	lr_played(a3),d0
	bgt.w	loc_1d230
	blt.w	loc_1d22c
	move.w	lr_won(a4),d0
	cmp.w	lr_won(a3),d0
	bgt.w	loc_1d230
	blt.w	loc_1d22c
	move.w	lr_lost(a4),d0
	cmp.w	lr_lost(a3),d0
	blt.w	loc_1d230
	bgt.w	loc_1d22c
	move.w	lr_order(a4),d0
	cmp.w	lr_order(a3),d0
	blt.w	loc_1d230
	bgt.w	loc_1d22c
	jmp	front_end_stop

loc_1d22c:
	addi.w	#$1,d5

loc_1d230:
	dbra	d6,loc_1d1b8
	move.w	d5,lr_position(a4)
	dbra	d7,loc_1d1b2
	rts

; Gives the joysticks for this match: one person uses joystick 1; two people, 1 at home and 2 away
league_who_plays:
	clr.l	gb_joystick_a(a6)
	clr.l	gb_joystick_b(a6)
	lea.l	league_table,a3
	move.w	#$7,d0

loc_1d250:
	tst.w	lr_who(a3)
	beq.w	loc_1d25e
	move.w	#$3,lr_who(a3)

loc_1d25e:
	adda.l	#$10,a3
	dbra	d0,loc_1d250
	lea.l	league_table,a3
	movea.l	a3,a4
	move.w	home_row,d0
	mulu.w	#$10,d0
	adda.l	d0,a3
	move.w	away_row,d0
	mulu.w	#$10,d0
	adda.l	d0,a4
	tst.w	lr_who(a3)
	beq.w	loc_1d2c8
	lea.l	joystick1,a2
	move.l	a2,gb_joystick_a(a6)
	move.w	home_row,d7
	move.w	#$1,lr_who(a3)
	tst.w	lr_who(a4)
	beq.w	loc_1d2e6
	lea.l	joystick2,a2
	move.l	a2,gb_joystick_b(a6)
	move.w	away_row,d7
	move.w	#$2,lr_who(a4)
	bra.w	loc_1d2e6

loc_1d2c8:
	tst.w	lr_who(a4)
	beq.w	loc_1d2e6
	lea.l	joystick1,a2
	move.l	a2,gb_joystick_b(a6)
	move.w	away_row,d7
	move.w	#$1,lr_who(a4)

loc_1d2e6:
	rts

; Shows the table with the two teams of the next match marked, and three buttons: play, save, leave
league_next_match:
	lea.l	file_mainleague,a2
	jsr	load_menu_picture
	lea.l	files_lmenu3,a3
	move.w	#$b,d0
	mulu.w	language,d0
	adda.l	d0,a3
	move.w	#$0,d0
	move.w	#$d6,d1
	move.l	#$dc0,d3
	jsr	draw_league_strip
	move.w	league_match,d0
	lea.l	fixtures,a2
	lsl.w	#$2,d0
	move.w	(a2,d0.w),d1
	jsr	league_find_team(pc)
	move.w	d2,home_row
	move.w	$2(a2,d0.w),d1
	jsr	league_find_team(pc)
	move.w	d2,away_row
	jsr	league_who_plays(pc)
	jsr	league_table_draw(pc)
	jsr	fade_to_palette
	move.w	home_row,d1
	jsr	league_mark_team(pc)
	move.w	away_row,d1
	jsr	league_mark_team(pc)
	lea.l	buttons_match,a2
	jsr	button_select
	cmpi.w	#$2,d6
	beq.w	league_leave
	cmpi.w	#$1,d6
	bne.w	league_play_match
	jsr	league_save
	tst.w	d0
	bmi.w	league_next_match
	rts

; Colours, wind, surface at random, skills, level and names, then play_match; two computer teams go to match_simulate. Adds the result to the table
league_play_match:
	lea.l	league_colours,a2
	move.w	home_row,d0
	lsl.w	#$1,d0
	move.w	(a2,d0.w),gb_colour_a(a6)
	move.w	away_row,d0
	lsl.w	#$1,d0
	move.w	(a2,d0.w),gb_colour_b(a6)
	move.w	#$c8,d3
	jsr	match_random_wind
	movea.l	gb_team_a(a6),a5
	move.w	home_row,d0
	jsr	team_make_stats
	movea.l	gb_team_b(a6),a5
	move.w	away_row,d0
	jsr	team_make_stats
	lea.l	league_names,a3
	move.w	home_row,d0
	mulu.w	#$10,d0
	adda.l	d0,a3
	move.l	a3,name_a
	lea.l	league_names,a3
	move.w	away_row,d0
	mulu.w	#$10,d0
	adda.l	d0,a3
	move.l	a3,name_b
	move.w	#$1,league_match_flag
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$5,d0
	swap	d0
	move.w	d0,gb_surface(a6)
	move.w	league_ball_control,gb_ball_control(a6)
	jsr	league_level_change_speed(pc)
	jsr	play_match
	move.w	home_row,d0
	mulu.w	#$10,d0
	lea.l	league_table,a3
	adda.l	d0,a3
	move.w	away_row,d0
	mulu.w	#$10,d0
	lea.l	league_table,a4
	adda.l	d0,a4
	addi.w	#$1,lr_played(a3)
	addi.w	#$1,lr_played(a4)
	move.w	gb_score_a(a6),d0
	cmp.w	gb_score_b(a6),d0
	beq.w	loc_1d4ae
	blt.w	loc_1d498
	addi.w	#$1,lr_won(a3)
	addi.w	#$1,lr_lost(a4)
	addi.w	#$3,lr_points(a3)
	bra.w	league_match_done

loc_1d498:
	addi.w	#$1,lr_won(a4)
	addi.w	#$1,lr_lost(a3)
	addi.w	#$3,lr_points(a4)
	bra.w	league_match_done

loc_1d4ae:
	addi.w	#$1,lr_drawn(a3)
	addi.w	#$1,lr_drawn(a4)
	addi.w	#$1,lr_points(a3)
	addi.w	#$1,lr_points(a4)

; Sorts the table and goes to the next match, or shows the final table after 56
league_match_done:
	jsr	league_sort(pc)
	addi.w	#$1,league_match
	move.w	league_match,d0
	andi.w	#$3,d0
	bne.w	loc_1d4e0

loc_1d4e0:
	cmpi.w	#$38,league_match
	blt.w	league_next_match
	lea.l	file_mainleague,a2
	jsr	load_menu_picture
	jsr	league_table_draw(pc)
	jsr	fade_to_palette
	jsr	key_wait

; Back to the main menu
league_leave:
	rts

; buffers for league files: the menu picture's scratch memory, past the picture
league_disk_init:
	movea.l	menu_memory,a0
	adda.l	#$a000,a0
	move.l	a0,sector_buffer
	adda.l	#$200,a0
	move.l	a0,track_buffer
	rts

; A league is an AmigaDOS file, NAME.LGX: $FADEBADE, name (16 bytes), league (262 bytes: Extra Time also keeps the league level and ball control), as the original wrote to
; raw sectors. On the game's own disk they go in the drawer LEAGUES, on any other disk in the root
; not .LGE, because Kick Off's leagues are 4 bytes shorter
LEAGUE_FILE	equ	4+16+262

; checks the disk in the drive, and chooses the drawer for it. Error in D0, with the flags set for it
league_drawer:
	movem.l	d1/a0-a1,-(a7)
	movea.l	sector_buffer,a0
	jsr	check_disk
	bne.s	.done
	jsr	program_disk
	seq	on_program_disk
	lea	root_drawer,a0
	bne.s	.copy
	lea	leagues_drawer,a0
.copy:
	lea	league_path,a1
.next:
	move.b	(a0)+,(a1)+
	bne.s	.next
	subq.l	#1,a1
	move.l	a1,league_path_end
	moveq	#0,d0
.done:
	movem.l	(a7)+,d1/a0-a1
	tst.l	d0
	rts

; A4 = name. Returns A0 = path of its file
league_file:
	movem.l	a1/a4,-(a7)
	movea.l	league_path_end,a1
	cmpi.b	#'/',-1(a1)
	beq.s	.name
	cmpi.b	#':',-1(a1)
	beq.s	.name
	move.b	#'/',(a1)+
.name:
	move.b	(a4)+,(a1)+
	bne.s	.name
	subq.l	#1,a1
	lea	league_suffix,a0
.suffix:
	move.b	(a0)+,(a1)+
	bne.s	.suffix
	lea	league_path,a0
	movem.l	(a7)+,a1/a4
	rts

; Not 0 = the disk in the drive is the game's own
on_program_disk:
	dc.b	0
; On any other disk they are in the root
root_drawer:
	dc.b	'DF0:',0
; On the game's own disk the leagues are in a drawer
leagues_drawer:
	dc.b	'DF0:LEAGUES',0
; Every league file ends with this
league_suffix:
	dc.b	'.LGX',0
; Drawer, name and suffix are put together here
league_path:
	dcb.b	40,0
	even
; Where the drawer ends and the name goes
league_path_end:
	dc.l	0

; lists the leagues on the disk, at most 20. Their number goes in D7 and league_file_count. D0 = error
league_list_files:
	moveq	#0,d6
	moveq	#0,d7
	jsr	league_drawer(pc)
	bne.w	.done
	lea	league_path,a0
	movea.l	track_buffer,a1
	moveq	#DOS_DIRECTORY,d0
	jsr	dos_call
	jsr	dos_motor_off
	tst.l	dos_error
	bne.w	.done
	movea.l	track_buffer,a2			; 32 bytes each: type, length of name, name
	lea.l	league_file_names,a3
	move.l	dos_length,d5
	bra.s	.next
.entry:
	tst.b	(a2)				; 2 = drawer, -3 = file
	bpl.s	.skip
	moveq	#0,d0
	move.b	1(a2),d0
	subq.w	#4,d0				; without .LGX
	ble.s	.skip
	cmpi.w	#15,d0				; longer than the game can type
	bgt.s	.skip
	lea	2(a2,d0.w),a0
	lea	league_suffix,a1
	moveq	#3,d1
.suffix:
	move.b	(a0)+,d2
	move.b	(a1)+,d3
	eor.b	d2,d3
	andi.b	#$df,d3
	bne.s	.skip
	dbra	d1,.suffix
	lea	2(a2),a0
	movea.l	a3,a1
	subq.w	#1,d0
.name:
	move.b	(a0)+,(a1)+
	dbra	d0,.name
	clr.b	(a1)
	move.w	#$f,print_style
	jsr	league_file_draw
	lea	16(a3),a3
	addq.l	#1,d6
	addq.w	#1,d7
	cmpi.w	#$14,d7
	beq.s	.listed
.skip:
	lea	32(a2),a2
.next:
	subq.l	#1,d5
	bpl.s	.entry
.listed:
	moveq	#0,d0
.done:
	move.w	d7,league_file_count
	tst.l	d0
	rts

; Compares the names at A3 and A4. Z set = the same
names_equal:
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	#$f,d2

loc_1d6b4:
	move.b	(a4)+,d0
	cmp.b	(a3)+,d0
	bne.w	loc_1d6ca
	tst.w	d0
	beq.w	loc_1d6ca
	dbra	d2,loc_1d6b4
	move.w	#$0,d0

loc_1d6ca:
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; D0 = number of the league with the name at A4, or -1
league_find_file:
	move.w	#$0,d0
	lea.l	league_file_names,a3

loc_1d6da:
	jsr	names_equal(pc)
	beq.w	loc_1d6f6
	addq.w	#$1,d0
	adda.l	#$10,a3
	cmp.w	league_file_count,d0
	blt.s	loc_1d6da
	move.w	#$ffff,d0

loc_1d6f6:
	rts

; Prints (XOR) league name D6 in the list
league_file_draw:
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	d6,d5
	mulu.w	#$a,d5
	addi.w	#$1e,d5
	move.w	#$5,print_x
	move.w	d5,print_y
	move.w	d6,d5
	mulu.w	#$10,d5
	lea.l	league_file_names,a4
	adda.l	d5,a4
	jsr	print_string
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Prints (XOR) the name typed so far
file_name_draw:
	lea.l	league_file_name,a4
	move.w	#$b4,print_x
	move.w	#$3c,print_y
	lea.l	league_file_name,a4
	jsr	print_string
	rts

; Type a name, or choose one with the stick and FIRE. Returns A4 = name; an empty one means stop
file_name_input:
	move.w	#$ffff,file_chosen
	move.w	#$e,print_style
	move.w	#$b4,print_x
	move.w	#$3e,print_y
	lea.l	file_name_underline,a4
	jsr	print_string
	bra.w	loc_1d792

; The line to type on
file_name_underline:
	dc.b	'_______________',0

loc_1d792:
	move.w	#$66,print_x
	move.w	#$2d,print_y
	movea.l	#$31,a4
	jsr	get_text
	jsr	print_string
	move.w	#$d,print_style
	jsr	file_name_draw(pc)
	move.w	#$0,d6
	move.w	#$2,print_style
	jsr	league_file_draw(pc)
	move.w	#$ffff,input_held

; Loop: stick, FIRE, then keyboard
file_input_loop:
	jsr	joystick_read
	lea.l	joystick1,a3
	move.w	(a3),d5
	cmp.w	input_held,d5
	beq.w	loc_1d838
	move.w	d5,input_held
	cmpi.w	#$0,d5
	beq.w	loc_1d806
	cmpi.w	#$4,d5
	bne.w	loc_1d888

loc_1d806:
	lsr.w	#$1,d5
	subi.w	#$1,d5
	move.w	#$2,print_style
	jsr	league_file_draw(pc)
	add.w	d5,d6
	bpl.w	loc_1d822
	move.w	#$0,d6

loc_1d822:
	cmp.w	d7,d6
	blt.w	loc_1d82c
	move.w	d7,d6
	subq.w	#$1,d6

loc_1d82c:
	move.w	#$2,print_style
	jsr	league_file_draw(pc)

loc_1d838:
	jsr	joystick_read
	tst.w	js_fire(a3)
	bpl.w	loc_1d888
	move.w	#$d,print_style
	jsr	file_name_draw(pc)
	lea.l	league_file_name,a5
	move.w	d6,d5
	move.w	d6,file_chosen
	mulu.w	#$10,d5
	lea.l	league_file_names,a4
	adda.l	d5,a4

loc_1d86c:
	move.b	(a4)+,(a5)+
	bne.s	loc_1d86c
	move.w	#$d,print_style
	jsr	file_name_draw(pc)

loc_1d87c:
	jsr	joystick_read
	tst.w	js_fire(a3)
	bmi.s	loc_1d87c

loc_1d888:
	jsr	key_poll
	tst.w	d0
	bmi.w	file_input_loop
	jsr	key_to_ascii
	cmpi.w	#$d,d0
	beq.w	file_input_done
	cmpi.w	#$2e,d0
	beq.w	loc_1d918
	cmpi.w	#$20,d0
	beq.w	loc_1d918
	cmpi.w	#$30,d0
	blt.w	loc_1d8c2
	cmpi.w	#$39,d0
	ble.w	loc_1d918

loc_1d8c2:
	cmpi.w	#$7f,d0
	beq.w	loc_1d8d2
	cmpi.w	#$8,d0
	bne.w	loc_1d904

loc_1d8d2:
	move.w	#$d,print_style
	jsr	file_name_draw(pc)
	lea.l	league_file_name,a4
	tst.b	(a4)
	beq.w	loc_1d8f4

loc_1d8ea:
	tst.b	(a4)+
	bne.s	loc_1d8ea
	subq.w	#$2,a4
	move.b	#$0,(a4)

loc_1d8f4:
	move.w	#$d,print_style
	jsr	file_name_draw(pc)
	bra.w	file_input_loop

loc_1d904:
	andi.w	#$5f,d0
	cmpi.w	#$41,d0
	blt.w	file_input_loop
	cmpi.w	#$5a,d0
	bgt.w	file_input_loop

loc_1d918:
	move.w	#$d,print_style
	jsr	file_name_draw(pc)
	move.w	#$ffff,d5
	lea.l	league_file_name,a4

loc_1d92e:
	addq.w	#$1,d5
	tst.b	(a4)+
	bne.s	loc_1d92e
	cmpi.w	#$f,d5
	bge.w	loc_1d944
	move.b	d0,-(a4)
	move.b	#$0,$1(a4)

loc_1d944:
	move.w	#$d,print_style
	jsr	file_name_draw(pc)
	bra.w	file_input_loop

; Returns A4 = league_file_name
file_input_done:
	lea.l	league_file_name,a4
	rts

; Prints INSERT DATA DISK, or removes it (XOR)
text_insert_data_disk:
	move.w	#$54,print_x
	move.w	#$a0,print_y
	move.w	#$d,print_style
	movea.l	#$2e,a4
	jsr	get_text
	jsr	print_middle(pc)
	move.w	#$48,print_x
	move.w	#$b0,print_y
	move.w	#$d,print_style
	movea.l	#$30,a4
	jsr	get_text
	jsr	print_middle(pc)
	rts

; Prints INSERT PROGRAM DISK, or removes it (XOR)
text_insert_program_disk:
	move.w	#$48,print_x
	move.w	#$a0,print_y
	move.w	#$d,print_style
	movea.l	#$2f,a4
	jsr	get_text
	jsr	print_middle(pc)
	move.w	#$48,print_x
	move.w	#$b0,print_y
	move.w	#$d,print_style
	movea.l	#$30,a4
	jsr	get_text
	jsr	print_middle(pc)
	rts

; asks for the data disk. Any AmigaDOS disk will do, the game's own included
ask_data_disk:
	jsr	hook_empty_1
	jsr	text_insert_data_disk(pc)
	jsr	wait_fire
	jsr	text_insert_data_disk(pc)
	rts

; asks for the game's disk back, if it was taken out and the game still needs it
ask_program_disk:
	tst.l	league_pack
	bne.s	.done
	tst.b	on_program_disk
	bne.s	.done
.ask:
	jsr	hook_empty_1
	jsr	text_insert_program_disk(pc)
	jsr	wait_fire
	jsr	text_insert_program_disk(pc)
	movea.l	sector_buffer,a0
	jsr	program_disk
	bne.s	.ask
.done:
	rts

; Clears 40 KB of menu_memory: a black screen
menu_screen_clear:
	move.l	#$27ff,d0
	movea.l	menu_memory,a0

loc_1da6c:
	clr.l	(a0)+
	dbra	d0,loc_1da6c
	rts

; The LOAD LEAGUE screen. D0 = 0 if a league was loaded, else -1
league_load:
	jsr	menu_screen_clear(pc)
	move.w	#$78,print_x
	move.w	#$0,print_y
	move.w	#$d,print_style
	movea.l	#$2c,a4
	jsr	get_text
	jsr	print_middle(pc)
	jsr	ask_data_disk(pc)
	jsr	league_list_files(pc)
	bne.w	loc_1dbbe
	tst.w	league_file_count
	beq.w	loc_1dbbe
	jsr	file_name_input(pc)
	tst.b	(a4)
	beq.w	loc_1dbbe
	jsr	league_file(pc)
	movea.l	sector_buffer,a1
	moveq	#DOS_LOAD,d0
	jsr	dos_call
	jsr	dos_motor_off
	tst.l	dos_error
	bne.w	loc_1dbbe
	cmpi.l	#LEAGUE_FILE,dos_length
	bne.w	loc_1dbbe
	movea.l	sector_buffer,a0
	cmpi.l	#$fadebade,(a0)
	bne.w	loc_1dbbe
	adda.l	#$14,a0
	move.w	#$105,d0
	lea.l	league_table,a1

loc_1dafa:
	move.b	(a0)+,(a1)+
	dbra	d0,loc_1dafa
	jsr	ask_program_disk(pc)
	move.w	#$0,d0
	rts

; The SAVE LEAGUE screen. Overwrites a league with the same name, else adds one. D0 = 0 or -1
league_save:
	jsr	menu_screen_clear(pc)
	move.w	#$78,print_x
	move.w	#$0,print_y
	move.w	#$d,print_style
	movea.l	#$2d,a4
	jsr	get_text
	jsr	print_middle(pc)
	jsr	ask_data_disk(pc)
	jsr	league_list_files(pc)
	bne.w	loc_1dc08
	jsr	file_name_input(pc)
	tst.b	(a4)
	beq.w	loc_1dc08
	jsr	league_find_file(pc)
	tst.w	d0
	bge.s	.save				; replaces the old one
	cmpi.w	#$14,league_file_count
	bge.w	loc_1dc08
.save:
	lea.l	league_file_name,a3
	movea.l	sector_buffer,a0
	move.l	#$fadebade,(a0)+
	move.w	#$f,d0

loc_1db94:
	move.b	(a3)+,(a0)+
	dbra	d0,loc_1db94
	move.w	#$105,d0
	lea.l	league_table,a1

loc_1dba4:
	move.b	(a1)+,(a0)+
	dbra	d0,loc_1dba4
	lea.l	league_file_name,a4
	jsr	league_file(pc)
	movea.l	sector_buffer,a1
	move.l	#LEAGUE_FILE,d1
	moveq	#DOS_SAVE,d0
	jsr	dos_call
	jsr	dos_motor_off
	tst.l	dos_error
	bne.w	loc_1dc08
	jsr	ask_program_disk(pc)
	move.w	#$0,d0
	rts

loc_1dbbe:
	move.w	#$78,print_x
	move.w	#$5a,print_y
	move.w	#$d,print_style
	lea.l	msg_load_failed,a4
	jsr	print_string
	bra.w	loc_1dbf4

; Not translated
msg_load_failed:
	dc.b	'LOAD FAILED.',0
	dc.b	$00

loc_1dbf4:
	jsr	disk_reason(pc)
	move.w	#$64,d2
	jsr	wait_frames
	jsr	ask_program_disk(pc)
	move.w	#$ffff,d0
	rts

loc_1dc08:
	move.w	#$78,print_x
	move.w	#$5a,print_y
	move.w	#$d,print_style
	lea.l	msg_save_failed,a4
	jsr	print_string
	bra.w	loc_1dc3e

; Not translated
msg_save_failed:
	dc.b	'SAVE FAILED.',0
	dc.b	$00

loc_1dc3e:
	jsr	disk_reason(pc)
	move.w	#$64,d2
	jsr	wait_frames
	jsr	ask_program_disk(pc)
	move.w	#$ffff,d0
	rts

; prints why the last disk operation failed, if there is something the player can do about it
disk_reason:
	move.l	dos_error,d0
	lea	disk_reasons,a0
.find:
	move.w	(a0)+,d1
	beq.s	.none
	movea.l	(a0)+,a4
	cmp.w	d0,d1
	bne.s	.find
	move.w	#$78,print_x
	move.w	#$66,print_y
	jsr	print_string
.none:
	rts

; Error number of DOSIO, then its text, for LOAD FAILED and SAVE FAILED
disk_reasons:
	dc.w	28
	dc.l	reason_protected
	dc.w	29
	dc.l	reason_no_disk
	dc.w	221
	dc.l	reason_full
	dc.w	ERROR_NOT_DOS
	dc.l	reason_not_dos
	dc.w	ERROR_NOT_OFS
	dc.l	reason_not_ofs
	dc.w	0
; Not translated
reason_protected:
	dc.b	'DISK IS WRITE PROTECTED.',0
; As above
reason_no_disk:
	dc.b	'NO DISK IN DRIVE.',0
; As above
reason_full:
	dc.b	'DISK IS FULL.',0
; As above
reason_not_dos:
	dc.b	'NOT AN AMIGADOS DISK.',0
; As above
reason_not_ofs:
	dc.b	'NEEDS AN OFS DISK. THIS IS FFS.',0
	even

; The MODIFY buttons: choose a team to edit, or leave
league_modify:
	lea.l	files_lmenu2,a3
	move.w	#$b,d0
	mulu.w	language,d0
	adda.l	d0,a3
	move.w	#$0,d0
	move.l	#$dc0,d3
	move.w	#$d6,d1
	jsr	draw_league_strip
	move.w	#$0,d6

loc_1dc7c:
	jsr	joystick_read
	lea.l	joystick1,a3
	tst.w	js_fire(a3)
	bmi.s	loc_1dc7c
	lea.l	buttons_modify,a2
	jsr	button_select_from
	cmpi.w	#$8,d6
	beq.w	loc_1dcbe
	move.w	#$13,d0
	move.w	#$99,d3
	jsr	box_draw_xor
	move.w	d6,d7
	jsr	league_edit_team(pc)
	jsr	box_draw_xor
	bra.s	loc_1dc7c

loc_1dcbe:
	rts
