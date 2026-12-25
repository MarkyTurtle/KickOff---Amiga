; animate.s - player movement, animation, tackles and fouls


player_run_draw:
	lea.l	run_frames,a2                        	; 242dc
	move.w	pl_frame(a5),d0                     	; 242e2
	move.w	pl_speed(a5),d1                     	; 242e6
	bne.w	loc_242f6                           	; 242ea
	clr.w	pl_frame(a5)                        	; 242ee
	bra.w	loc_24378                           	; 242f2

loc_242f6:
	lsl.w	#$1,d1                              	; 242f6
	add.w	d1,d0                               	; 242f8
	move.w	d0,pl_frame(a5)                     	; 242fa
	moveq	#0,d1                               	; 242fe
	move.b	pl_frame(a5),d1                     	; 24300
	cmpi.w	#$26,d1                             	; 24304
	blt.w	loc_24318                           	; 24308
	subi.w	#$2600,d0                           	; 2430c
	move.w	d0,pl_frame(a5)                     	; 24310
	move.b	pl_frame(a5),d1                     	; 24314

loc_24318:
	lsl.w	#$1,d1                              	; 24318
	move.w	(a2,d1.w),d3                        	; 2431a
	move.w	pl_heading(a5),d4                   	; 2431e
	lsl.w	#$3,d4                              	; 24322
	add.w	d4,d3                               	; 24324
	add.w	kit_frame_offset,d3                        	; 24326
	move.w	pl_heading(a5),d0                   	; 2432c
	lsl.w	#$2,d0                              	; 24330
	lea.l	direction_vectors,a6                	; 24332
	move.w	(a6,d0.w),d1                        	; 24338
	move.w	$2(a6,d0.w),d2                      	; 2433c
	muls.w	pl_speed(a5),d1                     	; 24340
	muls.w	pl_speed(a5),d2                     	; 24344
	add.l	d1,pl_x(a5)                         	; 24348
	add.l	d2,pl_y(a5)                         	; 2434c
	move.w	pl_x(a5),d0                         	; 24350
	move.w	pl_y(a5),d1                         	; 24354
	sub.w	draw_offset_x,d0                        	; 24358
	sub.w	draw_offset_y,d1                        	; 2435e
	subi.w	#$8,d0                              	; 24364
	subi.w	#$8,d1                              	; 24368
	lea.l	pl_blit(a5),a3                      	; 2436c
	jsr	player_draw_xor                     	; 24370
	rts	                                    	; 24376

loc_24378:
	move.w	pl_heading(a5),d3                   	; 24378
	lsl.w	#$3,d3                              	; 2437c
	add.w	kit_frame_offset,d3                        	; 2437e
	move.w	pl_x(a5),d0                         	; 24384
	move.w	pl_y(a5),d1                         	; 24388
	sub.w	draw_offset_x,d0                        	; 2438c
	sub.w	draw_offset_y,d1                        	; 24392
	subi.w	#$8,d0                              	; 24398
	subi.w	#$8,d1                              	; 2439c
	lea.l	pl_blit(a5),a3                      	; 243a0
	jsr	player_draw_xor                     	; 243a4
	rts	                                    	; 243aa

; Throw-in, 3 pictures. All *_draw routines move A5 by his speed and heading, choose his picture and draw him
player_throw_draw:
	move.w	pl_frame(a5),d0                     	; 243ac
	bmi.w	loc_243d2                           	; 243b0
	move.w	pl_speed(a5),d3                     	; 243b4
	add.w	d3,d0                               	; 243b8
	move.w	d0,pl_frame(a5)                     	; 243ba
	moveq	#0,d3                               	; 243be
	move.b	pl_frame(a5),d3                     	; 243c0
	cmpi.w	#$2,d3                              	; 243c4
	blt.w	loc_243d6                           	; 243c8
	move.w	#$ffff,pl_frame(a5)                 	; 243cc

loc_243d2:
	move.w	#$2,d3                              	; 243d2

loc_243d6:
	move.w	pl_heading(a5),d4                   	; 243d6
	lsl.w	#$1,d4                              	; 243da
	add.w	pl_heading(a5),d4                   	; 243dc
	add.w	d4,d3                               	; 243e0
	addi.w	#$40,d3                             	; 243e2
	add.w	kit_frame_offset,d3                        	; 243e6
	move.w	pl_x(a5),d0                         	; 243ec
	move.w	pl_y(a5),d1                         	; 243f0
	sub.w	draw_offset_x,d0                        	; 243f4
	sub.w	draw_offset_y,d1                        	; 243fa
	subi.w	#$8,d0                              	; 24400
	subi.w	#$8,d1                              	; 24404
	lea.l	pl_blit(a5),a3                      	; 24408
	jsr	player_draw_xor                     	; 2440c
	rts	                                    	; 24412

; Sliding: one picture for each heading
player_tackle_draw:
	move.w	pl_heading(a5),d3                   	; 24414
	addi.w	#$58,d3                             	; 24418
	add.w	kit_frame_offset,d3                        	; 2441c
	move.w	pl_heading(a5),d0                   	; 24422
	lsl.w	#$2,d0                              	; 24426
	lea.l	direction_vectors,a6                	; 24428
	move.w	(a6,d0.w),d1                        	; 2442e
	move.w	$2(a6,d0.w),d2                      	; 24432
	muls.w	pl_speed(a5),d1                     	; 24436
	muls.w	pl_speed(a5),d2                     	; 2443a
	add.l	d1,pl_x(a5)                         	; 2443e
	add.l	d2,pl_y(a5)                         	; 24442
	move.w	pl_x(a5),d0                         	; 24446
	move.w	pl_y(a5),d1                         	; 2444a
	sub.w	draw_offset_x,d0                        	; 2444e
	sub.w	draw_offset_y,d1                        	; 24454
	subi.w	#$8,d0                              	; 2445a
	subi.w	#$8,d1                              	; 2445e
	lea.l	pl_blit(a5),a3                      	; 24462
	jsr	player_draw_xor                     	; 24466
	rts	                                    	; 2446c

; Header or jump: 22 steps from header_frames and header_heights
player_header_draw:
	move.w	pl_frame(a5),d4                     	; 2446e
	bmi.w	loc_2448c                           	; 24472
	addi.w	#$80,pl_frame(a5)                   	; 24476
	lsr.w	#$8,d4                              	; 2447c
	cmpi.w	#$16,d4                             	; 2447e
	blt.w	loc_24490                           	; 24482
	move.w	#$ffff,pl_frame(a5)                 	; 24486

loc_2448c:
	move.w	#$15,d4                             	; 2448c

loc_24490:
	lea.l	header_frames,a2                        	; 24490
	move.w	pl_heading(a5),d3                   	; 24496
	lsl.w	#$2,d3                              	; 2449a
	lsl.w	#$1,d4                              	; 2449c
	add.w	(a2,d4.w),d3                        	; 2449e
	addi.w	#$dc,d3                             	; 244a2
	add.w	kit_frame_offset,d3                        	; 244a6
	move.w	pl_heading(a5),d0                   	; 244ac
	lsl.w	#$2,d0                              	; 244b0
	lea.l	direction_vectors,a6                	; 244b2
	move.w	(a6,d0.w),d1                        	; 244b8
	move.w	$2(a6,d0.w),d2                      	; 244bc
	muls.w	pl_speed(a5),d1                     	; 244c0
	muls.w	pl_speed(a5),d2                     	; 244c4
	add.l	d1,pl_x(a5)                         	; 244c8
	add.l	d2,pl_y(a5)                         	; 244cc
	lea.l	header_heights,a2                        	; 244d0
	move.w	pl_x(a5),d0                         	; 244d6
	move.w	pl_y(a5),d1                         	; 244da
	add.w	(a2,d4.w),d1                        	; 244de
	sub.w	draw_offset_x,d0                        	; 244e2
	sub.w	draw_offset_y,d1                        	; 244e8
	subi.w	#$8,d0                              	; 244ee
	subi.w	#$8,d1                              	; 244f2
	lea.l	pl_blit(a5),a3                      	; 244f6
	jsr	player_draw_xor                     	; 244fa
	rts	                                    	; 24500

; Falling. pl_timer = how long he stays down
player_fall_draw:
	move.w	pl_frame(a5),d4                     	; 24502
	bmi.w	loc_24534                           	; 24506
	addi.w	#$20,d4                             	; 2450a
	cmpi.w	#$300,d4                            	; 2450e
	blt.w	loc_24526                           	; 24512
	cmp.w	pl_timer(a5),d4                     	; 24516
	bgt.w	loc_2452e                           	; 2451a
	move.w	d4,pl_frame(a5)                     	; 2451e
	bra.w	loc_24534                           	; 24522

loc_24526:
	move.w	d4,pl_frame(a5)                     	; 24526
	bra.w	loc_24538                           	; 2452a

loc_2452e:
	move.w	#$ffff,pl_frame(a5)                 	; 2452e

loc_24534:
	move.w	#$200,d4                            	; 24534

loc_24538:
	lsr.w	#$8,d4                              	; 24538
	move.w	pl_heading(a5),d3                   	; 2453a
	move.w	d3,d5                               	; 2453e
	lsl.w	#$1,d3                              	; 24540
	add.w	d5,d3                               	; 24542
	add.w	d4,d3                               	; 24544
	addi.w	#$10c,d3                            	; 24546
	add.w	kit_frame_offset,d3                        	; 2454a
	move.w	pl_heading(a5),d0                   	; 24550
	lsl.w	#$2,d0                              	; 24554
	lea.l	direction_vectors,a6                	; 24556
	move.w	(a6,d0.w),d1                        	; 2455c
	move.w	$2(a6,d0.w),d2                      	; 24560
	muls.w	pl_speed(a5),d1                     	; 24564
	muls.w	pl_speed(a5),d2                     	; 24568
	add.l	d1,pl_x(a5)                         	; 2456c
	add.l	d2,pl_y(a5)                         	; 24570
	move.w	pl_x(a5),d0                         	; 24574
	move.w	pl_y(a5),d1                         	; 24578
	sub.w	draw_offset_x,d0                        	; 2457c
	sub.w	draw_offset_y,d1                        	; 24582
	subi.w	#$8,d0                              	; 24588
	subi.w	#$8,d1                              	; 2458c
	lea.l	pl_blit(a5),a3                      	; 24590
	jsr	player_draw_xor                     	; 24594
	rts	                                    	; 2459a

; Getting up
player_get_up_draw:
	move.w	pl_frame(a5),d4                     	; 2459c
	bmi.w	loc_245ce                           	; 245a0
	addi.w	#$10,d4                             	; 245a4
	cmpi.w	#$300,d4                            	; 245a8
	blt.w	loc_245c0                           	; 245ac
	cmpi.w	#$500,d4                            	; 245b0
	bgt.w	loc_245c8                           	; 245b4
	move.w	d4,pl_frame(a5)                     	; 245b8
	bra.w	loc_245ce                           	; 245bc

loc_245c0:
	move.w	d4,pl_frame(a5)                     	; 245c0
	bra.w	loc_245d2                           	; 245c4

loc_245c8:
	move.w	#$ffff,pl_frame(a5)                 	; 245c8

loc_245ce:
	move.w	#$200,d4                            	; 245ce

loc_245d2:
	lsr.w	#$8,d4                              	; 245d2
	move.w	pl_heading(a5),d3                   	; 245d4
	move.w	d3,d5                               	; 245d8
	lsl.w	#$1,d3                              	; 245da
	add.w	d5,d3                               	; 245dc
	add.w	d4,d3                               	; 245de
	addi.w	#$124,d3                            	; 245e0
	add.w	kit_frame_offset,d3                        	; 245e4
	move.w	pl_heading(a5),d0                   	; 245ea
	lsl.w	#$2,d0                              	; 245ee
	lea.l	direction_vectors,a6                	; 245f0
	move.w	(a6,d0.w),d1                        	; 245f6
	move.w	$2(a6,d0.w),d2                      	; 245fa
	muls.w	pl_speed(a5),d1                     	; 245fe
	muls.w	pl_speed(a5),d2                     	; 24602
	add.l	d1,pl_x(a5)                         	; 24606
	add.l	d2,pl_y(a5)                         	; 2460a
	move.w	pl_x(a5),d0                         	; 2460e
	move.w	pl_y(a5),d1                         	; 24612
	sub.w	draw_offset_x,d0                        	; 24616
	sub.w	draw_offset_y,d1                        	; 2461c
	subi.w	#$8,d0                              	; 24622
	subi.w	#$8,d1                              	; 24626
	lea.l	pl_blit(a5),a3                      	; 2462a
	jsr	player_draw_xor                     	; 2462e
	rts	                                    	; 24634

; The goalkeeper running. Counts his strides in keeper_steps
keeper_run_draw:
	lea.l	keeper_run_frames,a2                        	; 24636
	move.w	pl_frame(a5),d0                     	; 2463c
	move.w	pl_speed(a5),d1                     	; 24640
	bne.w	loc_2464c                           	; 24644
	clr.w	pl_frame(a5)                        	; 24648

loc_2464c:
	lsl.w	#$1,d1                              	; 2464c
	add.w	d1,d0                               	; 2464e
	move.w	d0,pl_frame(a5)                     	; 24650
	moveq	#0,d1                               	; 24654
	move.b	pl_frame(a5),d1                     	; 24656
	cmpi.w	#$26,d1                             	; 2465a
	blt.w	loc_24676                           	; 2465e
	subi.w	#$2600,d0                           	; 24662
	addi.w	#$1,keeper_steps                       	; 24666
	move.w	d0,pl_frame(a5)                     	; 2466e
	move.b	pl_frame(a5),d1                     	; 24672

loc_24676:
	lsl.w	#$1,d1                              	; 24676
	move.w	(a2,d1.w),d3                        	; 24678
	move.w	pl_heading(a5),d4                   	; 2467c
	move.w	d4,d5                               	; 24680
	lsl.w	#$3,d4                              	; 24682
	sub.w	d5,d4                               	; 24684
	add.w	d4,d3                               	; 24686
	addi.w	#$1a4,d3                            	; 24688
	move.w	pl_heading(a5),d0                   	; 2468c
	lsl.w	#$2,d0                              	; 24690
	lea.l	direction_vectors,a6                	; 24692
	move.w	(a6,d0.w),d1                        	; 24698
	move.w	$2(a6,d0.w),d2                      	; 2469c
	muls.w	pl_speed(a5),d1                     	; 246a0
	muls.w	pl_speed(a5),d2                     	; 246a4
	add.l	d1,pl_x(a5)                         	; 246a8
	add.l	d2,pl_y(a5)                         	; 246ac
	move.w	pl_x(a5),d0                         	; 246b0
	move.w	pl_y(a5),d1                         	; 246b4
	sub.w	draw_offset_x,d0                        	; 246b8
	sub.w	draw_offset_y,d1                        	; 246be
	subi.w	#$8,d0                              	; 246c4
	subi.w	#$8,d1                              	; 246c8
	lea.l	pl_blit(a5),a3                      	; 246cc
	jsr	player_draw_xor                     	; 246d0
	rts	                                    	; 246d6

; The same with the ball in his hands
keeper_carry_draw:
	lea.l	keeper_run_frames,a2                        	; 246d8
	move.w	pl_frame(a5),d0                     	; 246de
	move.w	pl_speed(a5),d1                     	; 246e2
	bne.w	loc_246ee                           	; 246e6
	clr.w	pl_frame(a5)                        	; 246ea

loc_246ee:
	lsl.w	#$1,d1                              	; 246ee
	add.w	d1,d0                               	; 246f0
	move.w	d0,pl_frame(a5)                     	; 246f2
	moveq	#0,d1                               	; 246f6
	move.b	pl_frame(a5),d1                     	; 246f8
	cmpi.w	#$26,d1                             	; 246fc
	blt.w	loc_24718                           	; 24700
	subi.w	#$2600,d0                           	; 24704
	move.w	d0,pl_frame(a5)                     	; 24708
	addi.w	#$1,keeper_steps                       	; 2470c
	move.b	pl_frame(a5),d1                     	; 24714

loc_24718:
	lsl.w	#$1,d1                              	; 24718
	move.w	(a2,d1.w),d3                        	; 2471a
	move.w	pl_heading(a5),d4                   	; 2471e
	move.w	d4,d5                               	; 24722
	lsl.w	#$3,d4                              	; 24724
	sub.w	d5,d4                               	; 24726
	add.w	d4,d3                               	; 24728
	addi.w	#$1dc,d3                            	; 2472a
	move.w	pl_heading(a5),d0                   	; 2472e
	lsl.w	#$2,d0                              	; 24732
	lea.l	direction_vectors,a6                	; 24734
	move.w	(a6,d0.w),d1                        	; 2473a
	move.w	$2(a6,d0.w),d2                      	; 2473e
	muls.w	pl_speed(a5),d1                     	; 24742
	muls.w	pl_speed(a5),d2                     	; 24746
	add.l	d1,pl_x(a5)                         	; 2474a
	add.l	d2,pl_y(a5)                         	; 2474e
	move.w	pl_x(a5),d0                         	; 24752
	move.w	pl_y(a5),d1                         	; 24756
	sub.w	draw_offset_x,d0                        	; 2475a
	sub.w	draw_offset_y,d1                        	; 24760
	subi.w	#$8,d0                              	; 24766
	subi.w	#$8,d1                              	; 2476a
	lea.l	pl_blit(a5),a3                      	; 2476e
	jsr	player_draw_xor                     	; 24772
	rts	                                    	; 24778

; Jump
keeper_jump_draw:
	move.w	pl_frame(a5),d4                     	; 2477a
	bmi.w	loc_24798                           	; 2477e
	addi.w	#$100,pl_frame(a5)                  	; 24782
	lsr.w	#$8,d4                              	; 24788
	cmpi.w	#$f,d4                              	; 2478a
	blt.w	loc_2479c                           	; 2478e
	move.w	#$ffff,pl_frame(a5)                 	; 24792

loc_24798:
	move.w	#$e,d4                              	; 24798

loc_2479c:
	lea.l	keeper_jump_frames,a2                        	; 2479c
	move.w	pl_heading(a5),d3                   	; 247a2
	move.w	d3,d5                               	; 247a6
	lsl.w	#$1,d3                              	; 247a8
	add.w	d5,d3                               	; 247aa
	lsl.w	#$1,d4                              	; 247ac
	add.w	(a2,d4.w),d3                        	; 247ae
	addi.w	#$214,d3                            	; 247b2
	move.w	pl_heading(a5),d0                   	; 247b6
	lsl.w	#$2,d0                              	; 247ba
	lea.l	direction_vectors,a6                	; 247bc
	move.w	(a6,d0.w),d1                        	; 247c2
	move.w	$2(a6,d0.w),d2                      	; 247c6
	muls.w	pl_speed(a5),d1                     	; 247ca
	muls.w	pl_speed(a5),d2                     	; 247ce
	add.l	d1,pl_x(a5)                         	; 247d2
	add.l	d2,pl_y(a5)                         	; 247d6
	lea.l	keeper_jump_heights,a2                        	; 247da
	move.w	pl_x(a5),d0                         	; 247e0
	move.w	pl_y(a5),d1                         	; 247e4
	add.w	(a2,d4.w),d1                        	; 247e8
	sub.w	draw_offset_x,d0                        	; 247ec
	sub.w	draw_offset_y,d1                        	; 247f2
	subi.w	#$8,d0                              	; 247f8
	subi.w	#$b,d1                              	; 247fc
	lea.l	pl_blit(a5),a3                      	; 24800
	jsr	player_draw_xor                     	; 24804
	rts	                                    	; 2480a

; Coming down
keeper_land_draw:
	move.w	pl_frame(a5),d4                     	; 2480c
	bmi.w	loc_2482a                           	; 24810
	addi.w	#$100,pl_frame(a5)                  	; 24814
	lsr.w	#$8,d4                              	; 2481a
	cmpi.w	#$f,d4                              	; 2481c
	blt.w	loc_2482e                           	; 24820
	move.w	#$ffff,pl_frame(a5)                 	; 24824

loc_2482a:
	move.w	#$e,d4                              	; 2482a

loc_2482e:
	lea.l	keeper_land_frames,a2                        	; 2482e
	move.w	pl_heading(a5),d3                   	; 24834
	move.w	d3,d5                               	; 24838
	lsl.w	#$1,d3                              	; 2483a
	add.w	d5,d3                               	; 2483c
	lsl.w	#$1,d4                              	; 2483e
	add.w	(a2,d4.w),d3                        	; 24840
	addi.w	#$214,d3                            	; 24844
	move.w	pl_heading(a5),d0                   	; 24848
	lsl.w	#$2,d0                              	; 2484c
	lea.l	direction_vectors,a6                	; 2484e
	move.w	(a6,d0.w),d1                        	; 24854
	move.w	$2(a6,d0.w),d2                      	; 24858
	muls.w	pl_speed(a5),d1                     	; 2485c
	muls.w	pl_speed(a5),d2                     	; 24860
	add.l	d1,pl_x(a5)                         	; 24864
	add.l	d2,pl_y(a5)                         	; 24868
	lea.l	keeper_land_heights,a2                        	; 2486c
	move.w	pl_x(a5),d0                         	; 24872
	move.w	pl_y(a5),d1                         	; 24876
	add.w	(a2,d4.w),d1                        	; 2487a
	sub.w	draw_offset_x,d0                        	; 2487e
	sub.w	draw_offset_y,d1                        	; 24884
	subi.w	#$8,d0                              	; 2488a
	subi.w	#$b,d1                              	; 2488e
	lea.l	pl_blit(a5),a3                      	; 24892
	jsr	player_draw_xor                     	; 24896
	rts	                                    	; 2489c

; Coming down with the ball
keeper_land_ball_draw:
	move.w	pl_frame(a5),d4                     	; 2489e
	bmi.w	loc_248bc                           	; 248a2
	addi.w	#$100,pl_frame(a5)                  	; 248a6
	lsr.w	#$8,d4                              	; 248ac
	cmpi.w	#$f,d4                              	; 248ae
	blt.w	loc_248c0                           	; 248b2
	move.w	#$ffff,pl_frame(a5)                 	; 248b6

loc_248bc:
	move.w	#$e,d4                              	; 248bc

loc_248c0:
	lea.l	keeper_land_ball_frames,a2                        	; 248c0
	move.w	pl_heading(a5),d3                   	; 248c6
	move.w	d3,d5                               	; 248ca
	lsl.w	#$1,d3                              	; 248cc
	add.w	d5,d3                               	; 248ce
	lsl.w	#$1,d4                              	; 248d0
	add.w	(a2,d4.w),d3                        	; 248d2
	addi.w	#$22c,d3                            	; 248d6
	move.w	pl_heading(a5),d0                   	; 248da
	lsl.w	#$2,d0                              	; 248de
	lea.l	direction_vectors,a6                	; 248e0
	move.w	(a6,d0.w),d1                        	; 248e6
	move.w	$2(a6,d0.w),d2                      	; 248ea
	muls.w	pl_speed(a5),d1                     	; 248ee
	muls.w	pl_speed(a5),d2                     	; 248f2
	add.l	d1,pl_x(a5)                         	; 248f6
	add.l	d2,pl_y(a5)                         	; 248fa
	lea.l	keeper_land_ball_heights,a2                        	; 248fe
	move.w	pl_x(a5),d0                         	; 24904
	move.w	pl_y(a5),d1                         	; 24908
	add.w	(a2,d4.w),d1                        	; 2490c
	sub.w	draw_offset_x,d0                        	; 24910
	sub.w	draw_offset_y,d1                        	; 24916
	subi.w	#$8,d0                              	; 2491c
	subi.w	#$b,d1                              	; 24920
	lea.l	pl_blit(a5),a3                      	; 24924
	jsr	player_draw_xor                     	; 24928
	rts	                                    	; 2492e

; Low dive, 20 steps
keeper_dive_low_draw:
	move.w	pl_frame(a5),d4                     	; 24930
	bmi.w	loc_2494e                           	; 24934
	addi.w	#$aa,pl_frame(a5)                   	; 24938
	lsr.w	#$8,d4                              	; 2493e
	cmpi.w	#$14,d4                             	; 24940
	blt.w	loc_24952                           	; 24944
	move.w	#$ffff,pl_frame(a5)                 	; 24948

loc_2494e:
	move.w	#$13,d4                             	; 2494e

loc_24952:
	lea.l	keeper_dive_frames,a2                        	; 24952
	move.w	#$25c,d3                            	; 24958
	cmpi.w	#$4,pl_heading(a5)                  	; 2495c
	bge.w	loc_2496a                           	; 24962
	addi.w	#$4,d3                              	; 24966

loc_2496a:
	move.w	pl_heading(a5),d0                   	; 2496a
	subi.w	#$2,d0                              	; 2496e
	andi.w	#$7,d0                              	; 24972
	cmpi.w	#$4,d0                              	; 24976
	bge.w	loc_24982                           	; 2497a
	addi.w	#$8,d3                              	; 2497e

loc_24982:
	lsl.w	#$1,d4                              	; 24982
	add.w	(a2,d4.w),d3                        	; 24984
	move.w	pl_x(a5),d0                         	; 24988
	move.w	pl_y(a5),d1                         	; 2498c
	sub.w	draw_offset_x,d0                        	; 24990
	sub.w	draw_offset_y,d1                        	; 24996
	lea.l	keeper_dive_low_heights,a2                        	; 2499c
	add.w	(a2,d4.w),d1                        	; 249a2
	subi.w	#$8,d0                              	; 249a6
	subi.w	#$b,d1                              	; 249aa
	lea.l	pl_blit(a5),a3                      	; 249ae
	jsr	player_draw_xor                     	; 249b2
	rts	                                    	; 249b8

; Low dive with the ball
keeper_dive_low_ball_draw:
	move.w	pl_frame(a5),d4                     	; 249ba
	bmi.w	loc_249d8                           	; 249be
	addi.w	#$aa,pl_frame(a5)                   	; 249c2
	lsr.w	#$8,d4                              	; 249c8
	cmpi.w	#$14,d4                             	; 249ca
	blt.w	loc_249dc                           	; 249ce
	move.w	#$ffff,pl_frame(a5)                 	; 249d2

loc_249d8:
	move.w	#$13,d4                             	; 249d8

loc_249dc:
	lea.l	keeper_dive_frames,a2                        	; 249dc
	move.w	#$26c,d3                            	; 249e2
	cmpi.w	#$4,pl_heading(a5)                  	; 249e6
	bge.w	loc_249f4                           	; 249ec
	addi.w	#$4,d3                              	; 249f0

loc_249f4:
	move.w	pl_heading(a5),d0                   	; 249f4
	subi.w	#$2,d0                              	; 249f8
	andi.w	#$7,d0                              	; 249fc
	cmpi.w	#$4,d0                              	; 24a00
	bge.w	loc_24a0c                           	; 24a04
	addi.w	#$8,d3                              	; 24a08

loc_24a0c:
	lsl.w	#$1,d4                              	; 24a0c
	add.w	(a2,d4.w),d3                        	; 24a0e
	move.w	pl_x(a5),d0                         	; 24a12
	move.w	pl_y(a5),d1                         	; 24a16
	sub.w	draw_offset_x,d0                        	; 24a1a
	sub.w	draw_offset_y,d1                        	; 24a20
	lea.l	keeper_dive_low_heights,a2                        	; 24a26
	add.w	(a2,d4.w),d1                        	; 24a2c
	subi.w	#$8,d0                              	; 24a30
	subi.w	#$b,d1                              	; 24a34
	lea.l	pl_blit(a5),a3                      	; 24a38
	jsr	player_draw_xor                     	; 24a3c
	rts	                                    	; 24a42

; High dive
keeper_dive_high_draw:
	move.w	pl_frame(a5),d4                     	; 24a44
	bmi.w	loc_24a62                           	; 24a48
	addi.w	#$aa,pl_frame(a5)                   	; 24a4c
	lsr.w	#$8,d4                              	; 24a52
	cmpi.w	#$14,d4                             	; 24a54
	blt.w	loc_24a66                           	; 24a58
	move.w	#$ffff,pl_frame(a5)                 	; 24a5c

loc_24a62:
	move.w	#$13,d4                             	; 24a62

loc_24a66:
	lea.l	keeper_dive_frames,a2                        	; 24a66
	move.w	#$25c,d3                            	; 24a6c
	cmpi.w	#$4,pl_heading(a5)                  	; 24a70
	bge.w	loc_24a7e                           	; 24a76
	addi.w	#$4,d3                              	; 24a7a

loc_24a7e:
	move.w	pl_heading(a5),d0                   	; 24a7e
	subi.w	#$2,d0                              	; 24a82
	andi.w	#$7,d0                              	; 24a86
	cmpi.w	#$4,d0                              	; 24a8a
	bge.w	loc_24a96                           	; 24a8e
	addi.w	#$8,d3                              	; 24a92

loc_24a96:
	lsl.w	#$1,d4                              	; 24a96
	add.w	(a2,d4.w),d3                        	; 24a98
	move.w	pl_x(a5),d0                         	; 24a9c
	move.w	pl_y(a5),d1                         	; 24aa0
	sub.w	draw_offset_x,d0                        	; 24aa4
	sub.w	draw_offset_y,d1                        	; 24aaa
	subi.w	#$8,d0                              	; 24ab0
	subi.w	#$b,d1                              	; 24ab4
	lea.l	keeper_dive_high_heights,a2                        	; 24ab8
	add.w	(a2,d4.w),d1                        	; 24abe
	lea.l	pl_blit(a5),a3                      	; 24ac2
	jsr	player_draw_xor                     	; 24ac6
	rts	                                    	; 24acc

; High dive with the ball
keeper_dive_high_ball_draw:
	move.w	pl_frame(a5),d4                     	; 24ace
	bmi.w	loc_24aec                           	; 24ad2
	addi.w	#$aa,pl_frame(a5)                   	; 24ad6
	lsr.w	#$8,d4                              	; 24adc
	cmpi.w	#$14,d4                             	; 24ade
	blt.w	loc_24af0                           	; 24ae2
	move.w	#$ffff,pl_frame(a5)                 	; 24ae6

loc_24aec:
	move.w	#$13,d4                             	; 24aec

loc_24af0:
	lea.l	keeper_dive_frames,a2                        	; 24af0
	move.w	#$26c,d3                            	; 24af6
	cmpi.w	#$4,pl_heading(a5)                  	; 24afa
	bge.w	loc_24b08                           	; 24b00
	addi.w	#$4,d3                              	; 24b04

loc_24b08:
	move.w	pl_heading(a5),d0                   	; 24b08
	subi.w	#$2,d0                              	; 24b0c
	andi.w	#$7,d0                              	; 24b10
	cmpi.w	#$4,d0                              	; 24b14
	bge.w	loc_24b20                           	; 24b18
	addi.w	#$8,d3                              	; 24b1c

loc_24b20:
	lsl.w	#$1,d4                              	; 24b20
	add.w	(a2,d4.w),d3                        	; 24b22
	cmpi.w	#$4,pl_heading(a5)                  	; 24b26
	blt.w	loc_24b3c                           	; 24b2c
	move.w	pl_speed(a5),d1                     	; 24b30
	muls.w	#$fc18,d1                           	; 24b34
	bra.w	loc_24b44                           	; 24b38

loc_24b3c:
	move.w	pl_speed(a5),d1                     	; 24b3c
	muls.w	#$3e8,d1                            	; 24b40

loc_24b44:
	add.l	d1,pl_x(a5)                         	; 24b44
	move.w	pl_x(a5),d0                         	; 24b48
	move.w	pl_y(a5),d1                         	; 24b4c
	sub.w	draw_offset_x,d0                        	; 24b50
	sub.w	draw_offset_y,d1                        	; 24b56
	subi.w	#$8,d0                              	; 24b5c
	subi.w	#$b,d1                              	; 24b60
	lea.l	keeper_dive_high_heights,a2                        	; 24b64
	add.w	(a2,d4.w),d1                        	; 24b6a
	lea.l	pl_blit(a5),a3                      	; 24b6e
	jsr	player_draw_xor                     	; 24b72
	rts	                                    	; 24b78

; Throwing out
keeper_throw_draw:
	move.w	pl_frame(a5),d0                     	; 24b7a
	bmi.w	loc_24b9e                           	; 24b7e
	addi.w	#$64,d0                             	; 24b82
	move.w	d0,pl_frame(a5)                     	; 24b86
	moveq	#0,d3                               	; 24b8a
	move.b	pl_frame(a5),d3                     	; 24b8c
	cmpi.w	#$3,d3                              	; 24b90
	blt.w	loc_24ba2                           	; 24b94
	move.w	#$ffff,pl_frame(a5)                 	; 24b98

loc_24b9e:
	move.w	#$2,d3                              	; 24b9e

loc_24ba2:
	move.w	pl_heading(a5),d4                   	; 24ba2
	lsl.w	#$1,d4                              	; 24ba6
	add.w	pl_heading(a5),d4                   	; 24ba8
	add.w	d4,d3                               	; 24bac
	addi.w	#$244,d3                            	; 24bae
	move.w	pl_x(a5),d0                         	; 24bb2
	move.w	pl_y(a5),d1                         	; 24bb6
	sub.w	draw_offset_x,d0                        	; 24bba
	sub.w	draw_offset_y,d1                        	; 24bc0
	subi.w	#$8,d0                              	; 24bc6
	subi.w	#$8,d1                              	; 24bca
	lea.l	pl_blit(a5),a3                      	; 24bce
	jsr	player_draw_xor                     	; 24bd2
	rts	                                    	; 24bd8

; The scorer jumps
player_celebrate_draw:
	move.w	pl_frame(a5),d4                     	; 24bda
	bmi.w	loc_24bf8                           	; 24bde
	addi.w	#$80,pl_frame(a5)                   	; 24be2
	lsr.w	#$8,d4                              	; 24be8
	cmpi.w	#$16,d4                             	; 24bea
	blt.w	loc_24bfc                           	; 24bee
	move.w	#$ffff,pl_frame(a5)                 	; 24bf2

loc_24bf8:
	move.w	#$15,d4                             	; 24bf8

loc_24bfc:
	lea.l	header_frames,a2                        	; 24bfc
	move.w	pl_heading(a5),d3                   	; 24c02
	lsr.w	#$1,d3                              	; 24c06
	lsl.w	#$2,d3                              	; 24c08
	lsl.w	#$1,d4                              	; 24c0a
	add.w	(a2,d4.w),d3                        	; 24c0c
	addi.w	#$fc,d3                             	; 24c10
	add.w	kit_frame_offset,d3                        	; 24c14
	move.w	pl_heading(a5),d0                   	; 24c1a
	lsl.w	#$2,d0                              	; 24c1e
	lea.l	direction_vectors,a6                	; 24c20
	move.w	(a6,d0.w),d1                        	; 24c26
	move.w	$2(a6,d0.w),d2                      	; 24c2a
	muls.w	pl_speed(a5),d1                     	; 24c2e
	muls.w	pl_speed(a5),d2                     	; 24c32
	add.l	d1,pl_x(a5)                         	; 24c36
	add.l	d2,pl_y(a5)                         	; 24c3a
	lea.l	header_heights,a2                        	; 24c3e
	move.w	pl_x(a5),d0                         	; 24c44
	move.w	pl_y(a5),d1                         	; 24c48
	add.w	(a2,d4.w),d1                        	; 24c4c
	sub.w	draw_offset_x,d0                        	; 24c50
	sub.w	draw_offset_y,d1                        	; 24c56
	subi.w	#$8,d0                              	; 24c5c
	subi.w	#$8,d1                              	; 24c60
	lea.l	pl_blit(a5),a3                      	; 24c64
	jsr	player_draw_xor                     	; 24c68
	rts	                                    	; 24c6e

; Counts the running steps like player_run_draw but only erases him: makes a booked player flash
player_flash_off:
	lea.l	run_frames,a2                        	; 24c70
	move.w	pl_frame(a5),d0                     	; 24c76
	move.w	pl_speed(a5),d1                     	; 24c7a
	bne.w	loc_24c86                           	; 24c7e
	clr.w	pl_frame(a5)                        	; 24c82

loc_24c86:
	lsl.w	#$1,d1                              	; 24c86
	add.w	d1,d0                               	; 24c88
	move.w	d0,pl_frame(a5)                     	; 24c8a
	moveq	#0,d1                               	; 24c8e
	move.b	pl_frame(a5),d1                     	; 24c90
	cmpi.w	#$26,d1                             	; 24c94
	blt.w	loc_24ca8                           	; 24c98
	subi.w	#$2600,d0                           	; 24c9c
	move.w	d0,pl_frame(a5)                     	; 24ca0
	move.b	pl_frame(a5),d1                     	; 24ca4

loc_24ca8:
	lsl.w	#$1,d1                              	; 24ca8
	move.w	(a2,d1.w),d3                        	; 24caa
	move.w	pl_heading(a5),d4                   	; 24cae
	lsl.w	#$3,d4                              	; 24cb2
	add.w	d4,d3                               	; 24cb4
	add.w	kit_frame_offset,d3                        	; 24cb6
	move.w	pl_heading(a5),d0                   	; 24cbc
	lsl.w	#$2,d0                              	; 24cc0
	lea.l	direction_vectors,a6                	; 24cc2
	move.w	(a6,d0.w),d1                        	; 24cc8
	move.w	$2(a6,d0.w),d2                      	; 24ccc
	muls.w	pl_speed(a5),d1                     	; 24cd0
	muls.w	pl_speed(a5),d2                     	; 24cd4
	add.l	d1,pl_x(a5)                         	; 24cd8
	add.l	d2,pl_y(a5)                         	; 24cdc
	lea.l	pl_blit(a5),a3                      	; 24ce0
	jsr	xor_erase                           	; 24ce4
	clr.l	pl_blit(a5)                         	; 24cea
	rts	                                    	; 24cee

; Runs A5 for the ball, wherever and with whomever it is, and takes it if he can
chase_ball:
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 24cf0
	movea.l	#$0,a4                              	; 24cf6
	tst.l	tm_owner(a0)                        	; 24cfc
	bne.w	loc_24dae                           	; 24d00
	tst.l	tm_owner(a1)                        	; 24d04
	bne.w	loc_24d2c                           	; 24d08
	cmpi.l	#$40,pl_ball_distance(a5)           	; 24d0c
	bgt.w	loc_24d80                           	; 24d14
	clr.w	pl_speed(a5)                        	; 24d18
	cmpi.w	#$c,ball_z                          	; 24d1c
	bgt.w	loc_24d80                           	; 24d24
	bra.w	win_loose_ball                           	; 24d28

loc_24d2c:
	movea.l	tm_owner(a1),a4                     	; 24d2c
	move.w	pl_x(a4),d0                         	; 24d30
	move.w	pl_y(a4),d1                         	; 24d34
	jsr	distance_sq                         	; 24d38
	cmpi.l	#$64,d0                             	; 24d3e
	bgt.w	loc_24d4e                           	; 24d44
	jmp	contest_ball                           	; 24d48

loc_24d4e:
	cmpi.l	#$40,pl_ball_distance(a5)           	; 24d4e
	bgt.w	loc_24d80                           	; 24d56
	clr.w	pl_speed(a5)                        	; 24d5a
	cmpi.w	#$c,ball_z                          	; 24d5e
	bgt.w	loc_24d80                           	; 24d66
	cmpi.l	#$40,pl_ball_distance(a4)           	; 24d6a
	blt.w	loc_24d80                           	; 24d72
	move.w	#$a,pl_no_touch(a4)                 	; 24d76
	bra.w	win_loose_ball                           	; 24d7c

loc_24d80:
	cmpa.l	tm_second_nearest(a0),a5            	; 24d80
	bne.w	loc_24da8                           	; 24d84
	movea.l	tm_nearest(a0),a4                   	; 24d88
	move.w	pl_x(a4),d0                         	; 24d8c
	move.w	pl_y(a4),d1                         	; 24d90
	jsr	distance_sq                         	; 24d94
	cmpi.l	#$2710,d0                           	; 24d9a
	bgt.w	loc_24da8                           	; 24da0
	clr.w	pl_speed(a5)                        	; 24da4

loc_24da8:
	jmp	run_at_ball                           	; 24da8

loc_24dae:
	movea.l	tm_owner(a0),a4                     	; 24dae
	move.w	pl_x(a4),d0                         	; 24db2
	move.w	pl_y(a4),d1                         	; 24db6
	jsr	distance_sq                         	; 24dba
	cmpi.l	#$9c4,d0                            	; 24dc0
	bgt.w	loc_24dd0                           	; 24dc6
	clr.w	pl_speed(a5)                        	; 24dca
	rts	                                    	; 24dce

loc_24dd0:
	cmpi.l	#$40,pl_ball_distance(a5)           	; 24dd0
	bgt.w	loc_24df4                           	; 24dd8
	cmpi.w	#$c,ball_z                          	; 24ddc
	bgt.w	loc_24df4                           	; 24de4
	move.w	#$14,pl_no_touch(a4)                	; 24de8
	jmp	win_loose_ball                           	; 24dee

loc_24df4:
	jmp	run_at_ball                           	; 24df4

; Nobody's ball is at his feet: he is the owner
win_loose_ball:
	move.l	a5,tm_owner(a0)                     	; 24dfa
	cmpa.w	#0,a4					; original bug: a4 is 0 when the ball was loose, and the
	beq.s	.loose					; next line then wrote to address $1E, a CPU vector
	move.w	#$a,pl_hold(a4)                     	; 24dfe
.loose:
	clr.l	tm_owner(a1)                        	; 24e04
	jsr	note_ball_owner                     	; 24e08
	rts	                                    	; 24e0e

; two players meet: the angle between them picks one of six outcomes from contest_table
contest_ball:
	tst.w	foul_flag                           	; 24e10
	beq.w	loc_24e1c                           	; 24e16
	rts	                                    	; 24e1a

loc_24e1c:
	tst.w	pl_number(a4)                       	; 24e1c
	beq.w	contest_nothing                           	; 24e20
	tst.w	pl_speed(a4)                        	; 24e24
	beq.w	take_from_standing                           	; 24e28
	tst.w	pl_speed(a5)                        	; 24e2c
	beq.w	contest_nothing                           	; 24e30
	move.w	pl_x(a4),d0                         	; 24e34
	move.w	pl_y(a4),d1                         	; 24e38
	jsr	direction_to                        	; 24e3c
	move.w	pl_heading(a4),d2                   	; 24e42
	move.w	pl_heading(a5),d3                   	; 24e46
	sub.w	d2,d4                               	; 24e4a
	andi.w	#$7,d4                              	; 24e4c
	sub.w	d2,d3                               	; 24e50
	andi.w	#$7,d3                              	; 24e52
	lsl.w	#$3,d4                              	; 24e56
	add.w	d4,d3                               	; 24e58
	lea.l	contest_table,a2                        	; 24e5a
	move.b	(a2,d3.w),d0                        	; 24e60
	ext.w	d0                                  	; 24e64
	lea.l	animation_actions,a3                	; 24e66
	lsl.w	#$2,d0                              	; 24e6c
	movea.l	(a3,d0.w),a2                        	; 24e6e
	jmp	(a2)                                	; 24e72

; The six outcomes, called through animation_actions
contest_nothing:
	rts	                                    	; 24e74

; The one nearer the ball
contest_nearest:
	move.l	pl_ball_distance(a4),d0             	; 24e76
	cmp.l	pl_ball_distance(a5),d0             	; 24e7a
	bgt.w	contest_won                           	; 24e7e
	bra.w	contest_lost                           	; 24e82

; The opponent loses the ball and is held for 10 frames
contest_win:
	clr.l	tm_owner(a1)                        	; 24e86
	move.w	#$a,pl_no_touch(a4)                 	; 24e8a
	move.w	#$1e,pl_state(a4)                   	; 24e90  state 30: player_kicked
	rts	                                    	; 24e96

; A5 is held for 10 frames
contest_bounce:
	move.w	#$a,pl_no_touch(a5)                 	; 24e98
	move.w	#$1e,pl_state(a5)                   	; 24e9e  state 30: player_kicked
	rts	                                    	; 24ea4

; A5 has to turn
contest_turn_left:
	subi.w	#$1,pl_heading(a5)                  	; 24ea6
	andi.w	#$7,pl_heading(a5)                  	; 24eac
	rts	                                    	; 24eb2

; A5 has to turn
contest_turn_right:
	addi.w	#$1,pl_heading(a5)                  	; 24eb4
	andi.w	#$7,pl_heading(a5)                  	; 24eba
	rts	                                    	; 24ec0

; Takes the ball from A4
take_from_standing:
	move.l	a5,tm_owner(a0)                     	; 24ec2
	clr.l	tm_owner(a1)                        	; 24ec6
	move.w	#$f,pl_no_touch(a4)                 	; 24eca
	move.w	#$64,pl_hold(a5)                    	; 24ed0
	rts	                                    	; 24ed6

; Takes the ball from A4, who falls and may lose some speed for a while
contest_won:
	clr.l	tm_owner(a1)                        	; 24ed8
	move.l	a5,tm_owner(a0)                     	; 24edc
	move.w	#$64,pl_hold(a5)                    	; 24ee0
	move.w	#$a,pl_no_touch(a4)                 	; 24ee6
	move.w	#$1e,pl_state(a4)                   	; 24eec  state 30: player_kicked
	clr.w	pl_speed(a5)                        	; 24ef2
	move.w	#$e,pl_state(a4)                    	; 24ef6  state 14: player_fall
	jsr	random                              	; 24efc
	move.w	rnd_seed,d0                         	; 24f02
	andi.l	#$ffff,d0                           	; 24f08
	divu.w	#$14,d0                             	; 24f0e
	swap	d0                                  	; 24f12
	addi.w	#$14,d0                             	; 24f14
	asl.w	#$8,d0                              	; 24f18
	move.w	d0,pl_timer(a4)                     	; 24f1a
	clr.l	tm_owner(a1)                        	; 24f1e
	move.w	pl_skill_speed(a4),d1               	; 24f22
	lsr.w	#$2,d1                              	; 24f26
	ble.w	loc_24f4a                           	; 24f28
	jsr	random                              	; 24f2c
	move.w	rnd_seed,d0                         	; 24f32
	andi.l	#$ffff,d0                           	; 24f38
	divu.w	d1,d0                               	; 24f3e
	swap	d0                                  	; 24f40
	sub.w	d0,pl_skill_speed(a4)               	; 24f42
	add.w	d0,pl_speed_lost(a4)                	; 24f46

loc_24f4a:
	clr.w	pl_frame(a4)                        	; 24f4a
	rts	                                    	; 24f4e

; A4 keeps the ball or gets it, A5 is held
contest_lost:
	clr.l	tm_owner(a0)                        	; 24f50
	move.l	a4,tm_owner(a1)                     	; 24f54
	move.w	#$64,pl_hold(a4)                    	; 24f58
	move.w	#$a,pl_no_touch(a5)                 	; 24f5e
	move.w	#$1e,pl_state(a5)                   	; 24f64  state 30: player_kicked
	clr.w	pl_speed(a5)                        	; 24f6a
	rts	                                    	; 24f6e

; records place, teams and players; the victim falls and may be hurt: 21% chance of losing 0-9 speed for good, and up to a quarter of the speed lost and won back slowly
foul_given:
	tst.w	foul_flag                           	; 24f70
	bne.w	loc_25044                           	; 24f76
	move.w	#$1,foul_flag                       	; 24f7a
	move.w	pl_x(a4),foul_x                     	; 24f82
	move.w	pl_y(a4),foul_y                     	; 24f8a
	move.l	a0,fouling_team                        	; 24f92
	move.l	a1,fouled_team                        	; 24f98
	move.l	a4,camera_target                        	; 24f9e
	move.l	a4,fouled_player                        	; 24fa4
	move.l	a5,fouling_player                        	; 24faa
	move.w	#$e,pl_state(a4)                    	; 24fb0  state 14: player_fall
	jsr	random                              	; 24fb6
	move.w	rnd_seed,d0                         	; 24fbc
	andi.l	#$ffff,d0                           	; 24fc2
	divu.w	#$14,d0                             	; 24fc8
	swap	d0                                  	; 24fcc
	addi.w	#$14,d0                             	; 24fce
	asl.w	#$8,d0                              	; 24fd2
	move.w	d0,pl_timer(a4)                     	; 24fd4
	jsr	random                              	; 24fd8
	move.w	rnd_seed,d0                         	; 24fde
	andi.l	#$ffff,d0                           	; 24fe4
	divu.w	#$64,d0                             	; 24fea
	swap	d0                                  	; 24fee
	cmpi.w	#$14,d0                             	; 24ff0
	bgt.w	loc_25014                           	; 24ff4
	jsr	random                              	; 24ff8
	move.w	rnd_seed,d0                         	; 24ffe
	andi.l	#$ffff,d0                           	; 25004
	divu.w	#$a,d0                              	; 2500a
	swap	d0                                  	; 2500e
	sub.w	d0,pl_skill_speed(a4)               	; 25010

loc_25014:
	move.w	pl_skill_speed(a4),d1               	; 25014
	asr.w	#$2,d1                              	; 25018
	beq.w	loc_2503c                           	; 2501a
	jsr	random                              	; 2501e
	move.w	rnd_seed,d0                         	; 25024
	andi.l	#$ffff,d0                           	; 2502a
	divu.w	d1,d0                               	; 25030
	swap	d0                                  	; 25032
	sub.w	d0,pl_skill_speed(a4)               	; 25034
	add.w	d0,pl_speed_lost(a4)                	; 25038

loc_2503c:
	clr.w	pl_frame(a4)                        	; 2503c
	clr.l	tm_owner(a1)                        	; 25040

loc_25044:
	rts	                                    	; 25044

; a tackle that touched the ball first is never a foul; otherwise the referee gives it with his own percentage
foul_check:
	tst.w	pl_target_x(a5)                     	; 25046
	bne.w	loc_25070                           	; 2504a
	jsr	random                              	; 2504e
	move.w	rnd_seed,d0                         	; 25054
	andi.l	#$ffff,d0                           	; 2505a
	divu.w	#$64,d0                             	; 25060
	swap	d0                                  	; 25064
	cmp.w	referee_foul_chance,d0                        	; 25066
	blt.w	foul_given                           	; 2506c

loc_25070:
	move.w	#$e,pl_state(a4)                    	; 25070  state 14: player_fall
	jsr	random                              	; 25076
	move.w	rnd_seed,d0                         	; 2507c
	andi.l	#$ffff,d0                           	; 25082
	divu.w	#$14,d0                             	; 25088
	swap	d0                                  	; 2508c
	addi.w	#$14,d0                             	; 2508e
	asl.w	#$8,d0                              	; 25092
	move.w	d0,pl_timer(a4)                     	; 25094
	clr.l	tm_owner(a1)                        	; 25098
	move.w	pl_skill_speed(a4),d1               	; 2509c
	asr.w	#$2,d1                              	; 250a0
	ble.w	loc_250c4                           	; 250a2
	jsr	random                              	; 250a6
	move.w	rnd_seed,d0                         	; 250ac
	andi.l	#$ffff,d0                           	; 250b2
	divu.w	d1,d0                               	; 250b8
	swap	d0                                  	; 250ba
	sub.w	d0,pl_skill_speed(a4)               	; 250bc
	add.w	d0,pl_speed_lost(a4)                	; 250c0

loc_250c4:
	clr.w	pl_frame(a4)                        	; 250c4
	rts	                                    	; 250c8

; never called. Atari ST: TRAP #1 is GEMDOS, function 6 = Crawio (raw console I/O), here printing a bell
st_bell:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 250ca
	move.w	#$7,-(a7)                           	; 250ce
	move.w	#$6,-(a7)                           	; 250d2
	trap	#$1                                 	; 250d6
	addq.l	#$4,a7                              	; 250d8
	movem.l	(a7)+,d0-d7/a0-a6                   	; 250da
	rts	                                    	; 250de

; never called. Atari ST: TRAP #14 is XBIOS, function $25 = Vsync. XOR-flashes the player in A2
st_flash_player:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 250e0
	lea.l	pl_blit(a2),a3                      	; 250e4
	move.w	#$63,d7                             	; 250e8

loc_250ec:
	jsr	xor_erase                           	; 250ec
	move.w	#$25,-(a7)                          	; 250f2
	trap	#$e                                 	; 250f6
	addq.l	#$2,a7                              	; 250f8
	dbra	d7,loc_250ec                        	; 250fa
	movem.l	(a7)+,d0-d7/a0-a6                   	; 250fe
	rts	                                    	; 25102

; never called. Atari ST: prints D0 as a digit through GEMDOS Crawio
st_print_digit:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 25104
	addi.w	#$30,d0                             	; 25108
	move.w	d0,-(a7)                            	; 2510c
	move.w	#$6,-(a7)                           	; 2510e
	trap	#$1                                 	; 25112
	addq.l	#$4,a7                              	; 25114
	movem.l	(a7)+,d0-d7/a0-a6                   	; 25116
	rts	                                    	; 2511a

; Not used. Stops in the debugger (TRAP #15) if both teams think they have the ball
assert_one_owner:
	tst.l	tm_owner(a0)                        	; 2511c
	beq.w	loc_2512e                           	; 25120
	tst.l	tm_owner(a1)                        	; 25124
	beq.w	loc_2512e                           	; 25128
	trap	#$f                                 	; 2512c

loc_2512e:
	rts	                                    	; 2512e

; Adds up the skills of the ten outfield players of a team at A2, for match_simulate. A3 = result
team_strength:
	move.w	#$a,d7                              	; 25130
	clr.w	st_speed(a3)                        	; 25134
	clr.w	st_accuracy(a3)                     	; 25138
	clr.w	st_stamina(a3)                      	; 2513c
	clr.w	st_aggression(a3)                   	; 25140
	move.w	pl_skill_speed(a2),d0               	; 25144
	mulu.w	#$b,d0                              	; 25148
	move.w	d0,st_keeper(a3)                    	; 2514c
	subq.w	#$1,d7                              	; 25150
	adda.l	#pl_sizeof,a2                       	; 25152

loc_25158:
	move.w	pl_skill_speed(a2),d0               	; 25158
	add.w	d0,st_speed(a3)                     	; 2515c
	move.w	pl_skill_accuracy(a2),d0            	; 25160
	add.w	d0,st_accuracy(a3)                  	; 25164
	move.w	pl_skill_stamina(a2),d0             	; 25168
	add.w	d0,st_stamina(a3)                   	; 2516c
	move.w	pl_skill_aggression(a2),d0          	; 25170
	add.w	d0,st_aggression(a3)                	; 25174
	adda.l	#pl_sizeof,a2                       	; 25178
	dbra	d7,loc_25158                        	; 2517e
	tst.w	st_speed(a3)                        	; 25182
	bgt.w	loc_25190                           	; 25186
	move.w	#$1,st_speed(a3)                    	; 2518a

loc_25190:
	tst.w	st_accuracy(a3)                     	; 25190
	bgt.w	loc_2519e                           	; 25194
	move.w	#$1,st_accuracy(a3)                 	; 25198

loc_2519e:
	tst.w	st_stamina(a3)                      	; 2519e
	bgt.w	loc_251ac                           	; 251a2
	move.w	#$1,st_stamina(a3)                  	; 251a6

loc_251ac:
	tst.w	st_aggression(a3)                   	; 251ac
	bgt.w	loc_251ba                           	; 251b0
	move.w	#$1,st_aggression(a3)               	; 251b4

loc_251ba:
	rts	                                    	; 251ba

; a number of steps, each won in midfield (speed + stamina) or by aggression. Meant to be rnd(50) + rnd(50) steps, but the ADD.W uses D1, whatever it held, instead of D0
match_simulate:
	clr.w	simulated_red_cards                           	; 251bc
	clr.w	simulated_score_a                           	; 251c2
	clr.w	simulated_score_b                           	; 251c8
	movea.l	team_a,a2                           	; 251ce
	lea.l	strength_a,a3                        	; 251d4
	jsr	team_strength(pc)                       	; 251da
	movea.l	team_b,a2                           	; 251de
	lea.l	strength_b,a3                        	; 251e4
	jsr	team_strength(pc)                       	; 251ea
	jsr	random                              	; 251ee
	move.w	rnd_seed,d0                         	; 251f4
	andi.l	#$ffff,d0                           	; 251fa
	divu.w	#$32,d0                             	; 25200
	swap	d0                                  	; 25204
	jsr	random                              	; 25206
	move.w	rnd_seed,d7                         	; 2520c
	andi.l	#$ffff,d7                           	; 25212
	divu.w	#$32,d7                             	; 25218
	swap	d7                                  	; 2521c
	add.w	d1,d7                               	; 2521e
	lea.l	strength_a,a0                        	; 25220
	lea.l	strength_b,a1                        	; 25226

loc_2522c:
	jsr	simulate_step                           	; 2522c
	tst.w	d0                                  	; 25232
	beq.w	loc_2538e                           	; 25234
	bmi.w	loc_252e4                           	; 25238
	cmpi.w	#$1,d0                              	; 2523c
	bne.w	loc_252aa                           	; 25240
	jsr	random                              	; 25244
	move.w	rnd_seed,d0                         	; 2524a
	andi.l	#$ffff,d0                           	; 25250
	divu.w	#$64,d0                             	; 25256
	swap	d0                                  	; 2525a
	cmpi.w	#$14,d0                             	; 2525c
	bgt.w	loc_2538e                           	; 25260
	move.w	st_speed(a0),d2                     	; 25264
	jsr	random                              	; 25268
	move.w	rnd_seed,d0                         	; 2526e
	andi.l	#$ffff,d0                           	; 25274
	divu.w	d2,d0                               	; 2527a
	swap	d0                                  	; 2527c
	move.w	st_keeper(a1),d2                    	; 2527e
	jsr	random                              	; 25282
	move.w	rnd_seed,d1                         	; 25288
	andi.l	#$ffff,d1                           	; 2528e
	divu.w	d2,d1                               	; 25294
	swap	d1                                  	; 25296
	cmp.w	d1,d0                               	; 25298
	blt.w	loc_2538e                           	; 2529a
	addi.w	#$1,simulated_score_a                       	; 2529e
	bra.w	loc_2538e                           	; 252a6

loc_252aa:
	jsr	random                              	; 252aa
	move.w	rnd_seed,d0                         	; 252b0
	andi.l	#$ffff,d0                           	; 252b6
	divu.w	#$64,d0                             	; 252bc
	swap	d0                                  	; 252c0
	cmpi.w	#$1,d0                              	; 252c2
	bgt.w	loc_2538e                           	; 252c6
	move.w	st_speed(a0),d0                     	; 252ca
	ext.l	d0                                  	; 252ce
	divu.w	#$a,d0                              	; 252d0
	sub.w	d0,st_speed(a0)                     	; 252d4
	addi.w	#$1,simulated_red_cards                       	; 252d8
	bra.w	loc_2538e                           	; 252e0

loc_252e4:
	neg.w	d0                                  	; 252e4
	cmpi.w	#$1,d0                              	; 252e6
	bne.w	loc_25354                           	; 252ea
	jsr	random                              	; 252ee
	move.w	rnd_seed,d0                         	; 252f4
	andi.l	#$ffff,d0                           	; 252fa
	divu.w	#$64,d0                             	; 25300
	swap	d0                                  	; 25304
	cmpi.w	#$14,d0                             	; 25306
	bgt.w	loc_2538e                           	; 2530a
	move.w	st_speed(a1),d2                     	; 2530e
	jsr	random                              	; 25312
	move.w	rnd_seed,d0                         	; 25318
	andi.l	#$ffff,d0                           	; 2531e
	divu.w	d2,d0                               	; 25324
	swap	d0                                  	; 25326
	move.w	st_keeper(a0),d2                    	; 25328
	jsr	random                              	; 2532c
	move.w	rnd_seed,d1                         	; 25332
	andi.l	#$ffff,d1                           	; 25338
	divu.w	d2,d1                               	; 2533e
	swap	d1                                  	; 25340
	cmp.w	d1,d0                               	; 25342
	blt.w	loc_2538e                           	; 25344
	addi.w	#$1,simulated_score_b                       	; 25348
	bra.w	loc_2538e                           	; 25350

loc_25354:
	jsr	random                              	; 25354
	move.w	rnd_seed,d0                         	; 2535a
	andi.l	#$ffff,d0                           	; 25360
	divu.w	#$64,d0                             	; 25366
	swap	d0                                  	; 2536a
	cmpi.w	#$1,d0                              	; 2536c
	bgt.w	loc_2538e                           	; 25370
	move.w	st_speed(a1),d0                     	; 25374
	ext.l	d0                                  	; 25378
	divu.w	#$a,d0                              	; 2537a
	sub.w	d0,st_speed(a1)                     	; 2537e
	addi.w	#$1,simulated_red_cards                       	; 25382
	bra.w	loc_2538e                           	; 2538a

loc_2538e:
	dbra	d7,loc_2522c                        	; 2538e
	jsr	draw_card_totals                    	; 25392
	move.w	simulated_score_a,d0                        	; 25398
	move.w	simulated_score_b,d1                        	; 2539e
	rts	                                    	; 253a4

; A number from speed + stamina of one side minus one of the other: positive = A0's side wins
roll_midfield:
	move.w	st_speed(a0),d2                     	; 253a6
	add.w	st_stamina(a0),d2                   	; 253aa
	jsr	random                              	; 253ae
	move.w	rnd_seed,d0                         	; 253b4
	andi.l	#$ffff,d0                           	; 253ba
	divu.w	d2,d0                               	; 253c0
	swap	d0                                  	; 253c2
	move.w	st_speed(a1),d2                     	; 253c4
	add.w	st_stamina(a1),d2                   	; 253c8
	jsr	random                              	; 253cc
	move.w	rnd_seed,d1                         	; 253d2
	andi.l	#$ffff,d1                           	; 253d8
	divu.w	d2,d1                               	; 253de
	swap	d1                                  	; 253e0
	sub.w	d1,d0                               	; 253e2
	rts	                                    	; 253e4

; The same with aggression
roll_aggression:
	move.w	st_aggression(a0),d2                	; 253e6
	jsr	random                              	; 253ea
	move.w	rnd_seed,d0                         	; 253f0
	andi.l	#$ffff,d0                           	; 253f6
	divu.w	d2,d0                               	; 253fc
	swap	d0                                  	; 253fe
	move.w	st_aggression(a1),d2                	; 25400
	jsr	random                              	; 25404
	move.w	rnd_seed,d1                         	; 2540a
	andi.l	#$ffff,d1                           	; 25410
	divu.w	d2,d1                               	; 25416
	swap	d1                                  	; 25418
	sub.w	d1,d0                               	; 2541a
	rts	                                    	; 2541c

; One step: D0 = 1 or -1 if a side wins both midfield rolls, 2 or -2 if it wins both on aggression, else 0
simulate_step:
	jsr	roll_midfield(pc)                       	; 2541e
	move.w	d0,d3                               	; 25422
	jsr	roll_midfield(pc)                       	; 25424
	tst.w	d0                                  	; 25428
	bpl.w	loc_2543a                           	; 2542a
	tst.w	d3                                  	; 2542e
	bmi.w	loc_25446                           	; 25430
	move.w	#$ffff,d0                           	; 25434
	rts	                                    	; 25438

loc_2543a:
	tst.w	d3                                  	; 2543a
	bpl.w	loc_25446                           	; 2543c
	move.w	#$1,d0                              	; 25440
	rts	                                    	; 25444

loc_25446:
	jsr	roll_aggression(pc)                       	; 25446
	move.w	d0,d3                               	; 2544a
	jsr	roll_aggression(pc)                       	; 2544c
	tst.w	d0                                  	; 25450
	bpl.w	loc_25462                           	; 25452
	tst.w	d3                                  	; 25456
	bmi.w	loc_2546e                           	; 25458
	move.w	#$fffe,d0                           	; 2545c
	rts	                                    	; 25460

loc_25462:
	tst.w	d3                                  	; 25462
	bpl.w	loc_2546e                           	; 25464
	move.w	#$2,d0                              	; 25468
	rts	                                    	; 2546c

loc_2546e:
	move.w	#$0,d0                              	; 2546e
	rts	                                    	; 25472

; Prints the result to the Atari ST's printer: does nothing on the Amiga
draw_card_totals:
	move.w	#$300,print_style                     	; 25474
	lea.l	team_a,a0                           	; 2547c
	lea.l	tm_name(a0),a4                      	; 25482
	jsr	print_string                        	; 25486
	move.w	simulated_score_a,d0                        	; 2548c
	jsr	print_number                        	; 25492
	move.w	#$20,d0                             	; 25498
	jsr	print_char                           	; 2549c
	lea.l	team_b,a0                           	; 254a2
	lea.l	tm_name(a0),a4                      	; 254a8
	jsr	print_string                        	; 254ac
	move.w	simulated_score_b,d0                        	; 254b2
	jsr	print_number                        	; 254b8
	lea.l	text_card_letters,a4                        	; 254be
	jsr	print_string                        	; 254c4
	bra.w	loc_254da                           	; 254ca

; Text for draw_card_totals
text_card_letters:
	dc.b	'red cards: ',0                     	; 254ce

loc_254da:
	move.w	simulated_red_cards,d0                        	; 254da
	jsr	print_number                        	; 254e0
	move.w	#$d,d0                              	; 254e6
	jsr	print_char                           	; 254ea
	rts	                                    	; 254f0
	dc.w	$0000                               	; 254f2
