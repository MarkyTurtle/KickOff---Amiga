; panel.s - bottom panel: clock, score, messages, player number


panel_draw:
	move.w	#$ffff,shown_time                    	; 23f02
	move.l	match_end_time,d5                        	; 23f0a
	sub.l	match_clock,d5                      	; 23f10
	bpl.w	loc_23f1c                           	; 23f16
	moveq	#0,d5                               	; 23f1a

loc_23f1c:
	divu.w	#$32,d5                             	; 23f1c
	ext.l	d5                                  	; 23f20
	divu.w	#$3c,d5                             	; 23f22
	move.l	d5,d6                               	; 23f26
	move.w	d5,shown_minutes                        	; 23f28
	swap	d6                                  	; 23f2e
	move.w	d6,shown_seconds                        	; 23f30
	jsr	panel_clock_draw                           	; 23f36
	move.w	score_a,shown_score_a                 	; 23f3c
	move.w	score_b,shown_score_b                 	; 23f46
	jsr	panel_score_left                    	; 23f50
	jsr	panel_score_right                   	; 23f56
	rts	                                    	; 23f5c

; Prints (XOR) shown_minutes
panel_minutes:
	move.w	#$7b,print_x                      	; 23f5e
	move.w	#$e,print_y                       	; 23f66
	move.w	#$1001,print_style                    	; 23f6e
	move.w	shown_minutes,d0                        	; 23f76
	jmp	print_number                        	; 23f7c

; Prints (XOR) shown_seconds, always two digits
panel_seconds:
	move.w	#$8d,print_x                      	; 23f82
	move.w	#$e,print_y                       	; 23f8a
	move.w	#$2001,print_style                    	; 23f92
	move.w	shown_seconds,d0                        	; 23f9a
	jmp	print_number                        	; 23fa0

; Prints (XOR) message A4 in the middle of the panel
panel_message_draw:
	moveq	#-1,d0                              	; 23fa6
	move.l	a4,-(a7)                            	; 23fa8

loc_23faa:
	addq.w	#$1,d0                              	; 23faa
	tst.b	(a4)+                               	; 23fac
	bne.s	loc_23faa                           	; 23fae
	movea.l	(a7)+,a4                            	; 23fb0
	lsr.w	#$1,d0                              	; 23fb2
	move.w	#$1a,d1                             	; 23fb4
	sub.w	d0,d1                               	; 23fb8
	mulu.w	#$6,d1                              	; 23fba
	move.w	d1,print_x                        	; 23fbe
	move.w	#$e,print_y                       	; 23fc4
	move.w	#$1,print_style                       	; 23fcc
	jsr	print_string                        	; 23fd4
	rts	                                    	; 23fda

; The clock, which counts down, or PRACTICE SKILLS when practising
panel_clock_draw:
	tst.w	practice_mode                           	; 23fdc
	bne.w	loc_23ffa                           	; 23fe2
	jsr	panel_minutes(pc)                       	; 23fe6
	move.w	#$3a,d0                             	; 23fea
	jsr	print_char                           	; 23fee
	jsr	panel_seconds(pc)                       	; 23ff4
	rts	                                    	; 23ff8

loc_23ffa:
		; text 1: PRACTICE SKILLS
	movea.w	#$1,a4                              	; 23ffa
	jsr	get_text                           	; 23ffe
	jsr	panel_message_draw(pc)                       	; 24004
	rts	                                    	; 24008

; End of the half: removes all that is on the panel
panel_erase:
	tst.b	shown_message                           	; 2400a
	bne.w	loc_2401c                           	; 24010
	jsr	panel_clock_draw(pc)                       	; 24014
	bra.w	loc_24026                           	; 24018

loc_2401c:
	lea.l	shown_message,a4                        	; 2401c
	jsr	panel_message_draw(pc)                       	; 24022

loc_24026:
	jsr	panel_score_left                    	; 24026
	jsr	panel_score_right                   	; 2402c
	jsr	panel_number_draw                           	; 24032
	rts	                                    	; 24038

; Every frame: a new message, the clock and the score, each only if it has changed. When message_timer runs out the clock comes back
panel_update:
	tst.l	new_message                           	; 2403a
	beq.w	loc_24086                           	; 24040
	tst.b	shown_message                           	; 24044
	bne.w	loc_24056                           	; 2404a
	jsr	panel_clock_draw(pc)                       	; 2404e
	bra.w	loc_24060                           	; 24052

loc_24056:
	lea.l	shown_message,a4                        	; 24056
	jsr	panel_message_draw(pc)                       	; 2405c

loc_24060:
	movea.l	new_message,a4                        	; 24060
	jsr	panel_message_draw(pc)                       	; 24066
	move.w	#$31,d1                             	; 2406a
	lea.l	shown_message,a2                        	; 2406e
	movea.l	new_message,a4                        	; 24074

loc_2407a:
	move.b	(a4)+,(a2)+                         	; 2407a
	dbeq	d1,loc_2407a                        	; 2407c
	clr.l	new_message                           	; 24080

loc_24086:
	tst.w	message_timer                           	; 24086
	ble.w	loc_240ba                           	; 2408c
	subi.w	#$1,message_timer                       	; 24090
	bgt.w	loc_2411a                           	; 24098
	tst.b	shown_message                           	; 2409c
	beq.w	loc_240ba                           	; 240a2
	jsr	panel_clock_draw(pc)                       	; 240a6
	lea.l	shown_message,a4                        	; 240aa
	jsr	panel_message_draw(pc)                       	; 240b0
	clr.b	shown_message                           	; 240b4

loc_240ba:
	move.l	match_end_time,d5                        	; 240ba
	sub.l	match_clock,d5                      	; 240c0
	bpl.w	loc_240cc                           	; 240c6
	moveq	#0,d5                               	; 240ca

loc_240cc:
	divu.w	#$32,d5                             	; 240cc
	cmp.w	shown_time,d5                        	; 240d0
	beq.w	loc_24166                           	; 240d6
	move.w	d5,shown_time                        	; 240da
	tst.w	practice_mode                           	; 240e0
	bne.w	loc_24166                           	; 240e6
	ext.l	d5                                  	; 240ea
	divu.w	#$3c,d5                             	; 240ec
	move.l	d5,d6                               	; 240f0
	cmp.w	shown_minutes,d5                        	; 240f2
	beq.w	loc_2410a                           	; 240f8
	jsr	panel_minutes(pc)                       	; 240fc
	move.w	d5,shown_minutes                        	; 24100
	jsr	panel_minutes(pc)                       	; 24106

loc_2410a:
	swap	d6                                  	; 2410a
	jsr	panel_seconds(pc)                       	; 2410c
	move.w	d6,shown_seconds                        	; 24110
	jsr	panel_seconds(pc)                       	; 24116

loc_2411a:
	move.w	score_a,d0                        	; 2411a
	cmp.w	shown_score_a,d0                        	; 24120
	beq.w	loc_24140                           	; 24126
	jsr	panel_score_left                    	; 2412a
	move.w	score_a,shown_score_a                 	; 24130
	jsr	panel_score_left                    	; 2413a

loc_24140:
	move.w	score_b,d0                        	; 24140
	cmp.w	shown_score_b,d0                        	; 24146
	beq.w	loc_24166                           	; 2414c
	jsr	panel_score_right                   	; 24150
	move.w	score_b,shown_score_b                 	; 24156
	jsr	panel_score_right                   	; 24160

loc_24166:
	rts	                                    	; 24166

; Not used. Counts message_timer down, but not below 1
message_timer_tick:
	cmpi.w	#$1,message_timer                       	; 24168
	ble.s	loc_24166                           	; 24170
	subi.w	#$1,message_timer                       	; 24172
	rts	                                    	; 2417a

; Prints D0 with a space in front if below 10
print_2_digits:
	ext.l	d0                                  	; 2417c
	divu.w	#$a,d0                              	; 2417e
	tst.w	d0                                  	; 24182
	beq.w	loc_24190                           	; 24184
	addi.w	#$30,d0                             	; 24188
	bra.w	loc_24194                           	; 2418c

loc_24190:
	move.w	#$20,d0                             	; 24190

loc_24194:
	jsr	print_char                           	; 24194
	swap	d0                                  	; 2419a
	addi.w	#$30,d0                             	; 2419c
	jsr	print_char                           	; 241a0
	rts	                                    	; 241a6

; Prints D0 without the space
print_2_digits_left:
	ext.l	d0                                  	; 241a8
	divu.w	#$a,d0                              	; 241aa
	tst.w	d0                                  	; 241ae
	beq.w	loc_241be                           	; 241b0
	addi.w	#$30,d0                             	; 241b4
	jsr	print_char                           	; 241b8

loc_241be:
	swap	d0                                  	; 241be
	addi.w	#$30,d0                             	; 241c0
	jsr	print_char                           	; 241c4
	rts	                                    	; 241ca

; Prints (XOR) shown_score_a
panel_score_left:
	move.w	#$10a,print_x                     	; 241cc
	move.w	#$e,print_y                       	; 241d4
	move.w	#$a,print_style                       	; 241dc
	move.w	shown_score_a,d0                        	; 241e4
	jmp	print_2_digits(pc)                       	; 241ea

; Prints (XOR) shown_score_b
panel_score_right:
	move.w	#$11a,print_x                     	; 241ee
	move.w	#$e,print_y                       	; 241f6
	move.w	#$c,print_style                       	; 241fe
	move.w	shown_score_b,d0                        	; 24206
	jmp	print_2_digits_left(pc)                       	; 2420c

; Prints (XOR) the number of panel_player, in the colour and on the side of his team
panel_number_draw:
	tst.l	panel_player                           	; 24210
	beq.w	loc_24266                           	; 24216
	movea.l	panel_player,a2                        	; 2421a
	move.w	pl_number(a2),d0                    	; 24220
	addq.w	#$1,d0                              	; 24224
	move.w	#$d,print_y                       	; 24226
	movea.l	team_b,a3                           	; 2422e
	cmpa.l	a3,a2                               	; 24234
	blt.w	loc_24252                           	; 24236
	move.w	#$2b,print_x                      	; 2423a
	move.w	#$100c,print_style                    	; 24242
	jsr	print_2_digits_left(pc)                       	; 2424a
	bra.w	loc_24266                           	; 2424e

loc_24252:
	move.w	#$18,print_x                      	; 24252
	move.w	#$100a,print_style                    	; 2425a
	jsr	print_2_digits(pc)                       	; 24262

loc_24266:
	rts	                                    	; 24266

; Every frame: shows the number of the player who touched the ball last
panel_player_number:
	tst.l	last_player                           	; 24268
	beq.w	loc_242d8                           	; 2426e
	movea.l	last_player,a2                        	; 24272
	cmpa.l	panel_player,a2                        	; 24278
	beq.w	loc_242d8                           	; 2427e
	jsr	panel_number_draw(pc)                       	; 24282
	movea.l	last_player,a2                        	; 24286
	move.l	a2,panel_player                        	; 2428c
	move.w	pl_number(a2),d0                    	; 24292
	addq.w	#$1,d0                              	; 24296
	move.w	#$d,print_y                       	; 24298
	movea.l	team_b,a3                           	; 242a0
	cmpa.l	a3,a2                               	; 242a6
	blt.w	loc_242c4                           	; 242a8
	move.w	#$2b,print_x                      	; 242ac
	move.w	#$100c,print_style                    	; 242b4
	jsr	print_2_digits_left(pc)                       	; 242bc
	bra.w	loc_242d8                           	; 242c0

loc_242c4:
	move.w	#$18,print_x                      	; 242c4
	move.w	#$100a,print_style                    	; 242cc
	jsr	print_2_digits(pc)                       	; 242d4

loc_242d8:
	rts	                                    	; 242d8
	dc.w	$0000                               	; 242da
