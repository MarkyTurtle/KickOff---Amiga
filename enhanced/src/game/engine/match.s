; match.s - engine entry points and the 50 Hz match loop


save_exit_sp:
	move.l	a7,dat_2b32c                        	; 1d628
	addi.l	#$4,dat_2b32c                       	; 1d62e
	rts	                                    	; 1d638
	dc.w	$4e75                               	; 1d63a

note_ball_owner:
	move.l	a0,dat_28de6                        	; 1d63c
	move.l	a1,dat_28dea                        	; 1d642
	tst.w	dat_28d4c                           	; 1d648
	beq.w	loc_1d65e                           	; 1d64e
	move.l	a0,dat_28dea                        	; 1d652
	clr.l	dat_28de6                           	; 1d658

loc_1d65e:
	move.l	a5,dat_28dee                        	; 1d65e
	rts	                                    	; 1d664

; the original returned to kload. There is nothing to return to: stop, with a red screen
fatal_exit:
	move.w	#$f00,$dff180.l
	bra.s	fatal_exit
	dc.w	$4efa,$fffe                         	; 1d66e
		; load pitch, sounds, player sheets, fonts, corner selector
	dc.w	$0000                               	; 1d672

engine_load:
	lea.l	chip_heap,a5				; everything loaded or drawn goes here, in order
	jsr	load_start_pack
	jsr	load_pitch                          	; 1d67a
	jsr	sub_1b8a6                           	; 1d680
	jsr	load_sounds                         	; 1d686
	jsr	load_player_sheets                  	; 1d68c
	jsr	load_font                           	; 1d692
	jsr	load_corner_selector                	; 1d698
	jsr	load_kept_packs				; while the title picture is up
	jsr	sub_1f74e                           	; 1d69e
	rts	                                    	; 1d6a4

; one whole match (or practice). Sets up display, then runs the 50 Hz loop below until match_over is set
match_run:
	move.l	dat_2b4e0,dat_2b39e                 	; 1d6a6
	jsr	display_init                        	; 1d6b0
	jsr	ball_reset                          	; 1d6b6
	jsr	teams_build                         	; 1d6bc
	jsr	radar_init                          	; 1d6c2
	jsr	sub_1fb38                           	; 1d6c8
	jsr	sub_22a58                           	; 1d6ce
	jsr	sub_23ee8                           	; 1d6d4
	clr.l	dat_28de6                           	; 1d6da
	clr.l	dat_28dea                           	; 1d6e0
	clr.l	dat_28dee                           	; 1d6e6
	jsr	ball_draw                           	; 1d6ec
	jsr	sub_23f02                           	; 1d6f2
	lea.l	ball_x,a0                           	; 1d6f8
	move.l	a0,dat_2b3bc                        	; 1d6fe
	clr.w	dat_28de2                           	; 1d704
	move.w	dat_28dd0,$dff194.l                 	; 1d70a
	move.w	dat_28dce,$dff198.l                 	; 1d714
	jsr	match_setup                         	; 1d71e
	move.w	$dff01c.l,dat_2b382                 	; 1d724
	move.w	#$3877,$dff09a.l                    	; 1d72e

; per-frame order: scroll, ball, radar ball, joysticks, players, rules, name panel, keyboard
match_frame:
	tst.w	match_over                          	; 1d736
	bne.w	loc_1d816                           	; 1d73c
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
	bne.w	loc_1d786                           	; 1d778
	eori.w	#$1,dat_2aad6                       	; 1d77c
	bra.s	match_frame                         	; 1d784

loc_1d786:
	cmpi.w	#$6f,d0                             	; 1d786
	bne.w	loc_1d798                           	; 1d78a
	eori.w	#$1,dat_2ae6a                       	; 1d78e
	bra.s	match_frame                         	; 1d796

loc_1d798:
	cmpi.w	#$66,d0                             	; 1d798
	bne.w	loc_1d7a8                           	; 1d79c
	jsr	key_wait                            	; 1d7a0
	bra.s	match_frame                         	; 1d7a6

loc_1d7a8:
	cmpi.w	#$4d,d0                             	; 1d7a8
	bne.w	loc_1d7dc                           	; 1d7ac
	move.w	dat_2b884,d0                        	; 1d7b0
	move.w	dat_2b886,d1                        	; 1d7b6
	move.w	dat_2b888,d2                        	; 1d7bc
	addi.w	#$4,d2                              	; 1d7c2
	cmpi.w	#$18,d2                             	; 1d7c6
	ble.w	loc_1d7d2                           	; 1d7ca
	move.w	#$8,d2                              	; 1d7ce

loc_1d7d2:
	jsr	radar_place                         	; 1d7d2
	bra.w	match_frame                         	; 1d7d8

loc_1d7dc:
	cmpi.w	#$5d,d0                             	; 1d7dc
	bne.w	loc_1d804                           	; 1d7e0
	eori.w	#$1,dat_2b37e                       	; 1d7e4
	beq.w	loc_1d7fa                           	; 1d7ec
	jsr	sub_2250a                           	; 1d7f0
	bra.w	match_frame                         	; 1d7f6

loc_1d7fa:
	jsr	sub_224f2                           	; 1d7fa
	bra.w	match_frame                         	; 1d800

loc_1d804:
	cmpi.w	#$3a,d0                             	; 1d804
	bne.w	match_frame                         	; 1d808
	tst.w	dat_2b380                           	; 1d80c
	bne.w	match_frame                         	; 1d812

loc_1d816:
	jsr	sub_2400a                           	; 1d816
	move.w	dat_2b382,d0                        	; 1d81c
	ori.w	#$8000,d0                           	; 1d822
	move.w	d0,$dff09a.l                        	; 1d826
	rts	                                    	; 1d82c
	dc.w	$0000                               	; 1d82e
