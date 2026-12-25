; panel.s - bottom panel: clock, score, messages, player number

panel_draw:
	move.w	#$ffff,shown_time
	move.l	match_end_time,d5
	sub.l	match_clock,d5
	bpl.w	loc_24822
	moveq	#0,d5

loc_24822:
	divu.w	#$32,d5
	ext.l	d5
	divu.w	#$3c,d5
	move.l	d5,d6
	move.w	d5,shown_minutes
	swap	d6
	move.w	d6,shown_seconds
	jsr	panel_clock_draw
	move.w	score_a,shown_score_a
	move.w	score_b,shown_score_b
	jsr	panel_score_left
	jsr	panel_score_right
	rts

; Prints (XOR) shown_minutes
panel_minutes:
	move.w	#$7b,print_x
	move.w	#$e,print_y
	move.w	#$1001,print_style
	move.w	shown_minutes,d0
	jmp	print_number

; Prints (XOR) shown_seconds, always two digits
panel_seconds:
	move.w	#$8d,print_x
	move.w	#$e,print_y
	move.w	#$2001,print_style
	move.w	shown_seconds,d0
	jmp	print_number

; Prints (XOR) message A4 in the middle of the panel
panel_message_draw:
	moveq	#-1,d0
	move.l	a4,-(a7)

loc_248b0:
	addq.w	#$1,d0
	tst.b	(a4)+
	bne.s	loc_248b0
	movea.l	(a7)+,a4
	lsr.w	#$1,d0
	move.w	#$1a,d1
	sub.w	d0,d1
	mulu.w	#$6,d1
	move.w	d1,print_x
	move.w	#$e,print_y
	move.w	#$1,print_style
	jsr	print_string
	rts

; The clock, which counts down, or standing_message
panel_clock_draw:
	tst.l	standing_message
	bne.w	loc_24900
	jsr	panel_minutes(pc)
	move.w	#$3a,d0
	jsr	print_char
	jsr	panel_seconds(pc)
	rts

loc_24900:
	movea.l	standing_message,a4
	jsr	panel_message_draw(pc)
	rts

; A2 = message to show in place of the clock, such as INJURY TIME
panel_set_standing_message:
	tst.b	shown_message
	beq.w	loc_24920
	move.l	a2,standing_message
	bra.w	loc_2492e

loc_24920:
	jsr	panel_clock_draw(pc)
	move.l	a2,standing_message
	jsr	panel_clock_draw(pc)

loc_2492e:
	rts

; End of the half: removes all that is on the panel
panel_erase:
	tst.b	shown_message
	bne.w	loc_24942
	jsr	panel_clock_draw(pc)
	bra.w	loc_2494c

loc_24942:
	lea.l	shown_message,a4
	jsr	panel_message_draw(pc)

loc_2494c:
	jsr	panel_score_left
	jsr	panel_score_right
	jsr	panel_number_draw
	rts

; Every frame: a new message, the clock and the score, each only if it has changed. When message_timer runs out the clock comes back
panel_update:
	tst.l	new_message
	beq.w	loc_249ac
	tst.b	shown_message
	bne.w	loc_2497c
	jsr	panel_clock_draw(pc)
	bra.w	loc_24986

loc_2497c:
	lea.l	shown_message,a4
	jsr	panel_message_draw(pc)

loc_24986:
	movea.l	new_message,a4
	jsr	panel_message_draw(pc)
	move.w	#$31,d1
	lea.l	shown_message,a2
	movea.l	new_message,a4

loc_249a0:
	move.b	(a4)+,(a2)+
	dbeq	d1,loc_249a0
	clr.l	new_message

loc_249ac:
	tst.w	message_timer
	ble.w	loc_249e0
	subi.w	#$1,message_timer
	bgt.w	loc_24a40
	tst.b	shown_message
	beq.w	loc_249e0
	jsr	panel_clock_draw(pc)
	lea.l	shown_message,a4
	jsr	panel_message_draw(pc)
	clr.b	shown_message

loc_249e0:
	tst.l	standing_message
	bne.w	loc_24a40
	move.l	match_end_time,d5
	sub.l	match_clock,d5
	bpl.w	loc_249fc
	moveq	#0,d5

loc_249fc:
	divu.w	#$32,d5
	cmp.w	shown_time,d5
	beq.w	loc_24a8c
	move.w	d5,shown_time
	ext.l	d5
	divu.w	#$3c,d5
	move.l	d5,d6
	cmp.w	shown_minutes,d5
	beq.w	loc_24a30
	jsr	panel_minutes(pc)
	move.w	d5,shown_minutes
	jsr	panel_minutes(pc)

loc_24a30:
	swap	d6
	jsr	panel_seconds(pc)
	move.w	d6,shown_seconds
	jsr	panel_seconds(pc)

loc_24a40:
	move.w	score_a,d0
	cmp.w	shown_score_a,d0
	beq.w	loc_24a66
	jsr	panel_score_left
	move.w	score_a,shown_score_a
	jsr	panel_score_left

loc_24a66:
	move.w	score_b,d0
	cmp.w	shown_score_b,d0
	beq.w	loc_24a8c
	jsr	panel_score_right
	move.w	score_b,shown_score_b
	jsr	panel_score_right

loc_24a8c:
	rts

; Prints D0 with a space in front if below 10
print_2_digits:
	ext.l	d0
	divu.w	#$a,d0
	tst.w	d0
	beq.w	loc_24aa2
	addi.w	#$30,d0
	bra.w	loc_24aa6

loc_24aa2:
	move.w	#$20,d0

loc_24aa6:
	jsr	print_char
	swap	d0
	addi.w	#$30,d0
	jsr	print_char
	rts

; Prints D0 without the space
print_2_digits_left:
	ext.l	d0
	divu.w	#$a,d0
	tst.w	d0
	beq.w	loc_24ad0
	addi.w	#$30,d0
	jsr	print_char

loc_24ad0:
	swap	d0
	addi.w	#$30,d0
	jsr	print_char
	rts

; Prints (XOR) shown_score_a
panel_score_left:
	move.w	#$10a,print_x
	move.w	#$e,print_y
	move.w	#$a,print_style
	move.w	shown_score_a,d0
	jmp	print_2_digits(pc)

; Prints (XOR) shown_score_b
panel_score_right:
	move.w	#$11a,print_x
	move.w	#$e,print_y
	move.w	#$c,print_style
	move.w	shown_score_b,d0
	jmp	print_2_digits_left(pc)

; Prints (XOR) the number of panel_player, in the colour and on the side of his team
panel_number_draw:
	tst.l	panel_player
	beq.w	loc_24b78
	movea.l	panel_player,a2
	move.w	pl_number(a2),d0
	addq.w	#$1,d0
	move.w	#$d,print_y
	movea.l	team_b,a3
	cmpa.l	a3,a2
	blt.w	loc_24b64
	move.w	#$2b,print_x
	move.w	#$100c,print_style
	jsr	print_2_digits_left(pc)
	bra.w	loc_24b78

loc_24b64:
	move.w	#$18,print_x
	move.w	#$100a,print_style
	jsr	print_2_digits(pc)

loc_24b78:
	rts

; Every frame: shows the number of the player who touched the ball last
panel_player_number:
	tst.l	last_player
	beq.w	loc_24bea
	movea.l	last_player,a2
	cmpa.l	panel_player,a2
	beq.w	loc_24bea
	jsr	panel_number_draw(pc)
	movea.l	last_player,a2
	move.l	a2,panel_player
	move.w	pl_number(a2),d0
	addq.w	#$1,d0
	move.w	#$d,print_y
	movea.l	team_b,a3
	cmpa.l	a3,a2
	blt.w	loc_24bd6
	move.w	#$2b,print_x
	move.w	#$100c,print_style
	jsr	print_2_digits_left(pc)
	bra.w	loc_24bea

loc_24bd6:
	move.w	#$18,print_x
	move.w	#$100a,print_style
	jsr	print_2_digits(pc)

loc_24bea:
	rts
