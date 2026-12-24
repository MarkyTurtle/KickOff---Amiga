; system.s - screens, IFF unpacking, keyboard, random numbers

wait_vblank:
	cmpi.b	#$f4,$dff006.l
	bcs.s	wait_vblank

loc_27ac0:
	cmpi.b	#$f4,$dff006.l
	bcc.s	loc_27ac0
	rts

wait_top:
	cmpi.b	#$0,$dff006.l
	bne.s	wait_top
	rts

show_screen_4pl:
	jsr	wait_top(pc)
	lea.l	$dff000.l,a4
	move.w	#$3a0,$96(a4)
	lea.l	menu_copper,a3
	move.l	a3,$80(a4)
	move.w	$88(a4),d0
	move.w	#$4200,$100(a4)
	move.w	#$0,$102(a4)
	move.w	#$78,$108(a4)
	move.w	#$78,$10a(a4)
	move.w	#$38,$92(a4)
	move.w	#$d0,$94(a4)
	move.w	#$2c81,$8e(a4)
	move.w	#$2cc1,$90(a4)
	move.l	a2,d0
	move.w	d0,menu_copper_p1_low
	swap	d0
	move.w	d0,menu_copper_p1_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,menu_copper_p2_low
	swap	d0
	move.w	d0,menu_copper_p2_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,menu_copper_p3_low
	swap	d0
	move.w	d0,menu_copper_p3_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,menu_copper_p4_low
	swap	d0
	move.w	d0,menu_copper_p4_high
	swap	d0
	move.w	#$8380,$96(a4)
	move.w	#$20,$96(a4)
	rts

show_screen_5pl:
	jsr	wait_top(pc)
	lea.l	$dff000.l,a4
	move.w	#$3a0,$96(a4)
	lea.l	menu_copper,a3
	move.l	a3,$80(a4)
	move.w	$88(a4),d0
	move.w	#$5200,$100(a4)
	move.w	#$0,$102(a4)
	move.w	#$a0,$108(a4)
	move.w	#$a0,$10a(a4)
	move.w	#$38,$92(a4)
	move.w	#$d0,$94(a4)
	move.w	#$2c81,$8e(a4)
	move.w	#$2cc1,$90(a4)
	move.l	a2,d0
	move.w	d0,menu_copper_p1_low
	swap	d0
	move.w	d0,menu_copper_p1_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,menu_copper_p2_low
	swap	d0
	move.w	d0,menu_copper_p2_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,menu_copper_p3_low
	swap	d0
	move.w	d0,menu_copper_p3_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,menu_copper_p4_low
	swap	d0
	move.w	d0,menu_copper_p4_high
	swap	d0
	addi.l	#$28,d0
	move.w	d0,menu_copper_p5_low
	swap	d0
	move.w	d0,menu_copper_p5_high
	swap	d0
	move.w	#$8380,$96(a4)
	rts

; copper list for the 4-plane screens
	section	copper_menu,data_c
menu_copper:
	dc.w	$00e0

menu_copper_p1_high:
	dc.w	$0003,$00e2

menu_copper_p1_low:
	dc.w	$0000,$00e4

menu_copper_p2_high:
	dc.w	$0003,$00e6

menu_copper_p2_low:
	dc.w	$0000,$00e8

menu_copper_p3_high:
	dc.w	$0003,$00ea

menu_copper_p3_low:
	dc.w	$0000,$00ec

menu_copper_p4_high:
	dc.w	$0003,$00ee

menu_copper_p4_low:
	dc.w	$0000,$00f0

menu_copper_p5_high:
	dc.w	$0000,$00f2

menu_copper_p5_low:
	dc.w	$0000,$ffff,$fffe

	section	program,code
iff_palette:
	adda.l	#$30,a2

loc_27c7a:
	move.b	(a2)+,d0
	andi.w	#$f0,d0
	lsl.w	#$4,d0
	move.b	(a2)+,d1
	andi.w	#$f0,d1
	add.w	d1,d0
	move.b	(a2)+,d1
	andi.w	#$f0,d1
	lsr.w	#$4,d1
	add.w	d1,d0
	move.w	d0,(a3)+
	dbra	d3,loc_27c7a
	rts

iff_unpack:
	clr.l	d1

loc_27c9e:
	move.b	(a4)+,d0
	ext.w	d0
	bmi.w	loc_27cb2

loc_27ca6:
	move.b	(a4)+,(a3)+
	addq.l	#$1,d1
	dbra	d0,loc_27ca6
	bra.w	loc_27cbe

loc_27cb2:
	neg.w	d0

loc_27cb4:
	move.b	(a4),(a3)+
	addq.l	#$1,d1
	dbra	d0,loc_27cb4
	addq.l	#$1,a4

loc_27cbe:
	cmp.l	d3,d1
	blt.s	loc_27c9e
	rts

key_wait:
	moveq	#0,d0
	move.b	$bfec01.l,d0
	cmp.b	last_key,d0
	beq.s	key_wait
	move.b	d0,last_key
	btst	#$0,d0
	beq.s	key_wait
	lsr.w	#$1,d0
	rts

key_poll:
	moveq	#0,d0
	move.b	$bfec01.l,d0
	cmp.b	last_key,d0
	beq.w	loc_27d0a
	move.b	d0,last_key
	btst	#$0,d0
	beq.w	loc_27d0a
	lsr.w	#$1,d0
	rts

loc_27d0a:
	move.w	#$ffff,d0
	rts

key_to_ascii:
	move.l	a0,-(a7)
	lea.l	key_table,a0
	eori.w	#$7f,d0
	ext.w	d0
	move.b	(a0,d0.w),d0
	andi.w	#$ff,d0
	movea.l	(a7)+,a0
	rts
	dc.w	$0000

rnd_seed:
	dc.b	$01,$c5,$be

rnd_seed_byte3:
	dc.b	$29,$60

rnd_seed_byte5:
	dc.b	$6e

; shift-register generator, result in rnd_seed
random:
	movem.l	d0-d1/a0,-(a7)
	move.b	rnd_seed_byte3(pc),d1
	lsr.b	#$3,d1
	move.b	rnd_seed_byte5(pc),d0
	eor.b	d0,d1
	roxr.b	#$1,d1
	lea.l	rnd_seed(pc),a0
	roxl.w	(a0)+
	roxl.w	(a0)+
	roxl.w	(a0)
	movem.l	(a7)+,d0-d1/a0
	rts
