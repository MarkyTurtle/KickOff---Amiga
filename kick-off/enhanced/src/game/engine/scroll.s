; scroll.s - scrolling, tiles, display set-up, camera


; waits for line 268 ($10C), moves the view by D0,D1 (16.16), draws the tile column/row that came into view, patches the copper list
scroll_sync:
	cmpi.b	#$c,(custom+vhposr).l               	; 1e1be
	bne.s	scroll_sync                         	; 1e1c6
	cmpi.b	#$1,(custom+vposr+1).l              	; 1e1c8
	bne.s	scroll_sync                         	; 1e1d0
	move.w	view_x,d2                           	; 1e1d2
	move.w	view_y,d3                           	; 1e1d8
	add.l	d0,view_x                           	; 1e1de
	bpl.w	loc_1e1f2                           	; 1e1e4
	clr.l	view_x                              	; 1e1e8
	bra.w	loc_1e214                           	; 1e1ee

loc_1e1f2:
	move.w	pitch_width,d7                        	; 1e1f2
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
	move.w	pitch_height,d6                        	; 1e226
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
	beq.w	scroll_rows                           	; 1e260
	blt.w	scroll_new_left                           	; 1e264
	move.l	#$2a,d6                             	; 1e268
	move.w	view_x,d2                           	; 1e26e
	move.w	view_y,d4                           	; 1e274
	asr.w	#$4,d2                              	; 1e27a
	asr.w	#$4,d4                              	; 1e27c
	addi.w	#$14,d2                             	; 1e27e
	jsr	draw_tile_column                    	; 1e282
	addq.l	#$2,pitch_buffer_view                       	; 1e288
	addq.l	#$2,pitch_buffer_left                       	; 1e28e
	addq.l	#$2,pitch_buffer                       	; 1e294
	move.l	pitch_buffer_left,d4                        	; 1e29a
	move.w	d4,copper_wrap_p1_low                        	; 1e2a0
	swap	d4                                  	; 1e2a6
	move.w	d4,copper_wrap_p1_high                        	; 1e2a8
	swap	d4                                  	; 1e2ae
	addi.l	#$2a,d4                             	; 1e2b0
	move.w	d4,copper_wrap_p2_low                        	; 1e2b6
	swap	d4                                  	; 1e2bc
	move.w	d4,copper_wrap_p2_high                        	; 1e2be
	swap	d4                                  	; 1e2c4
	addi.l	#$2a,d4                             	; 1e2c6
	move.w	d4,copper_wrap_p3_low                        	; 1e2cc
	swap	d4                                  	; 1e2d2
	move.w	d4,copper_wrap_p3_high                        	; 1e2d4
	bra.w	scroll_rows                           	; 1e2da

; The view moved left into a new column: moves the buffer back 2 bytes and draws the column
scroll_new_left:
	subq.l	#$2,pitch_buffer_view                       	; 1e2de
	subq.l	#$2,pitch_buffer_left                       	; 1e2e4
	subq.l	#$2,pitch_buffer                       	; 1e2ea
	move.w	view_x,d2                           	; 1e2f0
	move.w	view_y,d4                           	; 1e2f6
	asr.w	#$4,d2                              	; 1e2fc
	asr.w	#$4,d4                              	; 1e2fe
	moveq	#0,d6                               	; 1e300
	jsr	draw_tile_column                    	; 1e302
	move.l	pitch_buffer_left,d4                        	; 1e308
	move.w	d4,copper_wrap_p1_low                        	; 1e30e
	swap	d4                                  	; 1e314
	move.w	d4,copper_wrap_p1_high                        	; 1e316
	swap	d4                                  	; 1e31c
	addi.l	#$2a,d4                             	; 1e31e
	move.w	d4,copper_wrap_p2_low                        	; 1e324
	swap	d4                                  	; 1e32a
	move.w	d4,copper_wrap_p2_high                        	; 1e32c
	swap	d4                                  	; 1e332
	addi.l	#$2a,d4                             	; 1e334
	move.w	d4,copper_wrap_p3_low                        	; 1e33a
	swap	d4                                  	; 1e340
	move.w	d4,copper_wrap_p3_high                        	; 1e342

; Has the view moved into a new row? Down: draws the new row at the bottom
scroll_rows:
	move.l	d7,view_y                           	; 1e348
	cmp.w	d3,d5                               	; 1e34e
	beq.w	scroll_fine                           	; 1e350
	blt.w	scroll_new_top                           	; 1e354
	move.w	view_x,d2                           	; 1e358
	move.w	view_y,d4                           	; 1e35e
	asr.w	#$4,d2                              	; 1e364
	asr.w	#$4,d4                              	; 1e366
	addi.w	#$e,d4                              	; 1e368
	jsr	draw_tile_row                       	; 1e36c
	addi.l	#$7e0,pitch_buffer_view                     	; 1e372
	movea.l	pitch_buffer,a1                        	; 1e37c
	adda.l	#$7620,a1                           	; 1e382
	cmpa.l	pitch_buffer_view,a1                        	; 1e388
	bgt.w	loc_1e39c                           	; 1e38e
	subi.l	#$7620,pitch_buffer_view                    	; 1e392

loc_1e39c:
	bra.w	scroll_fine                           	; 1e39c

; Up: draws the new row at the top
scroll_new_top:
	subi.l	#$7e0,pitch_buffer_view                     	; 1e3a0
	movea.l	pitch_buffer,a1                        	; 1e3aa
	cmpa.l	pitch_buffer_view,a1                        	; 1e3b0
	ble.w	loc_1e3c4                           	; 1e3b6
	addi.l	#$7620,pitch_buffer_view                    	; 1e3ba

loc_1e3c4:
	move.w	view_x,d2                           	; 1e3c4
	move.w	view_y,d4                           	; 1e3ca
	asr.w	#$4,d2                              	; 1e3d0
	asr.w	#$4,d4                              	; 1e3d2
	jsr	draw_tile_row                       	; 1e3d4

; Puts the address, the fine scroll and the place of the wrap into the copper list
scroll_fine:
	move.w	view_x,d2                           	; 1e3da
	andi.w	#$f,d2                              	; 1e3e0
	move.w	#$f,d4                              	; 1e3e4
	sub.w	d2,d4                               	; 1e3e8
	move.w	d4,copper_scroll                        	; 1e3ea
	move.w	view_y,d3                           	; 1e3f0
	andi.w	#$f,d3                              	; 1e3f6
	mulu.w	#$7e,d3                             	; 1e3fa
	add.l	pitch_buffer_view,d3                        	; 1e3fe
	move.w	d3,copper_pitch_p1_low                        	; 1e404
	swap	d3                                  	; 1e40a
	move.w	d3,copper_pitch_p1_high                        	; 1e40c
	swap	d3                                  	; 1e412
	addi.l	#$2a,d3                             	; 1e414
	move.w	d3,copper_pitch_p2_low                        	; 1e41a
	swap	d3                                  	; 1e420
	move.w	d3,copper_pitch_p2_high                        	; 1e422
	swap	d3                                  	; 1e428
	addi.l	#$2a,d3                             	; 1e42a
	move.w	d3,copper_pitch_p3_low                        	; 1e430
	swap	d3                                  	; 1e436
	move.w	d3,copper_pitch_p3_high                        	; 1e438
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
	move.b	#$ff,copper_wrap_line                      	; 1e466
	move.b	d2,copper_wrap_line_2                        	; 1e46e
	move.b	#$e1,copper_wrap_column                      	; 1e474
	move.b	#$0,copper_panel_line_2                       	; 1e47c
	move.b	#$c,copper_panel_line                       	; 1e484
	move.b	#$1,copper_panel_column                       	; 1e48c
	move.w	#$86,copper_jump_or_not                      	; 1e494
	bra.w	loc_1e4fa                           	; 1e49c

loc_1e4a0:
	move.b	#$0,copper_wrap_line_2                       	; 1e4a0
	move.b	d2,copper_wrap_line                        	; 1e4a8
	move.b	#$1,copper_wrap_column                       	; 1e4ae
	move.b	#$c,copper_panel_line_2                       	; 1e4b6
	move.b	#$e1,copper_panel_column                      	; 1e4be
	move.b	#$ff,copper_panel_line                      	; 1e4c6
	move.w	#$86,copper_jump_or_not                      	; 1e4ce
	bra.w	loc_1e4fa                           	; 1e4d6

loc_1e4da:
	move.b	#$c,copper_panel_line_2                       	; 1e4da
	move.b	#$e1,copper_panel_column                      	; 1e4e2
	move.b	#$ff,copper_panel_line                      	; 1e4ea
	move.w	#$88,copper_jump_or_not                      	; 1e4f2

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
	move.w	#$8020,(custom+dmacon).l            	; 1e54a
	jsr	net_sprites_place                           	; 1e552
	rts	                                    	; 1e558

loc_1e55a:
	move.w	#$20,(custom+dmacon).l              	; 1e55a
	rts	                                    	; 1e562

; Z set while FIRE on joystick 1 is down
fire_released:
	btst	#$7,(ciaa_pra).l                    	; 1e564
	rts	                                    	; 1e56c

; left over: joystick 1 as a scroll speed of 4 pixels a frame
stick_to_scroll:
	clr.l	d0                                  	; 1e56e
	clr.l	d1                                  	; 1e570
	move.w	(custom+joy1dat).l,d2               	; 1e572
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

; left over: scrolls the pitch with joystick 1, no match
scroll_test:
	lea.l	chip_heap,a5                        	; 1e5b8
	jsr	load_pitch                          	; 1e5c4
	jsr	display_init                        	; 1e5ca

loc_1e5d0:
	move.w	#$20,$96(a0)                        	; 1e5d0
	jsr	stick_to_scroll(pc)                       	; 1e5d6
	jsr	scroll_sync(pc)                     	; 1e5da
	jsr	fire_released(pc)                       	; 1e5de
	bne.s	loc_1e5d0                           	; 1e5e2

loc_1e5e4:
	jsr	camera_update                       	; 1e5e4
	jsr	fire_released(pc)                       	; 1e5ea
	beq.s	loc_1e5e4                           	; 1e5ee

loc_1e5f0:
	jsr	camera_update                       	; 1e5f0
	jsr	fire_released(pc)                       	; 1e5f6
	bne.s	loc_1e5f0                           	; 1e5fa
	rts	                                    	; 1e5fc

; PITCH.DAT = width.w, height.w, then width*height tile numbers (1-based). Tiles are 16x16 from FBGRAPH4.IFF
load_pitch:
	lea.l	file_pitch_map,a2                        	; 1e604
	move.l	a2,d1                               	; 1e60a
	move.l	a5,d2                               	; 1e618
	jsr	load_file
	move.w	(a5),d0                             	; 1e638
	mulu.w	$2(a5),d0                           	; 1e63a
	move.w	(a5)+,pitch_width                     	; 1e63e
	move.w	(a5)+,pitch_height                     	; 1e644
	move.l	a5,pitch_map                        	; 1e64a
	adda.l	d0,a5                               	; 1e650
	lea.l	file_pitch_tiles,a2                        	; 1e658
	move.l	a2,d1                               	; 1e65e
	move.l	a5,d2                               	; 1e66c
	addi.l	#$7530,d2                           	; 1e66e
	jsr	load_file
	movea.l	d2,a2                               	; 1e692
	lea.l	pitch_palette,a3                        	; 1e694
	move.w	#$7,d3                              	; 1e69a
	jsr	iff_palette                         	; 1e69e
	movea.l	d2,a4                               	; 1e6a4
	adda.l	#$100,a4                            	; 1e6a6
	movea.l	a5,a3                               	; 1e6ac
	move.l	a5,pitch_tiles                        	; 1e6ae
	move.l	#$5a00,d3                           	; 1e6b4
	jsr	iff_unpack                          	; 1e6ba
	move.l	a3,menu_memory                        	; 1e6c0
	move.l	a3,match_memory                        	; 1e6c6
	adda.l	#$7a20,a3                           	; 1e6cc
	movea.l	a3,a5                               	; 1e6d2
	move.l	a5,players_buffer                        	; 1e6d4
	adda.l	#$7e00,a5                           	; 1e6da
	adda.l	#$2710,a5                           	; 1e6e0
	move.l	a5,panel_picture                        	; 1e6e6
	lea.l	file_panel,a2                        	; 1e6f2
	move.l	a2,d1                               	; 1e6f8
	move.l	a5,d2                               	; 1e706
	addi.l	#$1770,d2                           	; 1e708
	jsr	load_file
	movea.l	d2,a2                               	; 1e72c
	lea.l	panel_palette,a3                        	; 1e72e
	move.w	#$7,d3                              	; 1e734
	jsr	iff_palette                         	; 1e738
	movea.l	d2,a4                               	; 1e73e
	adda.l	#$b4,a4                             	; 1e740
	movea.l	a5,a3                               	; 1e746
	move.l	#$1400,d3                           	; 1e748
	jsr	iff_unpack                          	; 1e74e
	movea.l	a3,a5                               	; 1e754
	move.l	a5,frame_offsets                        	; 1e756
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

; Points sprite D0 in the copper list at A0
sprite_set_pointer:
	movem.l	d0-d1/a0,-(a7)                      	; 1e778
	move.l	a0,d1                               	; 1e77c
	lea.l	copper_sprites,a0                        	; 1e77e
	lsl.w	#$3,d0                              	; 1e784
	move.w	d1,$6(a0,d0.w)                      	; 1e786
	swap	d1                                  	; 1e78a
	move.w	d1,$2(a0,d0.w)                      	; 1e78c
	movem.l	(a7)+,d0-d1/a0                      	; 1e790
	rts	                                    	; 1e794

; Points sprites 0-5 at the goal net
net_sprites_on:
	lea.l	net_sprite0,a0                        	; 1e796
	moveq	#0,d0                               	; 1e79c
	jsr	sprite_set_pointer(pc)                       	; 1e79e
	lea.l	net_sprite1,a0                        	; 1e7a2
	moveq	#1,d0                               	; 1e7a8
	jsr	sprite_set_pointer(pc)                       	; 1e7aa
	lea.l	net_sprite2,a0                        	; 1e7ae
	moveq	#2,d0                               	; 1e7b4
	jsr	sprite_set_pointer(pc)                       	; 1e7b6
	lea.l	net_sprite3,a0                        	; 1e7ba
	moveq	#3,d0                               	; 1e7c0
	jsr	sprite_set_pointer(pc)                       	; 1e7c2
	lea.l	net_sprite4,a0                        	; 1e7c6
	moveq	#4,d0                               	; 1e7cc
	jsr	sprite_set_pointer(pc)                       	; 1e7ce
	lea.l	net_sprite5,a0                        	; 1e7d2
	moveq	#5,d0                               	; 1e7d8
	jsr	sprite_set_pointer(pc)                       	; 1e7da
	rts	                                    	; 1e7de

; Puts the six net sprites at D0, D1, 16 pixels apart. D2 = height, D3 = the picture's last word
net_sprites_place:
	add.w	d1,d2                               	; 1e7e0
	lea.l	net_sprite0,a0                        	; 1e7e2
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
	lea.l	net_sprite1,a0                        	; 1e820
	addi.b	#$8,d0                              	; 1e826
	move.w	d0,(a0)                             	; 1e82a
	move.w	d1,$2(a0)                           	; 1e82c
	move.w	d3,$64(a0)                          	; 1e830
	lea.l	net_sprite2,a0                        	; 1e834
	addi.b	#$8,d0                              	; 1e83a
	move.w	d0,(a0)                             	; 1e83e
	move.w	d1,$2(a0)                           	; 1e840
	move.w	d3,$64(a0)                          	; 1e844
	lea.l	net_sprite3,a0                        	; 1e848
	addi.b	#$8,d0                              	; 1e84e
	move.w	d0,(a0)                             	; 1e852
	move.w	d1,$2(a0)                           	; 1e854
	move.w	d3,$64(a0)                          	; 1e858
	lea.l	net_sprite4,a0                        	; 1e85c
	addi.b	#$8,d0                              	; 1e862
	move.w	d0,(a0)                             	; 1e866
	move.w	d1,$2(a0)                           	; 1e868
	move.w	d3,$64(a0)                          	; 1e86c
	lea.l	net_sprite5,a0                        	; 1e870
	addi.b	#$8,d0                              	; 1e876
	move.w	d0,(a0)                             	; 1e87a
	move.w	d1,$2(a0)                           	; 1e87c
	move.w	d3,$64(a0)                          	; 1e880
	rts	                                    	; 1e884
	dc.w	$0000                               	; 1e886

; BPLCON0 $6600 = dual playfield, 3+3 planes. Front: players+ball. Back: pitch
display_init:
	move.w	#$c,d0                              	; 1e888
	move.w	d0,unused_stagger_12b                        	; 1e88c
	muls.w	#$4c,d0                             	; 1e892
	move.w	d0,unused_stagger_760                        	; 1e896
	move.w	#$c,d0                              	; 1e89c
	move.w	d0,unused_stagger_12a                        	; 1e8a0
	muls.w	#$74,d0                             	; 1e8a6
	move.w	d0,unused_stagger_1160                        	; 1e8aa
	lea.l	camera_centre_spot,a0                        	; 1e8b0
	move.l	a0,camera_target                        	; 1e8b6
	move.l	#$0,view_x                          	; 1e8bc
	move.l	#$0,view_y                          	; 1e8c6
	move.l	#$0,draw_offset_x                       	; 1e8d0
	move.l	#$0,draw_offset_y                       	; 1e8da
	lea.l	custom.l,a0                         	; 1e8e4
	move.w	#$100,dmacon(a0)                    	; 1e8ea
	move.l	match_memory,pitch_buffer                 	; 1e8f0
	addi.l	#$200,pitch_buffer                     	; 1e8fa
	movea.l	players_buffer,a1                        	; 1e904
	move.l	a1,players_layer                        	; 1e90a
	move.w	#$7dff,d0                           	; 1e910

loc_1e914:
	move.b	#$0,(a1)+                           	; 1e914
	dbra	d0,loc_1e914                        	; 1e918
	movea.l	pitch_buffer,a1                        	; 1e91c
	move.w	#$761f,d0                           	; 1e922

loc_1e926:
	move.b	#$0,(a1)+                           	; 1e926
	dbra	d0,loc_1e926                        	; 1e92a
	move.w	#$7,d0                              	; 1e92e
	lea.l	blank_sprite,a0                        	; 1e932

loc_1e938:
	jsr	sprite_set_pointer(pc)                       	; 1e938
	dbra	d0,loc_1e938                        	; 1e93c
	lea.l	custom.l,a0                         	; 1e940
	lea.l	match_copper,a1                        	; 1e946
	move.l	a1,cop1lc(a0)                       	; 1e94c
	move.l	a1,d0                               	; 1e950
	move.w	d0,copper_restart_low                        	; 1e952
	swap	d0                                  	; 1e958
	move.w	d0,copper_restart_high                        	; 1e95a
	lea.l	copper_panel_line,a1                        	; 1e960
	move.l	a1,d0                               	; 1e966
	move.w	d0,copper_next_low                        	; 1e968
	swap	d0                                  	; 1e96e
	move.w	d0,copper_next_high                        	; 1e970
	move.w	copjmp1(a0),d0                      	; 1e976
	move.w	#$120,dmacon(a0)                    	; 1e97a
	move.w	#$6600,bplcon0(a0)                  	; 1e980
	move.w	#$0,bplcon1(a0)                     	; 1e986
	move.w	#$64,bplcon2(a0)                    	; 1e98c
	move.w	#$54,bpl1mod(a0)                    	; 1e992
	move.w	#$54,bpl2mod(a0)                    	; 1e998
	move.w	#$30,ddfstrt(a0)                    	; 1e99e
	move.w	#$d0,ddfstop(a0)                    	; 1e9a4
	move.w	#$2c81,diwstrt(a0)                  	; 1e9aa
	move.w	#$2cc1,diwstop(a0)                  	; 1e9b0
	movea.l	pitch_buffer,a2                        	; 1e9b6
	move.l	a2,pitch_buffer_view                        	; 1e9bc
	move.l	a2,pitch_buffer_left                        	; 1e9c2
	movea.l	a2,a1                               	; 1e9c8
	move.l	a1,d0                               	; 1e9ca
	move.w	d0,copper_wrap_p1_low                        	; 1e9cc
	move.w	d0,copper_pitch_p1_low                        	; 1e9d2
	swap	d0                                  	; 1e9d8
	move.w	d0,copper_wrap_p1_high                        	; 1e9da
	move.w	d0,copper_pitch_p1_high                        	; 1e9e0
	adda.l	#$2a,a1                             	; 1e9e6
	move.l	a1,d0                               	; 1e9ec
	move.w	d0,copper_wrap_p2_low                        	; 1e9ee
	move.w	d0,copper_pitch_p2_low                        	; 1e9f4
	swap	d0                                  	; 1e9fa
	move.w	d0,copper_wrap_p2_high                        	; 1e9fc
	move.w	d0,copper_pitch_p2_high                        	; 1ea02
	adda.l	#$2a,a1                             	; 1ea08
	move.l	a1,d0                               	; 1ea0e
	move.w	d0,copper_wrap_p3_low                        	; 1ea10
	move.w	d0,copper_pitch_p3_low                        	; 1ea16
	swap	d0                                  	; 1ea1c
	move.w	d0,copper_wrap_p3_high                        	; 1ea1e
	move.w	d0,copper_pitch_p3_high                        	; 1ea24
	movea.l	players_buffer,a1                        	; 1ea2a
	adda.l	#$7e0,a1                            	; 1ea30
	move.l	a1,d0                               	; 1ea36
	move.w	d0,copper_players_p1_low                        	; 1ea38
	swap	d0                                  	; 1ea3e
	move.w	d0,copper_players_p1_high                        	; 1ea40
	adda.l	#$2a,a1                             	; 1ea46
	move.l	a1,d0                               	; 1ea4c
	move.w	d0,copper_players_p2_low                        	; 1ea4e
	swap	d0                                  	; 1ea54
	move.w	d0,copper_players_p2_high                        	; 1ea56
	adda.l	#$2a,a1                             	; 1ea5c
	move.l	a1,d0                               	; 1ea62
	move.w	d0,copper_players_p3_low                        	; 1ea64
	swap	d0                                  	; 1ea6a
	move.w	d0,copper_players_p3_high                        	; 1ea6c
	move.l	panel_picture,d0                        	; 1ea72
	subq.l	#$2,d0                              	; 1ea78
	move.w	d0,copper_panel_p1_low                        	; 1ea7a
	swap	d0                                  	; 1ea80
	move.w	d0,copper_panel_p1_high                        	; 1ea82
	swap	d0                                  	; 1ea88
	addi.l	#$28,d0                             	; 1ea8a
	move.w	d0,copper_panel_p2_low                        	; 1ea90
	swap	d0                                  	; 1ea96
	move.w	d0,copper_panel_p2_high                        	; 1ea98
	swap	d0                                  	; 1ea9e
	addi.l	#$28,d0                             	; 1eaa0
	move.w	d0,copper_panel_p3_low                        	; 1eaa6
	swap	d0                                  	; 1eaac
	move.w	d0,copper_panel_p3_high                        	; 1eaae
	swap	d0                                  	; 1eab4
	addi.l	#$28,d0                             	; 1eab6
	move.w	d0,copper_panel_p4_low                        	; 1eabc
	swap	d0                                  	; 1eac2
	move.w	d0,copper_panel_p4_high                        	; 1eac4
	move.w	#$7,d3                              	; 1eaca
	lea.l	copper_pitch_colours,a3                        	; 1eace
	lea.l	pitch_palette,a2                        	; 1ead4

loc_1eada:
	move.w	(a2)+,(a3)                          	; 1eada
	addq.l	#$4,a3                              	; 1eadc
	dbra	d3,loc_1eada                        	; 1eade
	move.w	#$7,d3                              	; 1eae2
	lea.l	copper_panel_colours,a3                        	; 1eae6
	lea.l	panel_palette,a2                        	; 1eaec

loc_1eaf2:
	move.w	(a2)+,(a3)                          	; 1eaf2
	addq.l	#$4,a3                              	; 1eaf4
	dbra	d3,loc_1eaf2                        	; 1eaf6
	move.w	#$7,d3                              	; 1eafa
	lea.l	(custom+color+8*2).l,a3             	; 1eafe
	lea.l	player_palette,a2                        	; 1eb04

loc_1eb0a:
	move.w	(a2)+,(a3)+                         	; 1eb0a
	dbra	d3,loc_1eb0a                        	; 1eb0c
	moveq	#0,d0                               	; 1eb10
	moveq	#0,d1                               	; 1eb12
	jsr	scroll_sync(pc)                     	; 1eb14
	lea.l	(custom+color+16*2).l,a0            	; 1eb18
	move.w	#$f,d0                              	; 1eb1e

loc_1eb22:
	move.w	#$0,(a0)+                           	; 1eb22
	dbra	d0,loc_1eb22                        	; 1eb26
	jsr	net_sprites_on(pc)                       	; 1eb2a
	lea.l	custom.l,a0                         	; 1eb2e
	move.w	#$8380,dmacon(a0)                   	; 1eb34
	rts	                                    	; 1eb3a

; Draws 21 tiles of map row D4 from column D2 into the pitch buffer
draw_tile_row:
	movem.l	d0-d7/a0-a6,tile_row_registers               	; 1eb3c
	lea.l	custom.l,a6                         	; 1eb44
	move.w	#$28,bltdmod(a6)                    	; 1eb4a
	move.w	#$26,bltbmod(a6)                    	; 1eb50
	move.w	#$5cc,bltcon0(a6)                   	; 1eb56
	clr.w	bltcon1(a6)                         	; 1eb5c
	move.w	#$8400,dmacon(a6)                   	; 1eb60
	mulu.w	pitch_width,d4                        	; 1eb66
	add.w	d2,d4                               	; 1eb6c
	move.w	#$14,d2                             	; 1eb6e
	move.l	pitch_buffer_view,d1                        	; 1eb72
	movea.l	pitch_map,a2                        	; 1eb78

loc_1eb7e:
	moveq	#0,d0                               	; 1eb7e
	move.b	(a2,d4.w),d0                        	; 1eb80
	subq.w	#$1,d0                              	; 1eb84
	lsl.w	#$1,d0                              	; 1eb86
	movea.l	frame_offsets,a3                        	; 1eb88
	move.w	(a3,d0.w),d0                        	; 1eb8e
	add.l	pitch_tiles,d0                        	; 1eb92
	move.l	d1,bltdpt(a6)                       	; 1eb98
	move.l	d0,bltbpt(a6)                       	; 1eb9c
	move.w	#$c01,bltsize(a6)                   	; 1eba0

	tst.b	dmaconr(a6)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1eba6:
	btst	#$e,dmaconr(a6)                     	; 1eba6
	bne.s	loc_1eba6                           	; 1ebac
	addq.w	#$1,d4                              	; 1ebae
	addq.l	#$2,d1                              	; 1ebb0
	dbra	d2,loc_1eb7e                        	; 1ebb2
	movem.l	tile_row_registers,d0-d7/a0-a6               	; 1ebb6
	rts	                                    	; 1ebbe

; Registers are saved here instead of on the stack
tile_row_registers:
	dcb.b	64,0                                	; 1ebc0

; Draws 15 tiles of map column D2 from row D4. D6 = where in the row: 0 left, $28 right
draw_tile_column:
	movem.l	d0-d7/a0-a6,tile_column_registers               	; 1ec00
	lea.l	custom.l,a6                         	; 1ec08
	move.w	#$28,bltdmod(a6)                    	; 1ec0e
	move.w	#$26,bltbmod(a6)                    	; 1ec14
	move.w	#$5cc,bltcon0(a6)                   	; 1ec1a
	clr.w	bltcon1(a6)                         	; 1ec20
	move.w	#$8400,dmacon(a6)                   	; 1ec24
	mulu.w	pitch_width,d4                        	; 1ec2a
	add.w	d2,d4                               	; 1ec30
	move.l	pitch_buffer_view,d1                        	; 1ec32
	add.l	d6,d1                               	; 1ec38
	movea.l	pitch_map,a2                        	; 1ec3a
	move.w	#$e,d2                              	; 1ec40

loc_1ec44:
	moveq	#0,d0                               	; 1ec44
	move.b	(a2,d4.w),d0                        	; 1ec46
	subq.w	#$1,d0                              	; 1ec4a
	lsl.w	#$1,d0                              	; 1ec4c
	movea.l	frame_offsets,a3                        	; 1ec4e
	move.w	(a3,d0.w),d0                        	; 1ec54
	add.l	pitch_tiles,d0                        	; 1ec58
	move.l	d1,bltdpt(a6)                       	; 1ec5e
	move.l	d0,bltbpt(a6)                       	; 1ec62
	move.w	#$c01,bltsize(a6)                   	; 1ec66

	tst.b	dmaconr(a6)                         	; the busy flag can lag BLTSIZE: read once and ignore
loc_1ec6c:
	btst	#$e,dmaconr(a6)                     	; 1ec6c
	bne.s	loc_1ec6c                           	; 1ec72
	add.w	pitch_width,d4                        	; 1ec74
	addi.l	#$7e0,d1                            	; 1ec7a
	movea.l	pitch_buffer,a1                        	; 1ec80
	adda.l	#$7620,a1                           	; 1ec86
	cmp.l	a1,d1                               	; 1ec8c
	blt.w	loc_1ec98                           	; 1ec8e
	subi.l	#$7620,d1                           	; 1ec92

loc_1ec98:
	dbra	d2,loc_1ec44                        	; 1ec98
	movem.l	tile_column_registers,d0-d7/a0-a6               	; 1ec9c
	rts	                                    	; 1eca4

; The same for draw_tile_column
tile_column_registers:
	dcb.b	64,0                                	; 1eca6

; camera moves 1/8 of the distance to its target per frame, limited to 16 px
camera_update:
	movea.l	camera_target,a0                        	; 1ece6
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
	move.l	view_x,draw_offset_x                    	; 1ed5e
	move.l	view_y,draw_offset_y                    	; 1ed68
	subi.l	#$c00000,draw_offset_x                  	; 1ed72
	subi.l	#$500000,draw_offset_y                  	; 1ed7c
	rts	                                    	; 1ed86
