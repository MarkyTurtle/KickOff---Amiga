; radar.s - radar


radar_init:
	move.w	#$18,radar_x                      	; 2244c
	move.w	#$1c,radar_y                      	; 22454
	move.w	#$10,radar_scale                      	; 2245c
	jsr	radar_outline                           	; 22464
	move.w	#$1,radar_state                       	; 2246a
	move.w	#$ffff,radar_ball_x                    	; 22472
	move.w	#$0,radar_turn                       	; 2247a
	rts	                                    	; 22482

; Draws or removes (XOR) the lines of the pitch
radar_outline:
	lea.l	radar_lines,a5                        	; 22484

loc_2248a:
	move.w	(a5)+,d0                            	; 2248a
	bmi.w	loc_224a2                           	; 2248c
	move.w	d0,d0                               	; 22490
	move.w	(a5)+,d1                            	; 22492
	move.w	(a5)+,d3                            	; 22494
	move.w	#$5,d2                              	; 22496
	jsr	radar_hline                           	; 2249a
	bra.s	loc_2248a                           	; 224a0

loc_224a2:
	move.w	(a5)+,d0                            	; 224a2
	bmi.w	loc_224ba                           	; 224a4
	move.w	d0,d0                               	; 224a8
	move.w	(a5)+,d1                            	; 224aa
	move.w	(a5)+,d3                            	; 224ac
	move.w	#$5,d2                              	; 224ae
	jsr	radar_vline                           	; 224b2
	bra.s	loc_224a2                           	; 224b8

loc_224ba:
	rts	                                    	; 224ba

; Moves the radar to D0, D1 with scale D2, if it is on
radar_place:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 224bc
	tst.w	radar_state                           	; 224c0
	ble.w	loc_224ec                           	; 224c6
	movem.w	d0-d2,-(a7)                         	; 224ca
	jsr	radar_outline(pc)                       	; 224ce
	movem.w	(a7)+,d0-d2                         	; 224d2
	move.w	d0,radar_x                        	; 224d6
	move.w	d1,radar_y                        	; 224dc
	move.w	d2,radar_scale                        	; 224e2
	jsr	radar_outline(pc)                       	; 224e8

loc_224ec:
	movem.l	(a7)+,d0-d7/a0-a6                   	; 224ec
	rts	                                    	; 224f0

; Turns the radar on if it is off
radar_on:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 224f2
	tst.w	radar_state                           	; 224f6
	bne.w	loc_22504                           	; 224fc
	jsr	radar_init(pc)                      	; 22500

loc_22504:
	movem.l	(a7)+,d0-d7/a0-a6                   	; 22504
	rts	                                    	; 22508

; Turns it off. radar_state goes to -22: each player still has to remove his dot
radar_off:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 2250a
	tst.w	radar_state                           	; 2250e
	ble.w	loc_2253a                           	; 22514
	move.w	#$ffea,radar_state                    	; 22518
	jsr	radar_outline(pc)                       	; 22520
	move.w	radar_ball_x,d0                        	; 22524
	move.w	radar_ball_y,d1                        	; 2252a
	move.w	#$7,d2                              	; 22530
	jsr	radar_dot                           	; 22534

loc_2253a:
	movem.l	(a7)+,d0-d7/a0-a6                   	; 2253a
	rts	                                    	; 2253e

; A line across. Pitch coordinates D0, D1 to D3
radar_hline:
	ext.l	d0                                  	; 22540
	ext.l	d1                                  	; 22542
	ext.l	d3                                  	; 22544
	divs.w	radar_scale,d0                        	; 22546
	divs.w	radar_scale,d1                        	; 2254c
	divs.w	radar_scale,d3                        	; 22552
	sub.w	d0,d3                               	; 22558
	add.w	radar_x,d0                        	; 2255a
	add.w	radar_y,d1                        	; 22560
	jsr	radar_pixels_across                           	; 22566
	rts	                                    	; 2256c

; A line down. Pitch coordinates D0, D1 to D3
radar_vline:
	ext.l	d0                                  	; 2256e
	ext.l	d1                                  	; 22570
	ext.l	d3                                  	; 22572
	divs.w	radar_scale,d0                        	; 22574
	divs.w	radar_scale,d1                        	; 2257a
	divs.w	radar_scale,d3                        	; 22580
	sub.w	d1,d3                               	; 22586
	add.w	radar_x,d0                        	; 22588
	add.w	radar_y,d1                        	; 2258e
	jsr	radar_pixels_down                           	; 22594
	rts	                                    	; 2259a

; Flips a dot two pixels wide at D0, D1 in the planes set in D2
radar_dot:
	tst.w	d0                                  	; 2259c
	blt.w	loc_225f0                           	; 2259e
	cmpi.w	#$140,d0                            	; 225a2
	bge.w	loc_225f0                           	; 225a6
	tst.w	d1                                  	; 225aa
	blt.w	loc_225f0                           	; 225ac
	cmpi.w	#$e0,d1                             	; 225b0
	bge.w	loc_225f0                           	; 225b4
	mulu.w	#$7e,d1                             	; 225b8
	ext.l	d0                                  	; 225bc
	divu.w	#$10,d0                             	; 225be
	lsl.w	#$1,d0                              	; 225c2
	add.w	d0,d1                               	; 225c4
	movea.l	players_layer,a2                        	; 225c6
	adda.l	d1,a2                               	; 225cc
	swap	d0                                  	; 225ce
	move.w	#$c000,d1                           	; 225d0
	lsr.w	d0,d1                               	; 225d4
	tst.w	d2                                  	; 225d6
	beq.w	loc_225f0                           	; 225d8
	move.l	#$2a,d0                             	; 225dc

loc_225e2:
	lsr.b	#$1,d2                              	; 225e2
	bcc.w	loc_225ea                           	; 225e4
	eor.w	d1,(a2)                             	; 225e8

loc_225ea:
	adda.l	d0,a2                               	; 225ea
	tst.b	d2                                  	; 225ec
	bne.s	loc_225e2                           	; 225ee

loc_225f0:
	rts	                                    	; 225f0

; Flips one pixel
radar_pixel:
	tst.w	d0                                  	; 225f2
	blt.w	loc_22646                           	; 225f4
	cmpi.w	#$140,d0                            	; 225f8
	bge.w	loc_22646                           	; 225fc
	tst.w	d1                                  	; 22600
	blt.w	loc_22646                           	; 22602
	cmpi.w	#$e0,d1                             	; 22606
	bge.w	loc_22646                           	; 2260a
	mulu.w	#$7e,d1                             	; 2260e
	ext.l	d0                                  	; 22612
	divu.w	#$10,d0                             	; 22614
	lsl.w	#$1,d0                              	; 22618
	add.w	d0,d1                               	; 2261a
	movea.l	players_layer,a2                        	; 2261c
	adda.l	d1,a2                               	; 22622
	swap	d0                                  	; 22624
	move.w	#$8000,d1                           	; 22626
	lsr.w	d0,d1                               	; 2262a
	tst.w	d2                                  	; 2262c
	beq.w	loc_22646                           	; 2262e
	move.l	#$2a,d0                             	; 22632

loc_22638:
	lsr.b	#$1,d2                              	; 22638
	bcc.w	loc_22640                           	; 2263a
	eor.w	d1,(a2)                             	; 2263e

loc_22640:
	adda.l	d0,a2                               	; 22640
	tst.b	d2                                  	; 22642
	bne.s	loc_22638                           	; 22644

loc_22646:
	rts	                                    	; 22646

; D3 pixels across
radar_pixels_across:
	movem.w	d0-d4,-(a7)                         	; 22648
	subq.w	#$1,d3                              	; 2264c

loc_2264e:
	movem.w	d0-d2,-(a7)                         	; 2264e
	jsr	radar_pixel(pc)                       	; 22652
	movem.w	(a7)+,d0-d2                         	; 22656
	addi.w	#$1,d0                              	; 2265a
	dbra	d3,loc_2264e                        	; 2265e
	movem.w	(a7)+,d0-d4                         	; 22662
	rts	                                    	; 22666

; D3 pixels down
radar_pixels_down:
	movem.w	d0-d4,-(a7)                         	; 22668
	subq.w	#$1,d3                              	; 2266c

loc_2266e:
	movem.w	d0-d2,-(a7)                         	; 2266e
	jsr	radar_pixel(pc)                       	; 22672
	movem.w	(a7)+,d0-d2                         	; 22676
	addi.w	#$1,d1                              	; 2267a
	dbra	d3,loc_2266e                        	; 2267e
	movem.w	(a7)+,d0-d4                         	; 22682
	rts	                                    	; 22686

; moves only one player in 7, so each dot moves every 7 frames
radar_player:
	tst.w	radar_state                           	; 22688
	beq.w	loc_22710                           	; 2268e
	subi.w	#$1,radar_turn                       	; 22692
	blt.w	loc_226a0                           	; 2269a
	rts	                                    	; 2269e

loc_226a0:
	move.w	#$6,radar_turn                       	; 226a0
	tst.w	pl_state(a5)                        	; 226a8
	beq.w	loc_22710                           	; 226ac
	move.w	pl_radar_x(a5),d4                   	; 226b0
	move.w	pl_radar_y(a5),d5                   	; 226b4
	tst.w	radar_state                           	; 226b8
	bpl.w	loc_226d4                           	; 226be
	addi.w	#$1,radar_state                       	; 226c2
	move.w	#$ffff,pl_radar_x(a5)               	; 226ca
	bra.w	loc_22706                           	; 226d0

loc_226d4:
	move.w	pl_x(a5),d0                         	; 226d4
	move.w	pl_y(a5),d1                         	; 226d8
	ext.l	d0                                  	; 226dc
	ext.l	d1                                  	; 226de
	divs.w	radar_scale,d0                        	; 226e0
	divs.w	radar_scale,d1                        	; 226e6
	add.w	radar_x,d0                        	; 226ec
	add.w	radar_y,d1                        	; 226f2
	move.w	d0,pl_radar_x(a5)                   	; 226f8
	move.w	d1,pl_radar_y(a5)                   	; 226fc
	move.w	d6,d2                               	; 22700
	jsr	radar_dot(pc)                       	; 22702

loc_22706:
	move.w	d4,d0                               	; 22706
	move.w	d5,d1                               	; 22708
	move.w	d6,d2                               	; 2270a
	jsr	radar_dot(pc)                       	; 2270c

loc_22710:
	rts	                                    	; 22710

; Moves the ball's dot, every frame
radar_ball:
	tst.w	radar_state                           	; 22712
	ble.w	loc_22770                           	; 22718
	move.w	radar_ball_x,d4                        	; 2271c
	move.w	radar_ball_y,d5                        	; 22722
	move.w	ball_x,d0                           	; 22728
	move.w	ball_y,d1                           	; 2272e
	ext.l	d0                                  	; 22734
	ext.l	d1                                  	; 22736
	divs.w	radar_scale,d0                        	; 22738
	divs.w	radar_scale,d1                        	; 2273e
	add.w	radar_x,d0                        	; 22744
	add.w	radar_y,d1                        	; 2274a
	move.w	d0,radar_ball_x                        	; 22750
	move.w	d1,radar_ball_y                        	; 22756
	move.w	#$7,d2                              	; 2275c
	jsr	radar_dot(pc)                       	; 22760
	move.w	d4,d0                               	; 22764
	move.w	d5,d1                               	; 22766
	move.w	#$7,d2                              	; 22768
	jsr	radar_dot(pc)                       	; 2276c

loc_22770:
	rts	                                    	; 22770
	dc.w	$0000                               	; 22772
