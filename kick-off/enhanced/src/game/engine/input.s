; input.s - corner selector, joysticks


load_corner_selector:
	move.w	#$ffff,joystick2                    	; 22774
	move.w	#$ffff,joystick1                    	; 2277c
	clr.w	joystick2_fire                           	; 22784
	clr.w	joystick1_fire                           	; 2278a
	move.l	a5,corner_picture_left                        	; 22790
	lea.l	file_cornsel1,a2                        	; 2279c
	move.l	a2,d1                               	; 227a2
	movea.l	a5,a4                               	; 227b4
	adda.l	#$177a,a4                           	; 227b6
	move.l	a4,d2                               	; 227bc
	jsr	load_file
	movea.l	a5,a3                               	; 227dc
	adda.l	#$9c,a4                             	; 227de
	move.l	#$d7f,d3                            	; 227e4
	jsr	iff_unpack                          	; 227ea
	movea.l	a3,a5                               	; 227f0
	move.l	a5,corner_picture_right                        	; 227f2
	lea.l	file_cornsel2,a2                        	; 227fe
	move.l	a2,d1                               	; 22804
	movea.l	a5,a4                               	; 22816
	adda.l	#$177a,a4                           	; 22818
	move.l	a4,d2                               	; 2281e
	jsr	load_file
	movea.l	a5,a3                               	; 2283e
	adda.l	#$9c,a4                             	; 22840
	move.l	#$d7f,d3                            	; 22846
	jsr	iff_unpack                          	; 2284c
	movea.l	a3,a5                               	; 22852
	rts	                                    	; 22854

; both ports to direction 0-7 or -1, and fire flag
joystick_read:
	movem.l	d0-d1/a2,-(a7)                      	; 22856
	lea.l	custom.l,a2                         	; 2285a
	move.w	joy0dat(a2),d0                      	; 22860
	andi.w	#$303,d0                            	; 22864
	move.w	d0,d1                               	; 22868
	lsr.w	#$6,d1                              	; 2286a
	or.b	d0,d1                               	; 2286c
	move.b	joystick_directions(pc,d1.w),d0               	; 2286e
	ext.w	d0                                  	; 22872
	move.w	d0,joystick2                        	; 22874
	btst	#$6,(ciaa_pra).l                    	; 2287a
	seq.b	d0                                  	; 22882
	ext.w	d0                                  	; 22884
	move.w	d0,joystick2_fire                        	; 22886
	move.w	joy1dat(a2),d0                      	; 2288c
	andi.w	#$303,d0                            	; 22890
	move.w	d0,d1                               	; 22894
	lsr.w	#$6,d1                              	; 22896
	or.b	d0,d1                               	; 22898
	move.b	joystick_directions(pc,d1.w),d0               	; 2289a
	ext.w	d0                                  	; 2289e
	move.w	d0,joystick1                        	; 228a0
	btst	#$7,(ciaa_pra).l                    	; 228a6
	seq.b	d0                                  	; 228ae
	ext.w	d0                                  	; 228b0
	move.w	d0,joystick1_fire                        	; 228b2
	movem.l	(a7)+,d0-d1/a2                      	; 228b8
	rts	                                    	; 228bc

; Port bits (right, left, down, up differences) to direction 0-7. -1 = none, or impossible
joystick_directions:
	dc.w	$ff04,$0302,$00ff,$ff01,$07ff,$ffff,$0605,$ffff	; 228be

; Draws or removes (XOR) picture A5, 96 x 96, at D0, D1 in the players layer
corner_selector_draw:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 228ce
	mulu.w	#$7e,d1                             	; 228d2
	ext.l	d0                                  	; 228d6
	divu.w	#$10,d0                             	; 228d8
	lsl.w	#$1,d0                              	; 228dc
	add.w	d0,d1                               	; 228de
	movea.l	players_layer,a0                        	; 228e0
	adda.l	d1,a0                               	; 228e6
	swap	d0                                  	; 228e8
	move.w	#$11f,d0                            	; 228ea

loc_228ee:
	move.w	#$5,d1                              	; 228ee

loc_228f2:
	move.w	(a5)+,d2                            	; 228f2
	eor.w	d2,(a0)+                            	; 228f4
	dbra	d1,loc_228f2                        	; 228f6
	adda.l	#$1e,a0                             	; 228fa
	dbra	d0,loc_228ee                        	; 22900
	movem.l	(a7)+,d0-d7/a0-a6                   	; 22904
	rts	                                    	; 22908

; Shows the nine corner types and lets the joystick at A2 choose. The game waits meanwhile
corner_selector_run:
	movem.l	d1-d7/a0-a6,-(a7)                   	; 2290a
	movea.l	corner_picture_left,a5                        	; 2290e
	move.w	#$20,corner_picture_x                      	; 22914
	move.w	#$550,corner_picture_y                     	; 2291c
	cmpi.w	#$1c8,ball_x                        	; 22924
	blt.w	loc_22956                           	; 2292c
	move.w	#$390,corner_picture_x                     	; 22930
	cmpi.w	#$2b8,ball_y                        	; 22938
	bgt.w	loc_22974                           	; 22940
	movea.l	corner_picture_right,a5                        	; 22944
	move.w	#$20,corner_picture_y                      	; 2294a
	bra.w	loc_22974                           	; 22952

loc_22956:
	cmpi.w	#$2b8,ball_y                        	; 22956
	blt.w	loc_2296c                           	; 2295e
	movea.l	corner_picture_right,a5                        	; 22962
	bra.w	loc_22974                           	; 22968

loc_2296c:
	move.w	#$20,corner_picture_y                      	; 2296c

loc_22974:
	move.w	draw_offset_x,d0                        	; 22974
	sub.w	d0,corner_picture_x                        	; 2297a
	move.w	draw_offset_y,d0                        	; 22980
	sub.w	d0,corner_picture_y                        	; 22986
	subi.w	#$30,corner_picture_x                      	; 2298c
	subi.w	#$30,corner_picture_y                      	; 22994
	andi.w	#$fff0,corner_picture_x                    	; 2299c
	andi.w	#$fff0,corner_picture_y                    	; 229a4
	move.w	corner_picture_x,d0                        	; 229ac
