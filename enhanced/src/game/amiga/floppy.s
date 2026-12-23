; floppy.s - raw floppy driver for league saves


; the game's own floppy driver. League saves are raw sectors on a data disk, not AmigaDOS files
disk_rw:
	movem.l	d1-d3/a0-a2,-(a7)                   	; 27ea4
	lea.l	dat_2871a(pc),a2                    	; 27ea8
	move.w	d0,(a2)+                            	; 27eac
	move.w	d2,(a2)+                            	; 27eae
	move.w	d3,(a2)+                            	; 27eb0
	move.l	a0,(a2)+                            	; 27eb2
	move.l	a1,(a2)+                            	; 27eb4
	moveq	#30,d0                              	; 27eb6
	move.l	d2,d3                               	; 27eb8
	beq.w	loc_27f38                           	; 27eba
	add.l	d1,d3                               	; 27ebe
	cmp.l	#$6e0,d3                            	; 27ec0
	bgt.w	loc_27f38                           	; 27ec6
	divu.w	#$b,d1                              	; 27eca
	move.w	d1,(a2)+                            	; 27ece
	swap	d1                                  	; 27ed0
	move.w	d1,(a2)+                            	; 27ed2
	bsr.w	disk_motor_on                       	; 27ed4
	bne.s	loc_27f30                           	; 27ed8
	bsr.w	disk_fill_gap                       	; 27eda

loc_27ede:
	bsr.w	disk_read_track                     	; 27ede
	bne.s	loc_27f30                           	; 27ee2
	moveq	#0,d1                               	; 27ee4
	move.w	dat_2872a(pc),d1                    	; 27ee6
	moveq	#11,d2                              	; 27eea
	sub.l	d1,d2                               	; 27eec
	cmp.w	dat_2871c(pc),d2                    	; 27eee
	ble.s	loc_27ef8                           	; 27ef2
	move.w	dat_2871c(pc),d2                    	; 27ef4

loc_27ef8:
	move.w	dat_2871e(pc),d3                    	; 27ef8
	bpl.s	loc_27f06                           	; 27efc
	bsr.w	disk_encode_sectors                 	; 27efe
	bne.s	loc_27f30                           	; 27f02
	bra.s	loc_27f0a                           	; 27f04

loc_27f06:
	bsr.w	disk_decode_sectors                 	; 27f06

loc_27f0a:
	moveq	#0,d0                               	; 27f0a
	lea.l	dat_2871c(pc),a0                    	; 27f0c
	sub.w	d2,(a0)                             	; 27f10
	beq.s	loc_27f30                           	; 27f12
	lea.l	dat_28720(pc),a0                    	; 27f14
	move.w	d2,d0                               	; 27f18
	lsl.l	#$8,d0                              	; 27f1a
	lsl.l	#$1,d0                              	; 27f1c
	add.l	d0,(a0)                             	; 27f1e
	lea.l	dat_2872a(pc),a0                    	; 27f20
	clr.w	(a0)                                	; 27f24
	lea.l	dat_28728(pc),a0                    	; 27f26
	addi.w	#$1,(a0)                            	; 27f2a
	bra.s	loc_27ede                           	; 27f2e

loc_27f30:
	move.l	d0,-(a7)                            	; 27f30
	bsr.w	disk_motor_off                      	; 27f32
	move.l	(a7)+,d0                            	; 27f36

loc_27f38:
	tst.l	d0                                  	; 27f38
	movem.l	(a7)+,d1-d3/a0-a2                   	; 27f3a
	rts	                                    	; 27f3e

disk_fill_gap:
	movea.l	dat_28724(pc),a0                    	; 27f40
	move.w	#$1a0,d0                            	; 27f44
	move.l	#$aaaaaaaa,d1                       	; 27f48
	cmp.l	(a0),d1                             	; 27f4e
	beq.s	loc_27f58                           	; 27f50

loc_27f52:
	move.l	d1,(a0)+                            	; 27f52
	dbra	d0,loc_27f52                        	; 27f54

loc_27f58:
	rts	                                    	; 27f58

disk_read_track:
	moveq	#10,d3                              	; 27f5a

loc_27f5c:
	move.w	dat_28728(pc),d2                    	; 27f5c
	bsr.w	disk_dma_read                       	; 27f60
	bne.s	loc_27f80                           	; 27f64
	bsr.w	sub_2814c                           	; 27f66
	cmp.b	#$b,d0                              	; 27f6a
	bcs.s	loc_27f88                           	; 27f6e
	lea.l	dat_2872c(pc),a0                    	; 27f70
	move.w	dat_2871a(pc),d1                    	; 27f74
	lsl.w	#$1,d1                              	; 27f78
	move.w	#$ffff,(a0,d1.w)                    	; 27f7a

loc_27f80:
	dbra	d3,loc_27f5c                        	; 27f80
	moveq	#-1,d1                              	; 27f84
	rts	                                    	; 27f86

loc_27f88:
	moveq	#0,d1                               	; 27f88
	rts	                                    	; 27f8a

disk_encode_sectors:
	movem.l	d2-d4/a2-a3,-(a7)                   	; 27f8c
	movea.l	dat_28720(pc),a3                    	; 27f90
	move.l	d0,d3                               	; 27f94
	move.l	d1,d4                               	; 27f96

loc_27f98:
	moveq	#0,d0                               	; 27f98
	move.w	d4,d0                               	; 27f9a
	sub.b	d3,d0                               	; 27f9c
	bpl.s	loc_27fa4                           	; 27f9e
	addi.b	#$b,d0                              	; 27fa0

loc_27fa4:
	mulu.w	#$440,d0                            	; 27fa4
	movea.l	dat_28724(pc),a4                    	; 27fa8
	lea.l	$684(a4),a4                         	; 27fac
	adda.l	d0,a4                               	; 27fb0
	movea.l	a3,a0                               	; 27fb2
	move.l	#$200,d0                            	; 27fb4
	lea.l	$40(a4),a1                          	; 27fba
	bsr.w	disk_mfm_encode_blit                	; 27fbe
	lea.l	$40(a4),a0                          	; 27fc2
	move.w	#$400,d1                            	; 27fc6
	bsr.w	sub_28396                           	; 27fca
	lea.l	$38(a4),a0                          	; 27fce
	bsr.w	sub_283c0                           	; 27fd2
	lea.l	$200(a3),a3                         	; 27fd6
	addq.l	#$1,d4                              	; 27fda
	subq.l	#$1,d2                              	; 27fdc
	bne.s	loc_27f98                           	; 27fde
	moveq	#10,d3                              	; 27fe0

loc_27fe2:
	bsr.w	disk_dma_write                      	; 27fe2
	beq.s	loc_27ff2                           	; 27fe6
	cmp.l	#$1c,d0                             	; 27fe8
	dbeq	d3,loc_27fe2                        	; 27fee

loc_27ff2:
	tst.l	d0                                  	; 27ff2
	movem.l	(a7)+,d2-d4/a2-a3                   	; 27ff4
	rts	                                    	; 27ff8

disk_mfm_encode_blit:
	movem.l	d0-d3/a0-a2,-(a7)                   	; 27ffa
	lea.l	$dff000.l,a2                        	; 27ffe
	bsr.w	sub_284f2                           	; 28004
	move.w	d0,d1                               	; 28008
	lsl.w	#$2,d1                              	; 2800a
	ori.w	#$8,d1                              	; 2800c
	move.l	a0,$50(a2)                          	; 28010
	move.l	a0,$4c(a2)                          	; 28014
	move.l	a1,$54(a2)                          	; 28018
	move.w	#$1db1,$40(a2)                      	; 2801c
	move.w	#$0,$42(a2)                         	; 28022
	move.w	d1,$58(a2)                          	; 28028
	bsr.w	disk_wait_blit                      	; 2802c
	move.l	a0,$50(a2)                          	; 28030
	move.l	a1,$4c(a2)                          	; 28034
	move.l	a1,$54(a2)                          	; 28038
	move.w	#$2d8c,$40(a2)                      	; 2803c
	move.w	d1,$58(a2)                          	; 28042
	bsr.w	disk_wait_blit                      	; 28046
	move.l	a0,d2                               	; 2804a
	add.l	d0,d2                               	; 2804c
	subq.l	#$2,d2                              	; 2804e
	move.l	a1,d3                               	; 28050
	add.l	d0,d3                               	; 28052
	add.l	d0,d3                               	; 28054
	subq.l	#$2,d3                              	; 28056
	move.l	d2,$50(a2)                          	; 28058
	move.l	d2,$4c(a2)                          	; 2805c
	move.l	d3,$54(a2)                          	; 28060
	move.w	#$db1,$40(a2)                       	; 28064
	move.w	#$1002,$42(a2)                      	; 2806a
	move.w	d1,$58(a2)                          	; 28070
	bsr.w	disk_wait_blit                      	; 28074
	move.l	a1,d3                               	; 28078
	add.l	d0,d3                               	; 2807a
	move.l	a0,$50(a2)                          	; 2807c
	move.l	d3,$4c(a2)                          	; 28080
	move.l	d3,$54(a2)                          	; 28084
	move.w	#$1d8c,$40(a2)                      	; 28088
	move.w	#$0,$42(a2)                         	; 2808e
	move.w	d1,$58(a2)                          	; 28094
	bsr.w	disk_wait_blit                      	; 28098
	move.l	d0,d1                               	; 2809c
	movea.l	a1,a0                               	; 2809e
	bsr.w	sub_282ca                           	; 280a0
	adda.l	d1,a0                               	; 280a4
	bsr.w	sub_282ca                           	; 280a6
	adda.l	d1,a0                               	; 280aa
	bsr.w	sub_282ca                           	; 280ac
	movem.l	(a7)+,d0-d3/a0-a2                   	; 280b0
	rts	                                    	; 280b4

disk_decode_sectors:
	movem.l	d2-d3/a2-a3,-(a7)                   	; 280b6
	movea.l	dat_28724(pc),a2                    	; 280ba
	lea.l	$684(a2),a2                         	; 280be
	movea.l	dat_28720(pc),a3                    	; 280c2
	move.l	d0,d3                               	; 280c6
	beq.s	loc_280d2                           	; 280c8
	subi.l	#$b,d3                              	; 280ca
	neg.l	d3                                  	; 280d0

loc_280d2:
	add.l	d1,d3                               	; 280d2
	divu.w	#$b,d3                              	; 280d4
	swap	d3                                  	; 280d8
	andi.l	#$ffffffff,d3                       	; 280da

loc_280e0:
	move.l	d3,d0                               	; 280e0
	mulu.w	#$440,d0                            	; 280e2
	lea.l	$40(a2,d0.w),a0                     	; 280e6
	movea.l	a3,a1                               	; 280ea
	move.w	#$200,d0                            	; 280ec
	bsr.w	disk_mfm_decode_blit                	; 280f0
	lea.l	$200(a3),a3                         	; 280f4
	addq.b	#$1,d3                              	; 280f8
	cmp.b	#$b,d3                              	; 280fa
	blt.s	loc_28102                           	; 280fe
	moveq	#0,d3                               	; 28100

loc_28102:
	subq.l	#$1,d2                              	; 28102
	bne.s	loc_280e0                           	; 28104
	movem.l	(a7)+,d2-d3/a2-a3                   	; 28106
	rts	                                    	; 2810a

disk_mfm_decode_blit:
	move.l	a2,-(a7)                            	; 2810c
	lea.l	$dff000.l,a2                        	; 2810e
	bsr.w	sub_284f2                           	; 28114
	adda.l	d0,a0                               	; 28118
	subq.l	#$1,a0                              	; 2811a
	move.l	a0,$50(a2)                          	; 2811c
	adda.l	d0,a0                               	; 28120
	move.l	a0,$4c(a2)                          	; 28122
	adda.l	d0,a1                               	; 28126
	subq.l	#$1,a1                              	; 28128
	move.l	a1,$54(a2)                          	; 2812a
	move.w	#$1dd8,$40(a2)                      	; 2812e
	move.w	#$2,$42(a2)                         	; 28134
	lsl.w	#$2,d0                              	; 2813a
	ori.w	#$8,d0                              	; 2813c
	move.w	d0,$58(a2)                          	; 28140
	bsr.w	disk_wait_blit                      	; 28144
	movea.l	(a7)+,a2                            	; 28148
	rts	                                    	; 2814a

sub_2814c:
	movem.l	d2-d6/a2,-(a7)                      	; 2814c
	movea.l	dat_28724(pc),a0                    	; 28150
	lea.l	$684(a0),a0                         	; 28154
	movea.l	a0,a2                               	; 28158
	move.l	#$2748,d0                           	; 2815a
	bsr.w	sub_28408                           	; 28160
	cmpa.l	#$ffffffff,a0                       	; 28164
	beq.w	loc_282b2                           	; 2816a
	move.l	a0,d5                               	; 2816e
	move.l	d0,d2                               	; 28170
	addq.l	#$8,a0                              	; 28172
	bsr.w	sub_282e8                           	; 28174
	bne.w	loc_282ac                           	; 28178
	moveq	#0,d0                               	; 2817c
	move.b	d3,d0                               	; 2817e
	mulu.w	#$440,d0                            	; 28180
	movea.l	d5,a0                               	; 28184
	movea.l	a2,a1                               	; 28186
	move.l	d2,d1                               	; 28188
	move.l	d0,d4                               	; 2818a
	bsr.w	sub_2849e                           	; 2818c
	moveq	#0,d2                               	; 28190
	move.b	d3,d2                               	; 28192
	subi.l	#$b,d2                              	; 28194
	neg.l	d2                                  	; 2819a
	beq.s	loc_281c8                           	; 2819c
	add.l	d4,d5                               	; 2819e
	move.l	#$67c,d0                            	; 281a0
	movea.l	d5,a0                               	; 281a6
	addq.l	#$2,a0                              	; 281a8
	bsr.w	sub_28408                           	; 281aa
	cmpa.l	#$ffffffff,a0                       	; 281ae
	beq.w	loc_282b6                           	; 281b4
	move.l	d0,d1                               	; 281b8
	movea.l	a2,a1                               	; 281ba
	adda.l	d4,a1                               	; 281bc
	move.l	d2,d0                               	; 281be
	mulu.w	#$440,d0                            	; 281c0
	bsr.w	sub_2849e                           	; 281c4

loc_281c8:
	movea.l	a2,a0                               	; 281c8
	adda.l	d4,a0                               	; 281ca
	bsr.w	sub_282ca                           	; 281cc
	lea.l	$2ec0(a2),a0                        	; 281d0
	move.w	#$aaa8,d0                           	; 281d4
	btst	#$0,-$1(a0)                         	; 281d8
	beq.s	loc_281e4                           	; 281de
	bclr	#$f,d0                              	; 281e0

loc_281e4:
	move.w	d0,(a0)                             	; 281e4
	move.w	#$aaaa,(a2)                         	; 281e6
	moveq	#0,d4                               	; 281ea
	moveq	#11,d2                              	; 281ec
	move.w	d3,d5                               	; 281ee
	lsr.w	#$8,d5                              	; 281f0

loc_281f2:
	cmpi.l	#$2aaaaaaa,(a2,d4.w)                	; 281f2
	beq.s	loc_28208                           	; 281fa
	cmpi.l	#$aaaaaaaa,(a2,d4.w)                	; 281fc
	bne.w	loc_282ba                           	; 28204

loc_28208:
	cmpi.l	#$44894489,$4(a2,d4.w)              	; 28208
	bne.w	loc_282ba                           	; 28210
	lea.l	$8(a2,d4.w),a0                      	; 28214
	moveq	#40,d1                              	; 28218
	bsr.w	sub_28396                           	; 2821a
	move.l	d0,d6                               	; 2821e
	lea.l	$30(a2,d4.w),a0                     	; 28220
	bsr.w	sub_28380                           	; 28224
	cmp.l	d6,d0                               	; 28228
	bne.w	loc_282be                           	; 2822a
	lea.l	$8(a2,d4.w),a0                      	; 2822e
	bsr.w	sub_28380                           	; 28232
	move.l	d0,d1                               	; 28236
	rol.l	#$8,d1                              	; 28238
	cmp.b	#$ff,d1                             	; 2823a
	bne.w	loc_282c2                           	; 2823e
	rol.l	#$8,d1                              	; 28242
	move.w	dat_28728(pc),d0                    	; 28244
	cmp.b	d0,d1                               	; 28248
	bne.s	loc_282c2                           	; 2824a
	rol.l	#$8,d1                              	; 2824c
	cmp.b	d5,d1                               	; 2824e
	bne.s	loc_282c2                           	; 28250
	rol.l	#$8,d1                              	; 28252
	move.l	d1,d0                               	; 28254
	move.b	d2,d0                               	; 28256
	lea.l	$8(a2,d4.w),a0                      	; 28258
	bsr.w	sub_283c0                           	; 2825c
	lea.l	$8(a2,d4.w),a0                      	; 28260
	moveq	#40,d1                              	; 28264
	bsr.w	sub_28396                           	; 28266
	lea.l	$30(a2,d4.w),a0                     	; 2826a
	bsr.w	sub_283c0                           	; 2826e
	lea.l	$40(a2,d4.w),a0                     	; 28272
	move.w	#$400,d1                            	; 28276
	bsr.w	sub_28396                           	; 2827a
	move.l	d0,d6                               	; 2827e
	lea.l	$38(a2,d4.w),a0                     	; 28280
	bsr.w	sub_28380                           	; 28284
	cmp.l	d6,d0                               	; 28288
	bne.s	loc_282c6                           	; 2828a
	subq.l	#$1,d2                              	; 2828c
	addq.b	#$1,d5                              	; 2828e
	cmp.b	#$b,d5                              	; 28290
	blt.s	loc_28298                           	; 28294
	moveq	#0,d5                               	; 28296

loc_28298:
	addi.w	#$440,d4                            	; 28298
	cmp.w	#$2ec0,d4                           	; 2829c
	bne.w	loc_281f2                           	; 282a0
	move.l	d3,d1                               	; 282a4
	lsr.l	#$8,d1                              	; 282a6
	moveq	#0,d0                               	; 282a8
	move.b	d1,d0                               	; 282aa

loc_282ac:
	movem.l	(a7)+,d2-d6/a2                      	; 282ac
	rts	                                    	; 282b0

loc_282b2:
	moveq	#21,d0                              	; 282b2
	bra.s	loc_282ac                           	; 282b4

loc_282b6:
	moveq	#26,d0                              	; 282b6
	bra.s	loc_282ac                           	; 282b8

loc_282ba:
	moveq	#22,d0                              	; 282ba
	bra.s	loc_282ac                           	; 282bc

loc_282be:
	moveq	#24,d0                              	; 282be
	bra.s	loc_282ac                           	; 282c0

loc_282c2:
	moveq	#23,d0                              	; 282c2
	bra.s	loc_282ac                           	; 282c4

loc_282c6:
	moveq	#25,d0                              	; 282c6
	bra.s	loc_282ac                           	; 282c8

sub_282ca:
	move.b	(a0),d0                             	; 282ca
	btst	#$0,-$1(a0)                         	; 282cc
	bne.s	loc_282e0                           	; 282d2
	btst	#$6,d0                              	; 282d4
	bne.s	loc_282e6                           	; 282d8
	bset	#$7,d0                              	; 282da
	bra.s	loc_282e4                           	; 282de

loc_282e0:
	bclr	#$7,d0                              	; 282e0

loc_282e4:
	move.b	d0,(a0)                             	; 282e4

loc_282e6:
	rts	                                    	; 282e6

sub_282e8:
	link.w	a4,#$fff0                           	; 282e8
	moveq	#9,d4                               	; 282ec
	moveq	#0,d6                               	; 282ee
	tst.l	d2                                  	; 282f0
	bne.s	loc_2831a                           	; 282f2
	move.l	0(a0),-$8(a4)                       	; 282f4
	move.l	$4(a0),-$4(a4)                      	; 282fa
	move.l	#$55555555,d1                       	; 28300

loc_28306:
	move.l	(a0)+,d0                            	; 28306
	and.l	d1,d0                               	; 28308
	eor.l	d0,d6                               	; 2830a
	dbra	d4,loc_28306                        	; 2830c
	move.l	(a0)+,-$10(a4)                      	; 28310
	move.l	(a0),-$c(a4)                        	; 28314
	bra.s	loc_2834e                           	; 28318

loc_2831a:
	bsr.w	sub_283b0                           	; 2831a
	move.l	d0,-$8(a4)                          	; 2831e
	bsr.w	sub_283b0                           	; 28322
	move.l	d0,-$4(a4)                          	; 28326
	movea.l	d5,a0                               	; 2832a
	addq.l	#$8,a0                              	; 2832c

loc_2832e:
	bsr.w	sub_283b0                           	; 2832e
	andi.l	#$55555555,d0                       	; 28332
	eor.l	d0,d6                               	; 28338
	dbra	d4,loc_2832e                        	; 2833a
	bsr.w	sub_283b0                           	; 2833e
	move.l	d0,-$10(a4)                         	; 28342
	bsr.w	sub_283b0                           	; 28346
	move.l	d0,-$c(a4)                          	; 2834a

loc_2834e:
	lea.l	-$10(a4),a0                         	; 2834e
	bsr.w	sub_28380                           	; 28352
	cmp.l	d0,d6                               	; 28356
	bne.s	loc_2837c                           	; 28358
	lea.l	-$8(a4),a0                          	; 2835a
	bsr.w	sub_28380                           	; 2835e
	move.l	d0,d3                               	; 28362
	rol.l	#$8,d0                              	; 28364
	cmp.b	#$ff,d0                             	; 28366
	bne.s	loc_2837c                           	; 2836a
	rol.l	#$8,d0                              	; 2836c
	move.w	dat_28728(pc),d1                    	; 2836e
	cmp.b	d0,d1                               	; 28372
	bne.s	loc_2837c                           	; 28374
	moveq	#0,d0                               	; 28376

loc_28378:
	unlk	a4                                  	; 28378
	rts	                                    	; 2837a

loc_2837c:
	moveq	#27,d0                              	; 2837c
	bra.s	loc_28378                           	; 2837e

sub_28380:
	move.l	(a0)+,d0                            	; 28380
	move.l	(a0)+,d1                            	; 28382
	andi.l	#$55555555,d0                       	; 28384
	andi.l	#$55555555,d1                       	; 2838a
	lsl.l	#$1,d0                              	; 28390
	or.l	d1,d0                               	; 28392
	rts	                                    	; 28394

sub_28396:
	move.l	d2,-(a7)                            	; 28396
	lsr.w	#$2,d1                              	; 28398
	subq.w	#$1,d1                              	; 2839a
	moveq	#0,d0                               	; 2839c

loc_2839e:
	move.l	(a0)+,d2                            	; 2839e
	eor.l	d2,d0                               	; 283a0
	dbra	d1,loc_2839e                        	; 283a2
	andi.l	#$55555555,d0                       	; 283a6
	move.l	(a7)+,d2                            	; 283ac
	rts	                                    	; 283ae

sub_283b0:
	move.l	(a0)+,d0                            	; 283b0
	move.w	(a0),d1                             	; 283b2
	moveq	#16,d3                              	; 283b4
	sub.l	d2,d3                               	; 283b6
	lsl.l	d3,d0                               	; 283b8
	lsr.w	d2,d1                               	; 283ba
	or.w	d1,d0                               	; 283bc
	rts	                                    	; 283be

sub_283c0:
	movem.l	d2-d3,-(a7)                         	; 283c0
	move.l	d0,d3                               	; 283c4
	lsr.l	#$1,d0                              	; 283c6
	bsr.w	sub_283dc                           	; 283c8
	move.l	d3,d0                               	; 283cc
	bsr.w	sub_283dc                           	; 283ce
	bsr.w	sub_282ca                           	; 283d2
	movem.l	(a7)+,d2-d3                         	; 283d6
	rts	                                    	; 283da

sub_283dc:
	andi.l	#$55555555,d0                       	; 283dc
	move.l	d0,d2                               	; 283e2
	eori.l	#$55555555,d2                       	; 283e4
	move.l	d2,d1                               	; 283ea
	lsl.l	#$1,d2                              	; 283ec
	lsr.l	#$1,d1                              	; 283ee
	bset	#$1f,d1                             	; 283f0
	and.l	d2,d1                               	; 283f4
	or.l	d1,d0                               	; 283f6
	btst	#$0,-$1(a0)                         	; 283f8
	beq.s	loc_28404                           	; 283fe
	bclr	#$1f,d0                             	; 28400

loc_28404:
	move.l	d0,(a0)+                            	; 28404
	rts	                                    	; 28406

sub_28408:
	movem.l	d2-d4/a2,-(a7)                      	; 28408
	move.w	#$aaaa,d3                           	; 2840c
	move.w	#$5555,d4                           	; 28410
	movea.l	a0,a2                               	; 28414
	adda.l	d0,a2                               	; 28416

loc_28418:
	move.w	(a0)+,d2                            	; 28418
	cmp.w	d3,d2                               	; 2841a
	beq.s	loc_28428                           	; 2841c
	cmp.w	d4,d2                               	; 2841e
	beq.s	loc_28430                           	; 28420
	cmpa.l	a0,a2                               	; 28422
	bhi.s	loc_28418                           	; 28424
	bra.s	loc_28456                           	; 28426

loc_28428:
	moveq	#14,d0                              	; 28428
	lea.l	dat_2847e(pc),a1                    	; 2842a
	bra.s	loc_28436                           	; 2842e

loc_28430:
	moveq	#15,d0                              	; 28430
	lea.l	dat_2845e(pc),a1                    	; 28432

loc_28436:
	cmpa.l	a0,a2                               	; 28436
	bls.s	loc_28456                           	; 28438
	move.w	(a0)+,d1                            	; 2843a
	cmp.w	d2,d1                               	; 2843c
	beq.s	loc_28436                           	; 2843e
	subq.l	#$2,a0                              	; 28440
	move.l	(a0),d1                             	; 28442

loc_28444:
	cmp.l	(a1)+,d1                            	; 28444
	beq.s	loc_2844e                           	; 28446
	subq.l	#$2,d0                              	; 28448
	bge.s	loc_28444                           	; 2844a
	bra.s	loc_28418                           	; 2844c

loc_2844e:
	subq.l	#$4,a0                              	; 2844e

loc_28450:
	movem.l	(a7)+,d2-d4/a2                      	; 28450
	rts	                                    	; 28454

loc_28456:
	moveq	#-1,d0                              	; 28456
	movea.l	d0,a0                               	; 28458
	bra.s	loc_28450                           	; 2845a
	dc.w	$4e75                               	; 2845c

dat_2845e:
	dc.w	$2244,$a244,$4891,$2891,$5224,$4a24,$5489,$1289	; 2845e
	dc.w	$5522,$44a2,$5548,$9128,$5552,$244a,$5554,$8912	; 2846e

dat_2847e:
	dc.w	$9122,$5122,$a448,$9448,$a912,$2512,$aa44,$8944	; 2847e
	dc.w	$aa91,$2251,$aaa4,$4894,$aaa9,$1225,$4489,$4489	; 2848e

sub_2849e:
	tst.l	d1                                  	; 2849e
	beq.s	sub_284b0                           	; 284a0
	subq.l	#$2,a1                              	; 284a2
	addq.l	#$2,d0                              	; 284a4
	move.w	(a1),-(a7)                          	; 284a6
	bsr.w	sub_284b0                           	; 284a8
	move.w	(a7)+,(a1)                          	; 284ac
	rts	                                    	; 284ae

sub_284b0:
	move.l	a2,-(a7)                            	; 284b0
	lea.l	$dff000.l,a2                        	; 284b2
	bsr.w	sub_284f2                           	; 284b8
	move.l	a0,$4c(a2)                          	; 284bc
	move.l	a1,$54(a2)                          	; 284c0
	move.w	#$5cc,$40(a2)                       	; 284c4
	ror.w	#$4,d1                              	; 284ca
	move.w	d1,$42(a2)                          	; 284cc
	addi.w	#$3f,d0                             	; 284d0
	andi.w	#$ffc0,d0                           	; 284d4
	ori.w	#$20,d0                             	; 284d8
	move.w	d0,$58(a2)                          	; 284dc
	bsr.w	disk_wait_blit                      	; 284e0
	movea.l	(a7)+,a2                            	; 284e4
	rts	                                    	; 284e6

disk_wait_blit:
	tst.b	$2(a2)					; the busy flag can lag BLTSIZE: read once and ignore
.busy:
	btst	#$6,$2(a2)                          	; 284e8
	bne.s	.busy                               	; 284ee
	rts	                                    	; 284f0

sub_284f2:
	move.l	#$ffffffff,$44(a2)                  	; 284f2
	move.w	#$5555,$70(a2)                      	; 284fa
	clr.w	$64(a2)                             	; 28500
	clr.w	$62(a2)                             	; 28504
	clr.w	$66(a2)                             	; 28508
	rts	                                    	; 2850c

disk_dma_read:
	bsr.w	disk_seek                           	; 2850e
	bne.s	loc_28554                           	; 28512
	lea.l	$dff000.l,a0                        	; 28514
	move.w	#$4000,$24(a0)                      	; 2851a
	movea.l	dat_28724(pc),a1                    	; 28520
	lea.l	$684(a1),a1                         	; 28524
	move.l	a1,$20(a0)                          	; 28528
	move.w	#$6600,$9e(a0)                      	; 2852c
	move.w	#$9100,$9e(a0)                      	; 28532
	move.w	#$8010,$96(a0)                      	; 28538
	move.w	#$2,$9c(a0)                         	; 2853e
	move.w	#$9cbe,$24(a0)                      	; 28544
	move.w	#$9cbe,$24(a0)                      	; 2854a
	bsr.w	disk_wait_dma                       	; 28550

loc_28554:
	rts	                                    	; 28554

disk_dma_write:
	bsr.w	sub_286d0                           	; 28556
	moveq	#28,d0                              	; 2855a
	btst	#$3,$bfe001.l                       	; 2855c
	beq.s	loc_285a0                           	; 28564
	lea.l	$dff000.l,a0                        	; 28566
	move.w	#$4000,$24(a0)                      	; 2856c
	move.l	dat_28724(pc),$20(a0)               	; 28572
	move.w	#$6600,$9e(a0)                      	; 28578
	move.w	#$8100,$9e(a0)                      	; 2857e
	move.w	#$8010,$96(a0)                      	; 28584
	move.w	#$2,$9c(a0)                         	; 2858a
	move.w	#$daa8,$24(a0)                      	; 28590
	move.w	#$daa8,$24(a0)                      	; 28596
	bsr.w	disk_wait_dma                       	; 2859c

loc_285a0:
	tst.l	d0                                  	; 285a0
	rts	                                    	; 285a2

; wait for the disk DMA to finish, at most 2.5 s (counted in raster lines; the original counted CPU loops)
disk_wait_dma:
	move.l	d2,-(a7)
	move.w	#39300,d0
.line:
	move.b	$dff006.l,d2
.same:
	move.w	$1e(a0),d1				; INTREQR
	btst	#1,d1					; DSKBLK
	bne.s	.done
	cmp.b	$dff006.l,d2
	beq.s	.same
	subq.w	#1,d0
	bne.s	.line
	move.l	(a7)+,d2
	move.w	#$4000,$24(a0)
	moveq	#-1,d0
	rts
.done:
	move.l	(a7)+,d2
	move.w	#$2,$9c(a0)                         	; 285c2
	move.w	#$4000,$24(a0)                      	; 285c8
	moveq	#0,d0                               	; 285ce
	rts	                                    	; 285d0

disk_motor_off:
	moveq	#-1,d1                              	; 285d2

sub_285d4:
	move.b	d1,$bfd100.l                        	; 285d4
	move.w	dat_2871a(pc),d0                    	; 285da
	addq.l	#$3,d0                              	; 285de
	bclr	d0,d1                               	; 285e0
	move.b	d1,$bfd100.l                        	; 285e2
	rts	                                    	; 285e8

disk_motor_on:
	moveq	#-1,d1                              	; 285ea
	move.b	d1,$bfd100.l                        	; 285ec
	bclr	#$7,d1                              	; 285f2
	bsr.s	sub_285d4                           	; 285f6
	move.l	#$30d40,d0                          	; 285f8
	bsr.w	disk_delay                           	; 285fe
	move.w	#$c350,d0                           	; 28602

loc_28606:
	btst	#$5,$bfe001.l                       	; 28606
	beq.s	loc_28618                           	; 2860e
	dbra	d0,loc_28606                        	; 28610
	moveq	#34,d0                              	; 28614
	rts	                                    	; 28616

loc_28618:
	moveq	#0,d0                               	; 28618
	rts	                                    	; 2861a

disk_seek:
	movem.l	d2-d3,-(a7)                         	; 2861c
	move.l	d2,d3                               	; 28620
	bsr.w	sub_286d0                           	; 28622
	moveq	#0,d0                               	; 28626
	move.w	dat_2871a(pc),d0                    	; 28628
	lsl.w	#$1,d0                              	; 2862c
	lea.l	dat_2872c(pc),a0                    	; 2862e
	move.w	(a0,d0.w),d0                        	; 28632
	tst.w	d0                                  	; 28636
	bpl.s	loc_28640                           	; 28638
	bsr.w	disk_seek_track0                    	; 2863a
	bne.s	loc_2866c                           	; 2863e

loc_28640:
	lsr.l	#$1,d0                              	; 28640
	lsr.l	#$1,d2                              	; 28642
	moveq	#1,d1                               	; 28644
	sub.l	d0,d2                               	; 28646
	beq.s	loc_28658                           	; 28648
	bpl.s	loc_28650                           	; 2864a
	moveq	#-1,d1                              	; 2864c
	neg.l	d2                                  	; 2864e

loc_28650:
	bsr.w	disk_step                           	; 28650
	subq.l	#$1,d2                              	; 28654
	bne.s	loc_28650                           	; 28656

loc_28658:
	move.w	dat_2871a(pc),d0                    	; 28658
	lsl.w	#$1,d0                              	; 2865c
	lea.l	dat_2872c(pc),a0                    	; 2865e
	move.w	d3,(a0,d0.w)                        	; 28662
	bsr.w	sub_286d0                           	; 28666
	moveq	#0,d0                               	; 2866a

loc_2866c:
	movem.l	(a7)+,d2-d3                         	; 2866c
	rts	                                    	; 28670

disk_seek_track0:
	movem.l	d2,-(a7)                            	; 28672
	moveq	#85,d2                              	; 28676

loc_28678:
	btst	#$4,$bfe001.l                       	; 28678
	beq.s	loc_28690                           	; 28680
	moveq	#-1,d1                              	; 28682
	bsr.w	disk_step                           	; 28684
	dbra	d2,loc_28678                        	; 28688
	moveq	#30,d0                              	; 2868c
	bra.s	loc_286a0                           	; 2868e

loc_28690:
	move.w	dat_2871a(pc),d0                    	; 28690
	lsl.w	#$1,d0                              	; 28694
	lea.l	dat_2872c(pc),a0                    	; 28696
	clr.w	(a0,d0.w)                           	; 2869a
	moveq	#0,d0                               	; 2869e

loc_286a0:
	movem.l	(a7)+,d2                            	; 286a0
	rts	                                    	; 286a4

disk_step:
	bsr.w	sub_286e6                           	; 286a6
	tst.b	d1                                  	; 286aa
	bmi.s	loc_286b2                           	; 286ac
	bclr	#$1,d0                              	; 286ae

loc_286b2:
	bclr	#$0,d0                              	; 286b2
	move.b	d0,$bfd100.l                        	; 286b6
	bset	#$0,d0                              	; 286bc
	move.b	d0,$bfd100.l                        	; 286c0
	move.l	#$bb8,d0                            	; 286c6
	bsr.s	disk_delay                           	; 286cc
	rts	                                    	; 286ce

sub_286d0:
	bsr.w	sub_286e6                           	; 286d0
	move.b	d0,$bfd100.l                        	; 286d4
	move.l	#$3a98,d0                           	; 286da

; wait D0 * 2.54 us, the time one turn of the original SUBQ/BNE loop took on a 7 MHz 68000.
; Counted in raster lines (63.6 us = 25 turns), so it is the same on every CPU.
disk_delay:
	move.l	d1,-(a7)
	divu.w	#25,d0
	addq.w	#1,d0
.line:
	move.b	$dff006.l,d1
.same:
	cmp.b	$dff006.l,d1
	beq.s	.same
	subq.w	#1,d0
	bne.s	.line
	move.l	(a7)+,d1
	rts

sub_286e6:
	movem.w	d1-d2,-(a7)                         	; 286e6
	move.w	dat_2871a(pc),d0                    	; 286ea
	move.b	$bfd100.l,d2                        	; 286ee
	ori.b	#$7f,d2                             	; 286f4
	addi.b	#$3,d0                              	; 286f8
	bclr	d0,d2                               	; 286fc
	subi.b	#$3,d0                              	; 286fe
	lsl.w	#$1,d0                              	; 28702
	move.w	dat_2872c(pc,d0.w),d1               	; 28704
	btst	#$0,d1                              	; 28708
	beq.s	loc_28712                           	; 2870c
	bclr	#$2,d2                              	; 2870e

loc_28712:
	move.b	d2,d0                               	; 28712
	movem.w	(a7)+,d1-d2                         	; 28714
	rts	                                    	; 28718
