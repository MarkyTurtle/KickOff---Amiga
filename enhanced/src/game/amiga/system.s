; system.s - DOS calls, screens, IFF unpacking, keyboard, random numbers


dos_open_library:
	movea.l	$4.w,a6                             	; 26df8
	lea.l	dat_2ae74,a1                        	; 26dfc
	clr.l	d0                                  	; 26e02
	jsr	-$198(a6)                           	; 26e04
	move.l	d0,dat_2badc                        	; 26e08
	jsr	sub_27084                           	; 26e0e
	rts	                                    	; 26e14

dos_open:
	movem.l	d1-d7/a0-a6,-(a7)                   	; 26e16
	movea.l	dat_2badc,a6                        	; 26e1a
	jsr	-$1e(a6)                            	; 26e20
	movem.l	(a7)+,d1-d7/a0-a6                   	; 26e24
	rts	                                    	; 26e28

dos_read:
	movem.l	d1-d7/a0-a6,-(a7)                   	; 26e2a
	movea.l	dat_2badc,a6                        	; 26e2e
	jsr	-$2a(a6)                            	; 26e34
	movem.l	(a7)+,d1-d7/a0-a6                   	; 26e38
	rts	                                    	; 26e3c

dos_write:
	movem.l	d1-d7/a0-a6,-(a7)                   	; 26e3e
	movea.l	dat_2badc,a6                        	; 26e42
	jsr	-$30(a6)                            	; 26e48
	movem.l	(a7)+,d1-d7/a0-a6                   	; 26e4c
	rts	                                    	; 26e50

dos_close:
	movem.l	d1-d7/a0-a6,-(a7)                   	; 26e52
	movea.l	dat_2badc,a6                        	; 26e56
	jsr	-$24(a6)                            	; 26e5c
	jsr	drive_motor_off
	movem.l	(a7)+,d1-d7/a0-a6                   	; 26e70
	rts	                                    	; 26e74

wait_vblank:
	cmpi.b	#$f4,$dff006.l                      	; 26e76
	bcs.s	wait_vblank                         	; 26e7e

loc_26e80:
	cmpi.b	#$f4,$dff006.l                      	; 26e80
	bcc.s	loc_26e80                           	; 26e88
	rts	                                    	; 26e8a

wait_top:
	cmpi.b	#$0,$dff006.l                       	; 26e8c
	bne.s	wait_top                            	; 26e94
	rts	                                    	; 26e96

show_screen_4pl:
	jsr	wait_top(pc)                        	; 26e98
	lea.l	$dff000.l,a4                        	; 26e9c
	move.w	#$3a0,$96(a4)                       	; 26ea2
	lea.l	dat_27008,a3                        	; 26ea8
	move.l	a3,$80(a4)                          	; 26eae
	move.w	$88(a4),d0                          	; 26eb2
	move.w	#$4200,$100(a4)                     	; 26eb6
	move.w	#$0,$102(a4)                        	; 26ebc
	move.w	#$78,$108(a4)                       	; 26ec2
	move.w	#$78,$10a(a4)                       	; 26ec8
	move.w	#$38,$92(a4)                        	; 26ece
	move.w	#$d0,$94(a4)                        	; 26ed4
	move.w	#$2c81,$8e(a4)                      	; 26eda
	move.w	#$2cc1,$90(a4)                      	; 26ee0
	move.l	a2,d0                               	; 26ee6
	move.w	d0,dat_2700e                        	; 26ee8
	swap	d0                                  	; 26eee
	move.w	d0,dat_2700a                        	; 26ef0
	swap	d0                                  	; 26ef6
	addi.l	#$28,d0                             	; 26ef8
	move.w	d0,dat_27016                        	; 26efe
	swap	d0                                  	; 26f04
	move.w	d0,dat_27012                        	; 26f06
	swap	d0                                  	; 26f0c
	addi.l	#$28,d0                             	; 26f0e
	move.w	d0,dat_2701e                        	; 26f14
	swap	d0                                  	; 26f1a
	move.w	d0,dat_2701a                        	; 26f1c
	swap	d0                                  	; 26f22
	addi.l	#$28,d0                             	; 26f24
	move.w	d0,dat_27026                        	; 26f2a
	swap	d0                                  	; 26f30
	move.w	d0,dat_27022                        	; 26f32
	swap	d0                                  	; 26f38
	move.w	#$8380,$96(a4)                      	; 26f3a
	move.w	#$20,$96(a4)                        	; 26f40
	rts	                                    	; 26f46

sub_26f48:
	jsr	wait_top(pc)                        	; 26f48
	lea.l	$dff000.l,a4                        	; 26f4c
	move.w	#$3a0,$96(a4)                       	; 26f52
	lea.l	dat_27008,a3                        	; 26f58
	move.l	a3,$80(a4)                          	; 26f5e
	move.w	$88(a4),d0                          	; 26f62
	move.w	#$5200,$100(a4)                     	; 26f66
	move.w	#$0,$102(a4)                        	; 26f6c
	move.w	#$a0,$108(a4)                       	; 26f72
	move.w	#$a0,$10a(a4)                       	; 26f78
	move.w	#$38,$92(a4)                        	; 26f7e
	move.w	#$d0,$94(a4)                        	; 26f84
	move.w	#$2c81,$8e(a4)                      	; 26f8a
	move.w	#$2cc1,$90(a4)                      	; 26f90
	move.l	a2,d0                               	; 26f96
	move.w	d0,dat_2700e                        	; 26f98
	swap	d0                                  	; 26f9e
	move.w	d0,dat_2700a                        	; 26fa0
	swap	d0                                  	; 26fa6
	addi.l	#$28,d0                             	; 26fa8
	move.w	d0,dat_27016                        	; 26fae
	swap	d0                                  	; 26fb4
	move.w	d0,dat_27012                        	; 26fb6
	swap	d0                                  	; 26fbc
	addi.l	#$28,d0                             	; 26fbe
	move.w	d0,dat_2701e                        	; 26fc4
	swap	d0                                  	; 26fca
	move.w	d0,dat_2701a                        	; 26fcc
	swap	d0                                  	; 26fd2
	addi.l	#$28,d0                             	; 26fd4
	move.w	d0,dat_27026                        	; 26fda
	swap	d0                                  	; 26fe0
	move.w	d0,dat_27022                        	; 26fe2
	swap	d0                                  	; 26fe8
	addi.l	#$28,d0                             	; 26fea
	move.w	d0,dat_2702e                        	; 26ff0
	swap	d0                                  	; 26ff6
	move.w	d0,dat_2702a                        	; 26ff8
	swap	d0                                  	; 26ffe
	move.w	#$8380,$96(a4)                      	; 27000
	rts	                                    	; 27006

; copper list for the 4-plane screens
	section	copper_menu,data_c
dat_27008:
	dc.w	$00e0                               	; 27008

dat_2700a:
	dc.w	$0003,$00e2                         	; 2700a

dat_2700e:
	dc.w	$0000,$00e4                         	; 2700e

dat_27012:
	dc.w	$0003,$00e6                         	; 27012

dat_27016:
	dc.w	$0000,$00e8                         	; 27016

dat_2701a:
	dc.w	$0003,$00ea                         	; 2701a

dat_2701e:
	dc.w	$0000,$00ec                         	; 2701e

dat_27022:
	dc.w	$0003,$00ee                         	; 27022

dat_27026:
	dc.w	$0000,$00f0                         	; 27026

dat_2702a:
	dc.w	$0000,$00f2                         	; 2702a

dat_2702e:
	dc.w	$0000,$ffff,$fffe                   	; 2702e


	section	program,code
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

sub_27084:
	rts	                                    	; 27084

key_wait:
	moveq	#0,d0                               	; 27086
	move.b	$bfec01.l,d0                        	; 27088
	cmp.b	dat_2bae0,d0                        	; 2708e
	beq.s	key_wait                            	; 27094
	move.b	d0,dat_2bae0                        	; 27096
	btst	#$0,d0                              	; 2709c
	beq.s	key_wait                            	; 270a0
	lsr.w	#$1,d0                              	; 270a2
	rts	                                    	; 270a4

key_poll:
	moveq	#0,d0                               	; 270a6
	move.b	$bfec01.l,d0                        	; 270a8
	cmp.b	dat_2bae0,d0                        	; 270ae
	beq.w	loc_270ca                           	; 270b4
	move.b	d0,dat_2bae0                        	; 270b8
	btst	#$0,d0                              	; 270be
	beq.w	loc_270ca                           	; 270c2
	lsr.w	#$1,d0                              	; 270c6
	rts	                                    	; 270c8

loc_270ca:
	move.w	#$ffff,d0                           	; 270ca
	rts	                                    	; 270ce

key_to_ascii:
	move.l	a0,-(a7)                            	; 270d0
	lea.l	dat_2ae81,a0                        	; 270d2
	eori.w	#$7f,d0                             	; 270d8
	ext.w	d0                                  	; 270dc
	move.b	(a0,d0.w),d0                        	; 270de
	andi.w	#$ff,d0                             	; 270e2
	movea.l	(a7)+,a0                            	; 270e6
	rts	                                    	; 270e8
	dc.w	$0000                               	; 270ea

rnd_seed:
	dc.b	$01,$c5,$be                         	; 270ec

dat_270ef:
	dc.b	$29,$60                             	; 270ef

dat_270f1:
	dc.b	$6e                                 	; 270f1

; shift-register generator, result in rnd_seed
random:
	movem.l	d0-d1/a0,-(a7)                      	; 270f2
	move.b	dat_270ef(pc),d1                    	; 270f6
	lsr.b	#$3,d1                              	; 270fa
	move.b	dat_270f1(pc),d0                    	; 270fc
	eor.b	d0,d1                               	; 27100
	roxr.b	#$1,d1                              	; 27102
	lea.l	rnd_seed(pc),a0                     	; 27104
	roxl.w	(a0)+                               	; 27108
	roxl.w	(a0)+                               	; 2710a
	roxl.w	(a0)                                	; 2710c
	movem.l	(a7)+,d0-d1/a0                      	; 2710e
	rts	                                    	; 27112
