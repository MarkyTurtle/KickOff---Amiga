; match.s - engine entry points and the 50 Hz match loop


save_exit_sp:
	move.l	a7,exit_stack_pointer                        	; 1d628
	addi.l	#$4,exit_stack_pointer                       	; 1d62e
	rts	                                    	; 1d638
	dc.w	$4e75                               	; 1d63a

; A5 of team A0 has touched the ball: sets last_team, other_team and last_player, which decide throw-ins, corners and goals. In practice there is no last team
note_ball_owner:
	move.l	a0,last_team                        	; 1d63c
	move.l	a1,other_team                        	; 1d642
	tst.w	practice_mode                           	; 1d648
	beq.w	loc_1d65e                           	; 1d64e
	move.l	a0,other_team                        	; 1d652
	clr.l	last_team                           	; 1d658

loc_1d65e:
	move.l	a5,last_player                        	; 1d65e
	rts	                                    	; 1d664

; the original returned to kload. There is nothing to return to: stop, with a red screen
fatal_exit:
	move.w	#$f00,(custom+color).l
	bra.s	fatal_exit
	dc.w	$4efa,$fffe                         	; 1d66e
		; load pitch, sounds, player sheets, fonts, corner selector
	dc.w	$0000                               	; 1d672

; Loads the packs, then everything for the match. A5 starts at chip_heap and moves on past each thing loaded
engine_load:
	lea.l	chip_heap,a5				; everything loaded or drawn goes here, in order
	jsr	load_start_pack
	jsr	load_pitch                          	; 1d67a
	jsr	loading_picture                           	; 1d680
	jsr	load_sounds                         	; 1d686
	jsr	load_player_sheets                  	; 1d68c
	jsr	load_font                           	; 1d692
	jsr	load_corner_selector                	; 1d698
	jsr	load_kept_packs				; while the title picture is up
	jsr	teams_alloc                           	; 1d69e
	rts	                                    	; 1d6a4

; one whole match (or practice). Sets up display, then runs the 50 Hz loop below until match_over is set
match_run:
	move.l	panel_picture,print_screen                 	; 1d6a6
	jsr	display_init                        	; 1d6b0
	jsr	ball_reset                          	; 1d6b6
	jsr	teams_build                         	; 1d6bc
	jsr	radar_init                          	; 1d6c2
	jsr	aim_reset                           	; 1d6c8
	jsr	rules_init                           	; 1d6ce
	jsr	panel_init                           	; 1d6d4
	clr.l	last_team                           	; 1d6da
	clr.l	other_team                           	; 1d6e0
	clr.l	last_player                           	; 1d6e6
	jsr	ball_draw                           	; 1d6ec
	jsr	panel_draw                           	; 1d6f2
	lea.l	ball_x,a0                           	; 1d6f8
	move.l	a0,camera_target                        	; 1d6fe
	clr.w	clock_running                           	; 1d704
	move.w	colour_b,(custom+color+10*2).l      	; 1d70a
	move.w	colour_a,(custom+color+12*2).l      	; 1d714
	jsr	match_setup                         	; 1d71e
	move.w	(custom+intenar).l,saved_intena     	; 1d724
	move.w	#$3877,(custom+intena).l            	; 1d72e

; per-frame order: scroll, ball, radar ball, joysticks, players, rules, name panel, keyboard
match_frame:
	tst.w	match_over                          	; 1d736
	bne.w	match_leave                           	; 1d73c
	jsr	camera_update                       	; 1d740
	jsr	ball_move                           	; 1d746
	jsr	radar_ball                          	; 1d74c
	jsr	joystick_read                       	; 1d752
	jsr	teams_update                        	; 1d758
	jsr	rules_update                        	; 1d75e
	jsr	panel_player_number                 	; 1d764
	jsr	key_poll                            	; 1d76a
		; keys (raw $BFEC01 >> 1): $4C=C, $6F=Q sound on/off, $66=P pause, $4D=X radar size, $5D=D radar on/off, $3A=Esc end this half
	tst.w	d0                                  	; 1d770
	bmi.s	match_frame                         	; 1d772
	cmpi.w	#$4c,d0                             	; 1d774
	bne.w	key_q_sound                           	; 1d778
	eori.w	#$1,crowd_off                       	; 1d77c
	bra.s	match_frame                         	; 1d784

; Q: sound off, on
key_q_sound:
	cmpi.w	#$6f,d0                             	; 1d786
	bne.w	key_p_pause                           	; 1d78a
	eori.w	#$1,sound_off                       	; 1d78e
	bra.s	match_frame                         	; 1d796

; P: stops until the next key
key_p_pause:
	cmpi.w	#$66,d0                             	; 1d798
	bne.w	key_x_radar_size                           	; 1d79c
	jsr	key_wait                            	; 1d7a0
	bra.s	match_frame                         	; 1d7a6

; X: next radar size: 16, 20, 24, 8, 12
key_x_radar_size:
	cmpi.w	#$4d,d0                             	; 1d7a8
	bne.w	key_d_radar                           	; 1d7ac
	move.w	radar_x,d0                        	; 1d7b0
	move.w	radar_y,d1                        	; 1d7b6
	move.w	radar_scale,d2                        	; 1d7bc
	addi.w	#$4,d2                              	; 1d7c2
	cmpi.w	#$18,d2                             	; 1d7c6
	ble.w	loc_1d7d2                           	; 1d7ca
	move.w	#$8,d2                              	; 1d7ce

loc_1d7d2:
	jsr	radar_place                         	; 1d7d2
	bra.w	match_frame                         	; 1d7d8

; D: radar off, on
key_d_radar:
	cmpi.w	#$5d,d0                             	; 1d7dc
	bne.w	key_esc_end_half                           	; 1d7e0
	eori.w	#$1,radar_hidden                       	; 1d7e4
	beq.w	loc_1d7fa                           	; 1d7ec
	jsr	radar_off                           	; 1d7f0
	bra.w	match_frame                         	; 1d7f6

loc_1d7fa:
	jsr	radar_on                           	; 1d7fa
	bra.w	match_frame                         	; 1d800

; Esc: leaves the match loop, unless it is a league match
key_esc_end_half:
	cmpi.w	#$3a,d0                             	; 1d804
	bne.w	match_frame                         	; 1d808
	tst.w	league_match_flag                           	; 1d80c
	bne.w	match_frame                         	; 1d812

; End of a half: clears the panel and gives the interrupts back
match_leave:
	jsr	panel_erase                           	; 1d816
	move.w	saved_intena,d0                        	; 1d81c
	ori.w	#$8000,d0                           	; 1d822
	move.w	d0,(custom+intena).l                	; 1d826
	rts	                                    	; 1d82c
	dc.w	$0000                               	; 1d82e
