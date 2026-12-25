; system.s - screens, IFF unpacking, keyboard, random numbers

; Waits for the beam to pass line 244: once a frame
wait_vblank:
	cmpi.b	#$f4,(custom+vhposr).l
	bcs.s	wait_vblank

loc_27ac0:
	cmpi.b	#$f4,(custom+vhposr).l
	bcc.s	loc_27ac0
	rts

; Waits for line 0 (or 256)
wait_top:
	cmpi.b	#$0,(custom+vhposr).l
	bne.s	wait_top
	rts

; Shows the 4-plane picture at A2, 320 x 256, through menu_copper. Returns A4 = $DFF000
show_screen_4pl:
	jsr	wait_top(pc)
	lea.l	custom.l,a4
	move.w	#$3a0,dmacon(a4)
	lea.l	menu_copper,a3
	move.l	a3,cop1lc(a4)
	move.w	copjmp1(a4),d0
	move.w	#$4200,bplcon0(a4)
	move.w	#$0,bplcon1(a4)
	move.w	#$78,bpl1mod(a4)
	move.w	#$78,bpl2mod(a4)
	move.w	#$38,ddfstrt(a4)
	move.w	#$d0,ddfstop(a4)
	move.w	#$2c81,diwstrt(a4)
	move.w	#$2cc1,diwstop(a4)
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
	move.w	#$8380,dmacon(a4)
	move.w	#$20,dmacon(a4)
	rts

; The same with 5 planes: the title picture
show_screen_5pl:
	jsr	wait_top(pc)
	lea.l	custom.l,a4
	move.w	#$3a0,dmacon(a4)
	lea.l	menu_copper,a3
	move.l	a3,cop1lc(a4)
	move.w	copjmp1(a4),d0
	move.w	#$5200,bplcon0(a4)
	move.w	#$0,bplcon1(a4)
	move.w	#$a0,bpl1mod(a4)
	move.w	#$a0,bpl2mod(a4)
	move.w	#$38,ddfstrt(a4)
	move.w	#$d0,ddfstop(a4)
	move.w	#$2c81,diwstrt(a4)
	move.w	#$2cc1,diwstop(a4)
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
	move.w	#$8380,dmacon(a4)
	rts

; copper list for the 4-plane screens
	section	copper_menu,data_c
; Copper list of the menu screens: only the bitplane pointers
menu_copper:
	dc.w	$00e0

; The value half of each MOVE is patched by show_screen_4pl and _5pl
menu_copper_p1_high:
	dc.w	$0003,$00e2

; Plane 1, low word of the address
menu_copper_p1_low:
	dc.w	$0000,$00e4

; Plane 2, high word of the address
menu_copper_p2_high:
	dc.w	$0003,$00e6

; Plane 2, low word of the address
menu_copper_p2_low:
	dc.w	$0000,$00e8

; Plane 3, high word of the address
menu_copper_p3_high:
	dc.w	$0003,$00ea

; Plane 3, low word of the address
menu_copper_p3_low:
	dc.w	$0000,$00ec

; Plane 4, high word of the address
menu_copper_p4_high:
	dc.w	$0003,$00ee

; Plane 4, low word of the address
menu_copper_p4_low:
	dc.w	$0000,$00f0

; Plane 5, high word of the address
menu_copper_p5_high:
	dc.w	$0000,$00f2

; Plane 5, low word of the address
menu_copper_p5_low:
	dc.w	$0000,$ffff,$fffe

	section	program,code
; Reads D3 + 1 colours from the CMAP of the IFF file at A2 to A3. Counts on the CMAP being at +48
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

; Unpacks ByteRun1 data from A4 to A3 until D3 bytes are written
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

; Waits for the next key to go down. D0 = raw key, in the bits as they come from the keyboard
key_wait:
	moveq	#0,d0
	move.b	(ciaa_sdr).l,d0
	cmp.b	last_key,d0
	beq.s	key_wait
	move.b	d0,last_key
	btst	#$0,d0
	beq.s	key_wait
	lsr.w	#$1,d0
	rts

; The same without waiting: D0 = -1 if there is no new key
key_poll:
	moveq	#0,d0
	move.b	(ciaa_sdr).l,d0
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

; D0 = raw key from key_poll -> character, through key_table. $80 = no character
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

; Six bytes of state. The first word is the random number
rnd_seed:
	dc.b	$01,$c5,$be

; Read by random
rnd_seed_byte3:
	dc.b	$29,$60

; Read by random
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
