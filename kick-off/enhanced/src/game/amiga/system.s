; system.s - screens, IFF unpacking, keyboard, random numbers


; Waits for the beam to pass line 244: once a frame
wait_vblank:
	cmpi.b	#$f4,(custom+vhposr).l              	; 26e76
	bcs.s	wait_vblank                         	; 26e7e

loc_26e80:
	cmpi.b	#$f4,(custom+vhposr).l              	; 26e80
	bcc.s	loc_26e80                           	; 26e88
	rts	                                    	; 26e8a

; Waits for line 0 (or 256)
wait_top:
	cmpi.b	#$0,(custom+vhposr).l               	; 26e8c
	bne.s	wait_top                            	; 26e94
	rts	                                    	; 26e96

; Shows the 4-plane picture at A2, 320 x 256, through menu_copper. Returns A4 = $DFF000
show_screen_4pl:
	jsr	wait_top(pc)                        	; 26e98
	lea.l	custom.l,a4                         	; 26e9c
	move.w	#$3a0,dmacon(a4)                    	; 26ea2
	lea.l	menu_copper,a3                        	; 26ea8
	move.l	a3,cop1lc(a4)                       	; 26eae
	move.w	copjmp1(a4),d0                      	; 26eb2
	move.w	#$4200,bplcon0(a4)                  	; 26eb6
	move.w	#$0,bplcon1(a4)                     	; 26ebc
	move.w	#$78,bpl1mod(a4)                    	; 26ec2
	move.w	#$78,bpl2mod(a4)                    	; 26ec8
	move.w	#$38,ddfstrt(a4)                    	; 26ece
	move.w	#$d0,ddfstop(a4)                    	; 26ed4
	move.w	#$2c81,diwstrt(a4)                  	; 26eda
	move.w	#$2cc1,diwstop(a4)                  	; 26ee0
	move.l	a2,d0                               	; 26ee6
	move.w	d0,menu_copper_p1_low                        	; 26ee8
	swap	d0                                  	; 26eee
	move.w	d0,menu_copper_p1_high                        	; 26ef0
	swap	d0                                  	; 26ef6
	addi.l	#$28,d0                             	; 26ef8
	move.w	d0,menu_copper_p2_low                        	; 26efe
	swap	d0                                  	; 26f04
	move.w	d0,menu_copper_p2_high                        	; 26f06
	swap	d0                                  	; 26f0c
	addi.l	#$28,d0                             	; 26f0e
	move.w	d0,menu_copper_p3_low                        	; 26f14
	swap	d0                                  	; 26f1a
	move.w	d0,menu_copper_p3_high                        	; 26f1c
	swap	d0                                  	; 26f22
	addi.l	#$28,d0                             	; 26f24
	move.w	d0,menu_copper_p4_low                        	; 26f2a
	swap	d0                                  	; 26f30
	move.w	d0,menu_copper_p4_high                        	; 26f32
	swap	d0                                  	; 26f38
	move.w	#$8380,dmacon(a4)                   	; 26f3a
	move.w	#$20,dmacon(a4)                     	; 26f40
	rts	                                    	; 26f46

; The same with 5 planes: the title picture
show_screen_5pl:
	jsr	wait_top(pc)                        	; 26f48
	lea.l	custom.l,a4                         	; 26f4c
	move.w	#$3a0,dmacon(a4)                    	; 26f52
	lea.l	menu_copper,a3                        	; 26f58
	move.l	a3,cop1lc(a4)                       	; 26f5e
	move.w	copjmp1(a4),d0                      	; 26f62
	move.w	#$5200,bplcon0(a4)                  	; 26f66
	move.w	#$0,bplcon1(a4)                     	; 26f6c
	move.w	#$a0,bpl1mod(a4)                    	; 26f72
	move.w	#$a0,bpl2mod(a4)                    	; 26f78
	move.w	#$38,ddfstrt(a4)                    	; 26f7e
	move.w	#$d0,ddfstop(a4)                    	; 26f84
	move.w	#$2c81,diwstrt(a4)                  	; 26f8a
	move.w	#$2cc1,diwstop(a4)                  	; 26f90
	move.l	a2,d0                               	; 26f96
	move.w	d0,menu_copper_p1_low                        	; 26f98
	swap	d0                                  	; 26f9e
	move.w	d0,menu_copper_p1_high                        	; 26fa0
	swap	d0                                  	; 26fa6
	addi.l	#$28,d0                             	; 26fa8
	move.w	d0,menu_copper_p2_low                        	; 26fae
	swap	d0                                  	; 26fb4
	move.w	d0,menu_copper_p2_high                        	; 26fb6
	swap	d0                                  	; 26fbc
	addi.l	#$28,d0                             	; 26fbe
	move.w	d0,menu_copper_p3_low                        	; 26fc4
	swap	d0                                  	; 26fca
	move.w	d0,menu_copper_p3_high                        	; 26fcc
	swap	d0                                  	; 26fd2
	addi.l	#$28,d0                             	; 26fd4
	move.w	d0,menu_copper_p4_low                        	; 26fda
	swap	d0                                  	; 26fe0
	move.w	d0,menu_copper_p4_high                        	; 26fe2
	swap	d0                                  	; 26fe8
	addi.l	#$28,d0                             	; 26fea
	move.w	d0,menu_copper_p5_low                        	; 26ff0
	swap	d0                                  	; 26ff6
	move.w	d0,menu_copper_p5_high                        	; 26ff8
	swap	d0                                  	; 26ffe
	move.w	#$8380,dmacon(a4)                   	; 27000
	rts	                                    	; 27006

; copper list for the 4-plane screens
	section	copper_menu,data_c
; Copper list of the menu screens: only the bitplane pointers
menu_copper:
	dc.w	$00e0                               	; 27008

; The value half of each MOVE is patched by show_screen_4pl and _5pl
menu_copper_p1_high:
	dc.w	$0003,$00e2                         	; 2700a

; Plane 1, low word of the address
menu_copper_p1_low:
	dc.w	$0000,$00e4                         	; 2700e

; Plane 2, high word of the address
menu_copper_p2_high:
	dc.w	$0003,$00e6                         	; 27012

; Plane 2, low word of the address
menu_copper_p2_low:
	dc.w	$0000,$00e8                         	; 27016

; Plane 3, high word of the address
menu_copper_p3_high:
	dc.w	$0003,$00ea                         	; 2701a

; Plane 3, low word of the address
menu_copper_p3_low:
	dc.w	$0000,$00ec                         	; 2701e

; Plane 4, high word of the address
menu_copper_p4_high:
	dc.w	$0003,$00ee                         	; 27022

; Plane 4, low word of the address
menu_copper_p4_low:
	dc.w	$0000,$00f0                         	; 27026

; Plane 5, high word of the address
menu_copper_p5_high:
	dc.w	$0000,$00f2                         	; 2702a

; Plane 5, low word of the address
menu_copper_p5_low:
	dc.w	$0000,$ffff,$fffe                   	; 2702e


	section	program,code
; Reads D3 + 1 colours from the CMAP of the IFF file at A2 to A3. Counts on the CMAP being at +48
iff_palette:
	adda.l	#$30,a2                             	; 27034

loc_2703a:
	move.b	(a2)+,d0                            	; 2703a
	andi.w	#$f0,d0                             	; 2703c
	lsl.w	#$4,d0                              	; 27040
	move.b	(a2)+,d1                            	; 27042
	andi.w	#$f0,d1                             	; 27044
	add.w	d1,d0                               	; 27048
	move.b	(a2)+,d1                            	; 2704a
	andi.w	#$f0,d1                             	; 2704c
	lsr.w	#$4,d1                              	; 27050
	add.w	d1,d0                               	; 27052
	move.w	d0,(a3)+                            	; 27054
	dbra	d3,loc_2703a                        	; 27056
	rts	                                    	; 2705a

; Unpacks ByteRun1 data from A4 to A3 until D3 bytes are written
iff_unpack:
	clr.l	d1                                  	; 2705c

loc_2705e:
	move.b	(a4)+,d0                            	; 2705e
	ext.w	d0                                  	; 27060
	bmi.w	loc_27072                           	; 27062

loc_27066:
	move.b	(a4)+,(a3)+                         	; 27066
	addq.l	#$1,d1                              	; 27068
	dbra	d0,loc_27066                        	; 2706a
	bra.w	loc_2707e                           	; 2706e

loc_27072:
	neg.w	d0                                  	; 27072

loc_27074:
	move.b	(a4),(a3)+                          	; 27074
	addq.l	#$1,d1                              	; 27076
	dbra	d0,loc_27074                        	; 27078
	addq.l	#$1,a4                              	; 2707c

loc_2707e:
	cmp.l	d3,d1                               	; 2707e
	blt.s	loc_2705e                           	; 27080
	rts	                                    	; 27082


; Waits for the next key to go down. D0 = raw key, in the bits as they come from the keyboard
key_wait:
	moveq	#0,d0                               	; 27086
	move.b	(ciaa_sdr).l,d0                     	; 27088
	cmp.b	last_key,d0                        	; 2708e
	beq.s	key_wait                            	; 27094
	move.b	d0,last_key                        	; 27096
	btst	#$0,d0                              	; 2709c
	beq.s	key_wait                            	; 270a0
	lsr.w	#$1,d0                              	; 270a2
	rts	                                    	; 270a4

; The same without waiting: D0 = -1 if there is no new key
key_poll:
	moveq	#0,d0                               	; 270a6
	move.b	(ciaa_sdr).l,d0                     	; 270a8
	cmp.b	last_key,d0                        	; 270ae
	beq.w	loc_270ca                           	; 270b4
	move.b	d0,last_key                        	; 270b8
	btst	#$0,d0                              	; 270be
	beq.w	loc_270ca                           	; 270c2
	lsr.w	#$1,d0                              	; 270c6
	rts	                                    	; 270c8

loc_270ca:
	move.w	#$ffff,d0                           	; 270ca
	rts	                                    	; 270ce

; D0 = raw key from key_poll -> character, through key_table. $80 = no character
key_to_ascii:
	move.l	a0,-(a7)                            	; 270d0
	lea.l	key_table,a0                        	; 270d2
	eori.w	#$7f,d0                             	; 270d8
	ext.w	d0                                  	; 270dc
	move.b	(a0,d0.w),d0                        	; 270de
	andi.w	#$ff,d0                             	; 270e2
	movea.l	(a7)+,a0                            	; 270e6
	rts	                                    	; 270e8
	dc.w	$0000                               	; 270ea

; Six bytes of state. The first word is the random number
rnd_seed:
	dc.b	$01,$c5,$be                         	; 270ec

; Read by random
rnd_seed_byte3:
	dc.b	$29,$60                             	; 270ef

; Read by random
rnd_seed_byte5:
	dc.b	$6e                                 	; 270f1

; shift-register generator, result in rnd_seed
random:
	movem.l	d0-d1/a0,-(a7)                      	; 270f2
	move.b	rnd_seed_byte3(pc),d1                    	; 270f6
	lsr.b	#$3,d1                              	; 270fa
	move.b	rnd_seed_byte5(pc),d0                    	; 270fc
	eor.b	d0,d1                               	; 27100
	roxr.b	#$1,d1                              	; 27102
	lea.l	rnd_seed(pc),a0                     	; 27104
	roxl.w	(a0)+                               	; 27108
	roxl.w	(a0)+                               	; 2710a
	roxl.w	(a0)                                	; 2710c
	movem.l	(a7)+,d0-d1/a0                      	; 2710e
	rts	                                    	; 27112
