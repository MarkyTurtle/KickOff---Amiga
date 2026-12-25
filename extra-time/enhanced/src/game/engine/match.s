; match.s - engine entry points and the 50 Hz match loop

; Keeps the stack pointer for fatal_exit
save_exit_sp:
	move.l	a7,exit_stack_pointer
	addi.l	#$4,exit_stack_pointer
	move.w	#$3f,tiring_mask
	rts
	dc.w	$4e75

; A5 of team A0 has touched the ball: sets last_team, other_team and last_player, which decide throw-ins, corners and goals. In practice there is no last team
note_ball_owner:
	move.l	a0,last_team
	move.l	a1,other_team
	tst.w	practice_mode
	beq.w	loc_1dcfe
	move.l	a0,other_team
	clr.l	last_team

loc_1dcfe:
	move.l	a5,last_player
	rts

; the original returned to kload. There is nothing to return to: stop, with a red screen
fatal_exit:
	move.w	#$f00,(custom+color).l
	bra.s	fatal_exit
	dc.w	$4efa,$fffe
	dc.w	$0000

; Loads the packs, then the pitch, sounds, players, fonts and corner pictures. A5 starts at chip_heap and moves on past each thing loaded
engine_load:
	lea.l	chip_heap,a5				; everything loaded or drawn goes here, in order
	jsr	load_start_pack
	jsr	load_pitch
	jsr	loading_picture
	jsr	load_sounds
	jsr	load_player_sheets
	jsr	load_font
	jsr	load_corner_selector
	jsr	load_kept_packs				; while the title picture is up
	jsr	teams_alloc
	rts

; one whole match (or practice). Sets up display, then runs the 50 Hz loop below until match_over is set
match_run:
	move.l	panel_picture,print_screen
	jsr	display_init
	jsr	ball_reset
	jsr	teams_build
	jsr	radar_init
	jsr	aim_reset
	jsr	rules_init
	jsr	panel_init
	clr.l	last_team
	clr.l	other_team
	clr.l	last_player
	jsr	ball_draw
	jsr	panel_draw
	lea.l	ball_x,a0
	move.l	a0,camera_target
	clr.w	clock_running
	move.w	colour_b,(custom+color+10*2).l
	move.w	colour_a,(custom+color+12*2).l
	jsr	match_setup
	move.w	(custom+intenar).l,saved_intena
	move.w	#$3877,(custom+intena).l

; per-frame order: scroll, ball, radar ball, joysticks, players, rules, name panel, keyboard
match_frame:
	tst.w	match_over
	bne.w	match_leave
	jsr	camera_update
	jsr	ball_move
	jsr	radar_ball
	jsr	joystick_read
	jsr	teams_update
	jsr	rules_update
	jsr	panel_player_number
	jsr	key_poll
	tst.w	d0
	bmi.s	match_frame
	cmpi.w	#$4c,d0
	bne.w	key_q_sound
	eori.w	#$1,crowd_off
	bra.s	match_frame

; Q: sound off, on
key_q_sound:
	cmpi.w	#$6f,d0
	bne.w	key_p_pause
	eori.w	#$1,sound_off
	bra.s	match_frame

; P: stops until the next key
key_p_pause:
	cmpi.w	#$66,d0
	bne.w	key_x_radar_size
	jsr	key_wait
	bra.s	match_frame

; X: next radar size: 16, 20, 24, 8, 12
key_x_radar_size:
	cmpi.w	#$4d,d0
	bne.w	key_d_radar
	move.w	radar_x,d0
	move.w	radar_y,d1
	move.w	radar_scale,d2
	addi.w	#$4,d2
	cmpi.w	#$18,d2
	ble.w	loc_1de76
	move.w	#$8,d2

loc_1de76:
	jsr	radar_place
	bra.w	match_frame

; D: radar off, on
key_d_radar:
	cmpi.w	#$5d,d0
	bne.w	key_esc_end_half
	eori.w	#$1,radar_hidden
	beq.w	loc_1de9e
	jsr	radar_off
	bra.w	match_frame

loc_1de9e:
	jsr	radar_on
	bra.w	match_frame

; Esc: leaves the match loop, unless it is a league match
key_esc_end_half:
	cmpi.w	#$3a,d0
	bne.w	match_frame
	tst.w	league_match_flag
	bne.w	match_frame

; End of a half: clears the panel and gives the interrupts back
match_leave:
	jsr	panel_erase
	move.w	saved_intena,d0
	ori.w	#$8000,d0
	move.w	d0,(custom+intena).l
	rts
	dc.w	$0000
