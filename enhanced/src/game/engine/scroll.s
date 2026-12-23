; scroll.s - scrolling, tiles, display set-up, camera


; waits for line 268 ($10C), moves the view by D0,D1 (16.16), draws the tile column/row that came into view, patches the copper list
scroll_sync:
	cmpi.b	#$c,$dff006.l                       	; 1e1be
	bne.s	scroll_sync                         	; 1e1c6
	cmpi.b	#$1,$dff005.l                       	; 1e1c8
	bne.s	scroll_sync                         	; 1e1d0
	move.w	view_x,d2                           	; 1e1d2
	move.w	view_y,d3                           	; 1e1d8
	add.l	d0,view_x                           	; 1e1de
	bpl.w	loc_1e1f2                           	; 1e1e4
	clr.l	view_x                              	; 1e1e8
	bra.w	loc_1e214                           	; 1e1ee

loc_1e1f2:
	move.w	dat_2b3c8,d7                        	; 1e1f2
	lsl.w	#$4,d7                              	; 1e1f8
	subi.w	#$140,d7                            	; 1e1fa
	cmp.w	view_x,d7                           	; 1e1fe
	bgt.w	loc_1e214                           	; 1e204
	subq.w	#$1,d7                              	; 1e208
	swap	d7                                  	; 1e20a
	clr.w	d7                                  	; 1e20c
	move.l	d7,view_x                           	; 1e20e

loc_1e214:
	move.l	view_y,d7                           	; 1e214
	add.l	d1,d7                               	; 1e21a
	bpl.w	loc_1e226                           	; 1e21c
	clr.l	d7                                  	; 1e220
	bra.w	loc_1e244                           	; 1e222

loc_1e226:
	move.w	dat_2b3ca,d6                        	; 1e226
	lsl.w	#$4,d6                              	; 1e22c
	subi.w	#$e0,d6                             	; 1e22e
	swap	d6                                  	; 1e232
	clr.w	d6                                  	; 1e234
	cmp.l	d6,d7                               	; 1e236
	blt.w	loc_1e244                           	; 1e238
	subi.l	#$10000,d6                          	; 1e23c
	move.l	d6,d7                               	; 1e242

loc_1e244:
	move.w	view_x,d4                           	; 1e244
	move.l	d7,d5                               	; 1e24a
	swap	d5                                  	; 1e24c
	andi.w	#$fff0,d2                           	; 1e24e
	andi.w	#$fff0,d3                           	; 1e252
	andi.w	#$fff0,d4                           	; 1e256
	andi.w	#$fff0,d5                           	; 1e25a
	cmp.w	d2,d4                               	; 1e25e
	beq.w	loc_1e348                           	; 1e260
	blt.w	loc_1e2de                           	; 1e264
	move.l	#$2a,d6                             	; 1e268
	move.w	view_x,d2                           	; 1e26e
	move.w	view_y,d4                           	; 1e274
	asr.w	#$4,d2                              	; 1e27a
	asr.w	#$4,d4                              	; 1e27c
	addi.w	#$14,d2                             	; 1e27e
	jsr	draw_tile_column                    	; 1e282
	addq.l	#$2,dat_2b4c4                       	; 1e288
	addq.l	#$2,dat_2b4c8                       	; 1e28e
	addq.l	#$2,dat_2b4cc                       	; 1e294
	move.l	dat_2b4c8,d4                        	; 1e29a
	move.w	d4,dat_2a7bc                        	; 1e2a0
	swap	d4                                  	; 1e2a6
	move.w	d4,dat_2a7b8                        	; 1e2a8
	swap	d4                                  	; 1e2ae
	addi.l	#$2a,d4                             	; 1e2b0
	move.w	d4,dat_2a7c4                        	; 1e2b6
	swap	d4                                  	; 1e2bc
	move.w	d4,dat_2a7c0                        	; 1e2be
	swap	d4                                  	; 1e2c4
	addi.l	#$2a,d4                             	; 1e2c6
	move.w	d4,dat_2a7cc                        	; 1e2cc
	swap	d4                                  	; 1e2d2
	move.w	d4,dat_2a7c8                        	; 1e2d4
	bra.w	loc_1e348                           	; 1e2da

loc_1e2de:
	subq.l	#$2,dat_2b4c4                       	; 1e2de
	subq.l	#$2,dat_2b4c8                       	; 1e2e4
	subq.l	#$2,dat_2b4cc                       	; 1e2ea
	move.w	view_x,d2                           	; 1e2f0
	move.w	view_y,d4                           	; 1e2f6
	asr.w	#$4,d2                              	; 1e2fc
	asr.w	#$4,d4                              	; 1e2fe
	moveq	#0,d6                               	; 1e300
	jsr	draw_tile_column                    	; 1e302
	move.l	dat_2b4c8,d4                        	; 1e308
	move.w	d4,dat_2a7bc                        	; 1e30e
	swap	d4                                  	; 1e314
	move.w	d4,dat_2a7b8                        	; 1e316
	swap	d4                                  	; 1e31c
	addi.l	#$2a,d4                             	; 1e31e
	move.w	d4,dat_2a7c4                        	; 1e324
	swap	d4                                  	; 1e32a
	move.w	d4,dat_2a7c0                        	; 1e32c
	swap	d4                                  	; 1e332
	addi.l	#$2a,d4                             	; 1e334
	move.w	d4,dat_2a7cc                        	; 1e33a
	swap	d4                                  	; 1e340
	move.w	d4,dat_2a7c8                        	; 1e342

loc_1e348:
	move.l	d7,view_y                           	; 1e348
	cmp.w	d3,d5                               	; 1e34e
	beq.w	loc_1e3da                           	; 1e350
	blt.w	loc_1e3a0                           	; 1e354
	move.w	view_x,d2                           	; 1e358
	move.w	view_y,d4                           	; 1e35e
	asr.w	#$4,d2                              	; 1e364
	asr.w	#$4,d4                              	; 1e366
	addi.w	#$e,d4                              	; 1e368
	jsr	draw_tile_row                       	; 1e36c
	addi.l	#$7e0,dat_2b4c4                     	; 1e372
	movea.l	dat_2b4cc,a1                        	; 1e37c
	adda.l	#$7620,a1                           	; 1e382
	cmpa.l	dat_2b4c4,a1                        	; 1e388
	bgt.w	loc_1e39c                           	; 1e38e
	subi.l	#$7620,dat_2b4c4                    	; 1e392

loc_1e39c:
	bra.w	loc_1e3da                           	; 1e39c

loc_1e3a0:
	subi.l	#$7e0,dat_2b4c4                     	; 1e3a0
	movea.l	dat_2b4cc,a1                        	; 1e3aa
	cmpa.l	dat_2b4c4,a1                        	; 1e3b0
	ble.w	loc_1e3c4                           	; 1e3b6
	addi.l	#$7620,dat_2b4c4                    	; 1e3ba

loc_1e3c4:
	move.w	view_x,d2                           	; 1e3c4
	move.w	view_y,d4                           	; 1e3ca
	asr.w	#$4,d2                              	; 1e3d0
	asr.w	#$4,d4                              	; 1e3d2
	jsr	draw_tile_row                       	; 1e3d4

loc_1e3da:
	move.w	view_x,d2                           	; 1e3da
	andi.w	#$f,d2                              	; 1e3e0
	move.w	#$f,d4                              	; 1e3e4
	sub.w	d2,d4                               	; 1e3e8
	move.w	d4,dat_2a750                        	; 1e3ea
	move.w	view_y,d3                           	; 1e3f0
	andi.w	#$f,d3                              	; 1e3f6
	mulu.w	#$7e,d3                             	; 1e3fa
	add.l	dat_2b4c4,d3                        	; 1e3fe
	move.w	d3,dat_2a758                        	; 1e404
	swap	d3                                  	; 1e40a
	move.w	d3,dat_2a754                        	; 1e40c
	swap	d3                                  	; 1e412
	addi.l	#$2a,d3                             	; 1e414
	move.w	d3,dat_2a760                        	; 1e41a
	swap	d3                                  	; 1e420
	move.w	d3,dat_2a75c                        	; 1e422
	swap	d3                                  	; 1e428
	addi.l	#$2a,d3                             	; 1e42a
	move.w	d3,dat_2a768                        	; 1e430
	swap	d3                                  	; 1e436
	move.w	d3,dat_2a764                        	; 1e438
	move.w	view_y,d3                           	; 1e43e
	ext.l	d3                                  	; 1e444
	divu.w	#$f0,d3                             	; 1e446
	swap	d3                                  	; 1e44a
	move.w	#$f0,d2                             	; 1e44c
	sub.w	d3,d2                               	; 1e450
	addi.w	#$2c,d2                             	; 1e452
	cmpi.w	#$10c,d2                            	; 1e456
	bge.w	loc_1e4da                           	; 1e45a
	cmpi.w	#$100,d2                            	; 1e45e
	blt.w	loc_1e4a0                           	; 1e462
	move.b	#$ff,dat_2a7ae                      	; 1e466
	move.b	d2,dat_2a7b2                        	; 1e46e
	move.b	#$e1,dat_2a7af                      	; 1e474
	move.b	#$0,dat_2a7d2                       	; 1e47c
	move.b	#$c,dat_2a7ce                       	; 1e484
	move.b	#$1,dat_2a7cf                       	; 1e48c
	move.w	#$86,dat_2a7aa                      	; 1e494
	bra.w	loc_1e4fa                           	; 1e49c

loc_1e4a0:
	move.b	#$0,dat_2a7b2                       	; 1e4a0
	move.b	d2,dat_2a7ae                        	; 1e4a8
	move.b	#$1,dat_2a7af                       	; 1e4ae
	move.b	#$c,dat_2a7d2                       	; 1e4b6
	move.b	#$e1,dat_2a7cf                      	; 1e4be
	move.b	#$ff,dat_2a7ce                      	; 1e4c6
	move.w	#$86,dat_2a7aa                      	; 1e4ce
	bra.w	loc_1e4fa                           	; 1e4d6

loc_1e4da:
	move.b	#$c,dat_2a7d2                       	; 1e4da
	move.b	#$e1,dat_2a7cf                      	; 1e4e2
	move.b	#$ff,dat_2a7ce                      	; 1e4ea
	move.w	#$88,dat_2a7aa                      	; 1e4f2

loc_1e4fa:
	cmpi.w	#$2b8,view_y                        	; 1e4fa
	bgt.w	loc_1e518                           	; 1e502
	move.w	#$2c7,d0                            	; 1e506
	move.w	#$44,d1                             	; 1e50a
	move.w	#$19,d2                             	; 1e50e
	moveq	#0,d3                               	; 1e512
	bra.w	loc_1e526                           	; 1e514

loc_1e518:
	move.w	#$2c7,d0                            	; 1e518
	move.w	#$5cc,d1                            	; 1e51c
	move.w	#$28,d2                             	; 1e520
	moveq	#-1,d3                              	; 1e524

loc_1e526:
	sub.w	view_x,d0                           	; 1e526
	bmi.w	loc_1e55a                           	; 1e52c
	cmpi.w	#$1c0,d0                            	; 1e530
	bgt.w	loc_1e55a                           	; 1e534
	sub.w	view_y,d1                           	; 1e538
	bmi.w	loc_1e55a                           	; 1e53e
	cmpi.w	#$140,d1                            	; 1e542
	bgt.w	loc_1e55a                           	; 1e546
	move.w	#$8020,$dff096.l                    	; 1e54a
	jsr	sub_1e7e0                           	; 1e552
	rts	                                    	; 1e558

loc_1e55a:
	move.w	#$20,$dff096.l                      	; 1e55a
	rts	                                    	; 1e562

sub_1e564:
	btst	#$7,$bfe001.l                       	; 1e564
	rts	                                    	; 1e56c

sub_1e56e:
	clr.l	d0                                  	; 1e56e
	clr.l	d1                                  	; 1e570
	move.w	$dff00c.l,d2                        	; 1e572
	btst	#$1,d2                              	; 1e578
	beq.w	loc_1e586                           	; 1e57c
	move.l	#$40000,d0                          	; 1e580

loc_1e586:
	btst	#$9,d2                              	; 1e586
	beq.w	loc_1e594                           	; 1e58a
	move.l	#$fffc0000,d0                       	; 1e58e

loc_1e594:
	move.w	d2,d3                               	; 1e594
	lsr.w	#$1,d2                              	; 1e596
	eor.w	d3,d2                               	; 1e598
	btst	#$0,d2                              	; 1e59a
	beq.w	loc_1e5a8                           	; 1e59e
	move.l	#$40000,d1                          	; 1e5a2

loc_1e5a8:
	btst	#$8,d2                              	; 1e5a8
	beq.w	loc_1e5b6                           	; 1e5ac
	move.l	#$fffc0000,d1                       	; 1e5b0

loc_1e5b6:
	rts	                                    	; 1e5b6

loc_1e5b8:
	lea.l	chip_heap,a5                        	; 1e5b8
	jsr	dos_open_library                    	; 1e5be
	jsr	load_pitch                          	; 1e5c4
	jsr	display_init                        	; 1e5ca

loc_1e5d0:
	move.w	#$20,$96(a0)                        	; 1e5d0
	jsr	sub_1e56e(pc)                       	; 1e5d6
	jsr	scroll_sync(pc)                     	; 1e5da
	jsr	sub_1e564(pc)                       	; 1e5de
	bne.s	loc_1e5d0                           	; 1e5e2

loc_1e5e4:
	jsr	camera_update                       	; 1e5e4
	jsr	sub_1e564(pc)                       	; 1e5ea
	beq.s	loc_1e5e4                           	; 1e5ee

loc_1e5f0:
	jsr	camera_update                       	; 1e5f0
	jsr	sub_1e564(pc)                       	; 1e5f6
	bne.s	loc_1e5f0                           	; 1e5fa
	rts	                                    	; 1e5fc

; PITCH.DAT = width.w, height.w, then width*height tile numbers (1-based). Tiles are 16x16 from FBGRAPH4.IFF
load_pitch:
	move.l	#$3ed,d2                            	; 1e5fe
	lea.l	dat_2a2d3,a2                        	; 1e604
	move.l	a2,d1                               	; 1e60a
	jsr	dos_open                            	; 1e60c
	move.l	d0,dat_2b3a8                        	; 1e612
	move.l	a5,d2                               	; 1e618
	move.l	#$7530,d3                           	; 1e61a
	move.l	dat_2b3a8,d1                        	; 1e620
	jsr	dos_read                            	; 1e626
	move.l	dat_2b3a8,d1                        	; 1e62c
	jsr	dos_close                           	; 1e632
	move.w	(a5),d0                             	; 1e638
	mulu.w	$2(a5),d0                           	; 1e63a
	move.w	(a5)+,dat_2b3c8                     	; 1e63e
	move.w	(a5)+,dat_2b3ca                     	; 1e644
	move.l	a5,dat_2b4dc                        	; 1e64a
	adda.l	d0,a5                               	; 1e650
	move.l	#$3ed,d2                            	; 1e652
	lea.l	dat_2a2bc,a2                        	; 1e658
	move.l	a2,d1                               	; 1e65e
	jsr	dos_open                            	; 1e660
	move.l	d0,dat_2b3a8                        	; 1e666
	move.l	a5,d2                               	; 1e66c
	addi.l	#$7530,d2                           	; 1e66e
	move.l	#$80e8,d3                           	; 1e674
	move.l	dat_2b3a8,d1                        	; 1e67a
	jsr	dos_read                            	; 1e680
	move.l	dat_2b3a8,d1                        	; 1e686
	jsr	dos_close                           	; 1e68c
	movea.l	d2,a2                               	; 1e692
	lea.l	dat_2b494,a3                        	; 1e694
	move.w	#$7,d3                              	; 1e69a
	jsr	iff_palette                         	; 1e69e
	movea.l	d2,a4                               	; 1e6a4
	adda.l	#$100,a4                            	; 1e6a6
	movea.l	a5,a3                               	; 1e6ac
	move.l	a5,dat_2b4d8                        	; 1e6ae
	move.l	#$5a00,d3                           	; 1e6b4
	jsr	iff_unpack                          	; 1e6ba
	move.l	a3,dat_2b4e4                        	; 1e6c0
	move.l	a3,dat_2b4d0                        	; 1e6c6
	adda.l	#$7a20,a3                           	; 1e6cc
	movea.l	a3,a5                               	; 1e6d2
	move.l	a5,dat_2b4d4                        	; 1e6d4
	adda.l	#$7e00,a5                           	; 1e6da
	adda.l	#$2710,a5                           	; 1e6e0
	move.l	a5,dat_2b4e0                        	; 1e6e6
	move.l	#$3ed,d2                            	; 1e6ec
	lea.l	dat_2a2c9,a2                        	; 1e6f2
	move.l	a2,d1                               	; 1e6f8
	jsr	dos_open                            	; 1e6fa
	move.l	d0,dat_2b3a8                        	; 1e700
	move.l	a5,d2                               	; 1e706
	addi.l	#$1770,d2                           	; 1e708
	move.l	#$1770,d3                           	; 1e70e
	move.l	dat_2b3a8,d1                        	; 1e714
	jsr	dos_read                            	; 1e71a
	move.l	dat_2b3a8,d1                        	; 1e720
	jsr	dos_close                           	; 1e726
	movea.l	d2,a2                               	; 1e72c
	lea.l	dat_2b4b4,a3                        	; 1e72e
	move.w	#$7,d3                              	; 1e734
	jsr	iff_palette                         	; 1e738
	movea.l	d2,a4                               	; 1e73e
	adda.l	#$b4,a4                             	; 1e740
	movea.l	a5,a3                               	; 1e746
	move.l	#$1400,d3                           	; 1e748
	jsr	iff_unpack                          	; 1e74e
	movea.l	a3,a5                               	; 1e754
	move.l	a5,dat_2b4e8                        	; 1e756
	moveq	#0,d0                               	; 1e75c
	move.w	#$1f,d2                             	; 1e75e

loc_1e762:
	move.w	#$13,d1                             	; 1e762

loc_1e766:
	move.w	d0,(a5)+                            	; 1e766
	addq.w	#$2,d0                              	; 1e768
	dbra	d1,loc_1e766                        	; 1e76a
	addi.w	#$758,d0                            	; 1e76e
	dbra	d2,loc_1e762                        	; 1e772
	rts	                                    	; 1e776

sub_1e778:
	movem.l	d0-d1/a0,-(a7)                      	; 1e778
	move.l	a0,d1                               	; 1e77c
	lea.l	dat_2a702,a0                        	; 1e77e
	lsl.w	#$3,d0                              	; 1e784
	move.w	d1,$6(a0,d0.w)                      	; 1e786
	swap	d1                                  	; 1e78a
	move.w	d1,$2(a0,d0.w)                      	; 1e78c
	movem.l	(a7)+,d0-d1/a0                      	; 1e790
	rts	                                    	; 1e794

sub_1e796:
	lea.l	dat_2a2f6,a0                        	; 1e796
	moveq	#0,d0                               	; 1e79c
	jsr	sub_1e778(pc)                       	; 1e79e
	lea.l	dat_2a39e,a0                        	; 1e7a2
	moveq	#1,d0                               	; 1e7a8
	jsr	sub_1e778(pc)                       	; 1e7aa
	lea.l	dat_2a446,a0                        	; 1e7ae
	moveq	#2,d0                               	; 1e7b4
	jsr	sub_1e778(pc)                       	; 1e7b6
	lea.l	dat_2a4ee,a0                        	; 1e7ba
	moveq	#3,d0                               	; 1e7c0
	jsr	sub_1e778(pc)                       	; 1e7c2
	lea.l	dat_2a596,a0                        	; 1e7c6
	moveq	#4,d0                               	; 1e7cc
	jsr	sub_1e778(pc)                       	; 1e7ce
	lea.l	dat_2a63e,a0                        	; 1e7d2
	moveq	#5,d0                               	; 1e7d8
	jsr	sub_1e778(pc)                       	; 1e7da
	rts	                                    	; 1e7de

sub_1e7e0:
	add.w	d1,d2                               	; 1e7e0
	lea.l	dat_2a2f6,a0                        	; 1e7e2
	clr.w	$2(a0)                              	; 1e7e8
	move.b	d1,(a0)                             	; 1e7ec
	move.b	d2,$2(a0)                           	; 1e7ee
	lsr.w	#$1,d0                              	; 1e7f2
	move.b	d0,$1(a0)                           	; 1e7f4
	roxl.w	#$1,d0                              	; 1e7f8
	andi.w	#$1,d0                              	; 1e7fa
	or.b	d0,$3(a0)                           	; 1e7fe
	lsr.w	#$6,d1                              	; 1e802
	andi.w	#$4,d1                              	; 1e804
	or.b	d1,$3(a0)                           	; 1e808
	lsr.w	#$7,d2                              	; 1e80c
	andi.w	#$2,d2                              	; 1e80e
	or.b	d2,$3(a0)                           	; 1e812
	move.w	d3,$64(a0)                          	; 1e816
	move.w	(a0),d0                             	; 1e81a
	move.w	$2(a0),d1                           	; 1e81c
	lea.l	dat_2a39e,a0                        	; 1e820
	addi.b	#$8,d0                              	; 1e826
	move.w	d0,(a0)                             	; 1e82a
	move.w	d1,$2(a0)                           	; 1e82c
	move.w	d3,$64(a0)                          	; 1e830
	lea.l	dat_2a446,a0                        	; 1e834
	addi.b	#$8,d0                              	; 1e83a
	move.w	d0,(a0)                             	; 1e83e
	move.w	d1,$2(a0)                           	; 1e840
	move.w	d3,$64(a0)                          	; 1e844
	lea.l	dat_2a4ee,a0                        	; 1e848
	addi.b	#$8,d0                              	; 1e84e
	move.w	d0,(a0)                             	; 1e852
	move.w	d1,$2(a0)                           	; 1e854
	move.w	d3,$64(a0)                          	; 1e858
	lea.l	dat_2a596,a0                        	; 1e85c
	addi.b	#$8,d0                              	; 1e862
	move.w	d0,(a0)                             	; 1e866
	move.w	d1,$2(a0)                           	; 1e868
	move.w	d3,$64(a0)                          	; 1e86c
	lea.l	dat_2a63e,a0                        	; 1e870
	addi.b	#$8,d0                              	; 1e876
	move.w	d0,(a0)                             	; 1e87a
	move.w	d1,$2(a0)                           	; 1e87c
	move.w	d3,$64(a0)                          	; 1e880
	rts	                                    	; 1e884
	dc.w	$0000                               	; 1e886

; BPLCON0 $6600 = dual playfield, 3+3 planes. Front: players+ball. Back: pitch
display_init:
	move.w	#$c,d0                              	; 1e888
	move.w	d0,dat_2b3c6                        	; 1e88c
	muls.w	#$4c,d0                             	; 1e892
	move.w	d0,dat_2b3c2                        	; 1e896
	move.w	#$c,d0                              	; 1e89c
	move.w	d0,dat_2b3c4                        	; 1e8a0
	muls.w	#$74,d0                             	; 1e8a6
	move.w	d0,dat_2b3c0                        	; 1e8aa
	lea.l	dat_2a2de,a0                        	; 1e8b0
	move.l	a0,dat_2b3bc                        	; 1e8b6
	move.l	#$0,view_x                          	; 1e8bc
	move.l	#$0,view_y                          	; 1e8c6
	move.l	#$0,dat_2b3ac                       	; 1e8d0
	move.l	#$0,dat_2b3b0                       	; 1e8da
	lea.l	$dff000.l,a0                        	; 1e8e4
	move.w	#$100,$96(a0)                       	; 1e8ea
	move.l	dat_2b4d0,dat_2b4cc                 	; 1e8f0
	addi.l	#$200,dat_2b4cc                     	; 1e8fa
	movea.l	dat_2b4d4,a1                        	; 1e904
	move.l	a1,dat_28d48                        	; 1e90a
	move.w	#$7dff,d0                           	; 1e910

loc_1e914:
	move.b	#$0,(a1)+                           	; 1e914
	dbra	d0,loc_1e914                        	; 1e918
	movea.l	dat_2b4cc,a1                        	; 1e91c
	move.w	#$761f,d0                           	; 1e922

loc_1e926:
	move.b	#$0,(a1)+                           	; 1e926
	dbra	d0,loc_1e926                        	; 1e92a
	move.w	#$7,d0                              	; 1e92e
	lea.l	dat_2a6e6,a0                        	; 1e932

loc_1e938:
	jsr	sub_1e778(pc)                       	; 1e938
	dbra	d0,loc_1e938                        	; 1e93c
	lea.l	$dff000.l,a0                        	; 1e940
	lea.l	dat_2a6ea,a1                        	; 1e946
	move.l	a1,$80(a0)                          	; 1e94c
	move.l	a1,d0                               	; 1e950
	move.w	d0,dat_2a840                        	; 1e952
	swap	d0                                  	; 1e958
	move.w	d0,dat_2a83c                        	; 1e95a
	lea.l	dat_2a7ce,a1                        	; 1e960
	move.l	a1,d0                               	; 1e966
	move.w	d0,dat_2a7a8                        	; 1e968
	swap	d0                                  	; 1e96e
	move.w	d0,dat_2a7a4                        	; 1e970
	move.w	$88(a0),d0                          	; 1e976
	move.w	#$120,$96(a0)                       	; 1e97a
	move.w	#$6600,$100(a0)                     	; 1e980
	move.w	#$0,$102(a0)                        	; 1e986
	move.w	#$64,$104(a0)                       	; 1e98c
	move.w	#$54,$108(a0)                       	; 1e992
	move.w	#$54,$10a(a0)                       	; 1e998
	move.w	#$30,$92(a0)                        	; 1e99e
	move.w	#$d0,$94(a0)                        	; 1e9a4
	move.w	#$2c81,$8e(a0)                      	; 1e9aa
	move.w	#$2cc1,$90(a0)                      	; 1e9b0
	movea.l	dat_2b4cc,a2                        	; 1e9b6
	move.l	a2,dat_2b4c4                        	; 1e9bc
	move.l	a2,dat_2b4c8                        	; 1e9c2
	movea.l	a2,a1                               	; 1e9c8
	move.l	a1,d0                               	; 1e9ca
	move.w	d0,dat_2a7bc                        	; 1e9cc
	move.w	d0,dat_2a758                        	; 1e9d2
	swap	d0                                  	; 1e9d8
	move.w	d0,dat_2a7b8                        	; 1e9da
	move.w	d0,dat_2a754                        	; 1e9e0
	adda.l	#$2a,a1                             	; 1e9e6
	move.l	a1,d0                               	; 1e9ec
	move.w	d0,dat_2a7c4                        	; 1e9ee
	move.w	d0,dat_2a760                        	; 1e9f4
	swap	d0                                  	; 1e9fa
	move.w	d0,dat_2a7c0                        	; 1e9fc
	move.w	d0,dat_2a75c                        	; 1ea02
	adda.l	#$2a,a1                             	; 1ea08
	move.l	a1,d0                               	; 1ea0e
	move.w	d0,dat_2a7cc                        	; 1ea10
	move.w	d0,dat_2a768                        	; 1ea16
	swap	d0                                  	; 1ea1c
	move.w	d0,dat_2a7c8                        	; 1ea1e
	move.w	d0,dat_2a764                        	; 1ea24
	movea.l	dat_2b4d4,a1                        	; 1ea2a
	adda.l	#$7e0,a1                            	; 1ea30
	move.l	a1,d0                               	; 1ea36
	move.w	d0,dat_2a770                        	; 1ea38
	swap	d0                                  	; 1ea3e
	move.w	d0,dat_2a76c                        	; 1ea40
	adda.l	#$2a,a1                             	; 1ea46
	move.l	a1,d0                               	; 1ea4c
	move.w	d0,dat_2a778                        	; 1ea4e
	swap	d0                                  	; 1ea54
	move.w	d0,dat_2a774                        	; 1ea56
	adda.l	#$2a,a1                             	; 1ea5c
	move.l	a1,d0                               	; 1ea62
	move.w	d0,dat_2a780                        	; 1ea64
	swap	d0                                  	; 1ea6a
	move.w	d0,dat_2a77c                        	; 1ea6c
	move.l	dat_2b4e0,d0                        	; 1ea72
	subq.l	#$2,d0                              	; 1ea78
	move.w	d0,dat_2a7dc                        	; 1ea7a
	swap	d0                                  	; 1ea80
	move.w	d0,dat_2a7d8                        	; 1ea82
	swap	d0                                  	; 1ea88
	addi.l	#$28,d0                             	; 1ea8a
	move.w	d0,dat_2a7e4                        	; 1ea90
	swap	d0                                  	; 1ea96
	move.w	d0,dat_2a7e0                        	; 1ea98
	swap	d0                                  	; 1ea9e
	addi.l	#$28,d0                             	; 1eaa0
	move.w	d0,dat_2a7ec                        	; 1eaa6
	swap	d0                                  	; 1eaac
	move.w	d0,dat_2a7e8                        	; 1eaae
	swap	d0                                  	; 1eab4
	addi.l	#$28,d0                             	; 1eab6
	move.w	d0,dat_2a7f4                        	; 1eabc
	swap	d0                                  	; 1eac2
	move.w	d0,dat_2a7f0                        	; 1eac4
	move.w	#$7,d3                              	; 1eaca
	lea.l	dat_2a784,a3                        	; 1eace
	lea.l	dat_2b494,a2                        	; 1ead4

loc_1eada:
	move.w	(a2)+,(a3)                          	; 1eada
	addq.l	#$4,a3                              	; 1eadc
	dbra	d3,loc_1eada                        	; 1eade
	move.w	#$7,d3                              	; 1eae2
	lea.l	dat_2a800,a3                        	; 1eae6
	lea.l	dat_2b4b4,a2                        	; 1eaec

loc_1eaf2:
	move.w	(a2)+,(a3)                          	; 1eaf2
	addq.l	#$4,a3                              	; 1eaf4
	dbra	d3,loc_1eaf2                        	; 1eaf6
	move.w	#$7,d3                              	; 1eafa
	lea.l	$dff190.l,a3                        	; 1eafe
	lea.l	dat_28e08,a2                        	; 1eb04

loc_1eb0a:
	move.w	(a2)+,(a3)+                         	; 1eb0a
	dbra	d3,loc_1eb0a                        	; 1eb0c
	moveq	#0,d0                               	; 1eb10
	moveq	#0,d1                               	; 1eb12
	jsr	scroll_sync(pc)                     	; 1eb14
	lea.l	$dff1a0.l,a0                        	; 1eb18
	move.w	#$f,d0                              	; 1eb1e

loc_1eb22:
	move.w	#$0,(a0)+                           	; 1eb22
	dbra	d0,loc_1eb22                        	; 1eb26
	jsr	sub_1e796(pc)                       	; 1eb2a
	lea.l	$dff000.l,a0                        	; 1eb2e
	move.w	#$8380,$96(a0)                      	; 1eb34
	rts	                                    	; 1eb3a

draw_tile_row:
	movem.l	d0-d7/a0-a6,dat_1ebc0               	; 1eb3c
	lea.l	$dff000.l,a6                        	; 1eb44
	move.w	#$28,$66(a6)                        	; 1eb4a
	move.w	#$26,$62(a6)                        	; 1eb50
	move.w	#$5cc,$40(a6)                       	; 1eb56
	clr.w	$42(a6)                             	; 1eb5c
	move.w	#$8400,$96(a6)                      	; 1eb60
	mulu.w	dat_2b3c8,d4                        	; 1eb66
	add.w	d2,d4                               	; 1eb6c
	move.w	#$14,d2                             	; 1eb6e
	move.l	dat_2b4c4,d1                        	; 1eb72
	movea.l	dat_2b4dc,a2                        	; 1eb78

loc_1eb7e:
	moveq	#0,d0                               	; 1eb7e
	move.b	(a2,d4.w),d0                        	; 1eb80
	subq.w	#$1,d0                              	; 1eb84
	lsl.w	#$1,d0                              	; 1eb86
	movea.l	dat_2b4e8,a3                        	; 1eb88
	move.w	(a3,d0.w),d0                        	; 1eb8e
	add.l	dat_2b4d8,d0                        	; 1eb92
	move.l	d1,$54(a6)                          	; 1eb98
	move.l	d0,$4c(a6)                          	; 1eb9c
	move.w	#$c01,$58(a6)                       	; 1eba0

	tst.b	$2(a6)					; the busy flag can lag BLTSIZE: read once and ignore
loc_1eba6:
	btst	#$e,$2(a6)                          	; 1eba6
	bne.s	loc_1eba6                           	; 1ebac
	addq.w	#$1,d4                              	; 1ebae
	addq.l	#$2,d1                              	; 1ebb0
	dbra	d2,loc_1eb7e                        	; 1ebb2
	movem.l	dat_1ebc0,d0-d7/a0-a6               	; 1ebb6
	rts	                                    	; 1ebbe

dat_1ebc0:
	dcb.b	64,0                                	; 1ebc0

draw_tile_column:
	movem.l	d0-d7/a0-a6,dat_1eca6               	; 1ec00
	lea.l	$dff000.l,a6                        	; 1ec08
	move.w	#$28,$66(a6)                        	; 1ec0e
	move.w	#$26,$62(a6)                        	; 1ec14
	move.w	#$5cc,$40(a6)                       	; 1ec1a
	clr.w	$42(a6)                             	; 1ec20
	move.w	#$8400,$96(a6)                      	; 1ec24
	mulu.w	dat_2b3c8,d4                        	; 1ec2a
	add.w	d2,d4                               	; 1ec30
	move.l	dat_2b4c4,d1                        	; 1ec32
	add.l	d6,d1                               	; 1ec38
	movea.l	dat_2b4dc,a2                        	; 1ec3a
	move.w	#$e,d2                              	; 1ec40

loc_1ec44:
	moveq	#0,d0                               	; 1ec44
	move.b	(a2,d4.w),d0                        	; 1ec46
	subq.w	#$1,d0                              	; 1ec4a
	lsl.w	#$1,d0                              	; 1ec4c
	movea.l	dat_2b4e8,a3                        	; 1ec4e
	move.w	(a3,d0.w),d0                        	; 1ec54
	add.l	dat_2b4d8,d0                        	; 1ec58
	move.l	d1,$54(a6)                          	; 1ec5e
	move.l	d0,$4c(a6)                          	; 1ec62
	move.w	#$c01,$58(a6)                       	; 1ec66

	tst.b	$2(a6)					; the busy flag can lag BLTSIZE: read once and ignore
loc_1ec6c:
	btst	#$e,$2(a6)                          	; 1ec6c
	bne.s	loc_1ec6c                           	; 1ec72
	add.w	dat_2b3c8,d4                        	; 1ec74
	addi.l	#$7e0,d1                            	; 1ec7a
	movea.l	dat_2b4cc,a1                        	; 1ec80
	adda.l	#$7620,a1                           	; 1ec86
	cmp.l	a1,d1                               	; 1ec8c
	blt.w	loc_1ec98                           	; 1ec8e
	subi.l	#$7620,d1                           	; 1ec92

loc_1ec98:
	dbra	d2,loc_1ec44                        	; 1ec98
	movem.l	dat_1eca6,d0-d7/a0-a6               	; 1ec9c
	rts	                                    	; 1eca4

dat_1eca6:
	dcb.b	64,0                                	; 1eca6

; camera moves 1/8 of the distance to its target per frame, limited to 16 px
camera_update:
	movea.l	dat_2b3bc,a0                        	; 1ece6
	move.l	(a0),d2                             	; 1ecec
	move.l	$4(a0),d3                           	; 1ecee
	subi.l	#$fff00000,d2                       	; 1ecf2
	subi.l	#$300000,d3                         	; 1ecf8
	move.l	d2,d0                               	; 1ecfe
	move.l	d3,d1                               	; 1ed00
	sub.l	view_x,d0                           	; 1ed02
	asr.l	#$3,d0                              	; 1ed08
	cmpi.l	#$fff00000,d0                       	; 1ed0a
	bge.w	loc_1ed1e                           	; 1ed10
	move.l	#$fff00000,d0                       	; 1ed14
	bra.w	loc_1ed2e                           	; 1ed1a

loc_1ed1e:
	cmpi.l	#$100000,d0                         	; 1ed1e
	ble.w	loc_1ed2e                           	; 1ed24
	move.l	#$100000,d0                         	; 1ed28

loc_1ed2e:
	sub.l	view_y,d1                           	; 1ed2e
	asr.l	#$3,d1                              	; 1ed34
	cmpi.l	#$fff00000,d1                       	; 1ed36
	bge.w	loc_1ed4a                           	; 1ed3c
	move.l	#$fff00000,d1                       	; 1ed40
	bra.w	loc_1ed5a                           	; 1ed46

loc_1ed4a:
	cmpi.l	#$100000,d1                         	; 1ed4a
	ble.w	loc_1ed5a                           	; 1ed50
	move.l	#$100000,d1                         	; 1ed54

loc_1ed5a:
	jsr	scroll_sync(pc)                     	; 1ed5a
	move.l	view_x,dat_2b3ac                    	; 1ed5e
	move.l	view_y,dat_2b3b0                    	; 1ed68
	subi.l	#$c00000,dat_2b3ac                  	; 1ed72
	subi.l	#$500000,dat_2b3b0                  	; 1ed7c
	rts	                                    	; 1ed86
