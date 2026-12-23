; input.s - corner selector, joysticks


load_corner_selector:
	move.w	#$ffff,dat_2b890                    	; 22774
	move.w	#$ffff,dat_2b894                    	; 2277c
	clr.w	dat_2b892                           	; 22784
	clr.w	dat_2b896                           	; 2278a
	move.l	a5,dat_2b960                        	; 22790
	move.l	#$3ed,d2                            	; 22796
	lea.l	dat_2aa04,a2                        	; 2279c
	move.l	a2,d1                               	; 227a2
	jsr	dos_open                            	; 227a4
	move.l	d0,dat_2b88c                        	; 227aa
	beq.w	loc_22a52                           	; 227b0
	movea.l	a5,a4                               	; 227b4
	adda.l	#$177a,a4                           	; 227b6
	move.l	a4,d2                               	; 227bc
	move.l	#$1770,d3                           	; 227be
	move.l	dat_2b88c,d1                        	; 227c4
	jsr	dos_read                            	; 227ca
	move.l	dat_2b88c,d1                        	; 227d0
	jsr	dos_close                           	; 227d6
	movea.l	a5,a3                               	; 227dc
	adda.l	#$9c,a4                             	; 227de
	move.l	#$d7f,d3                            	; 227e4
	jsr	iff_unpack                          	; 227ea
	movea.l	a3,a5                               	; 227f0
	move.l	a5,dat_2b964                        	; 227f2
	move.l	#$3ed,d2                            	; 227f8
	lea.l	dat_2aa11,a2                        	; 227fe
	move.l	a2,d1                               	; 22804
	jsr	dos_open                            	; 22806
	move.l	d0,dat_2b88c                        	; 2280c
	beq.w	loc_22a52                           	; 22812
	movea.l	a5,a4                               	; 22816
	adda.l	#$177a,a4                           	; 22818
	move.l	a4,d2                               	; 2281e
	move.l	#$1770,d3                           	; 22820
	move.l	dat_2b88c,d1                        	; 22826
	jsr	dos_read                            	; 2282c
	move.l	dat_2b88c,d1                        	; 22832
	jsr	dos_close                           	; 22838
	movea.l	a5,a3                               	; 2283e
	adda.l	#$9c,a4                             	; 22840
	move.l	#$d7f,d3                            	; 22846
	jsr	iff_unpack                          	; 2284c
	movea.l	a3,a5                               	; 22852
	rts	                                    	; 22854

; both ports to direction 0-7 or -1, and fire flag
joystick_read:
	movem.l	d0-d1/a2,-(a7)                      	; 22856
	lea.l	$dff000.l,a2                        	; 2285a
	move.w	$a(a2),d0                           	; 22860
	andi.w	#$303,d0                            	; 22864
	move.w	d0,d1                               	; 22868
	lsr.w	#$6,d1                              	; 2286a
	or.b	d0,d1                               	; 2286c
	move.b	dat_228be(pc,d1.w),d0               	; 2286e
	ext.w	d0                                  	; 22872
	move.w	d0,dat_2b890                        	; 22874
	btst	#$6,$bfe001.l                       	; 2287a
	seq.b	d0                                  	; 22882
	ext.w	d0                                  	; 22884
	move.w	d0,dat_2b892                        	; 22886
	move.w	$c(a2),d0                           	; 2288c
	andi.w	#$303,d0                            	; 22890
	move.w	d0,d1                               	; 22894
	lsr.w	#$6,d1                              	; 22896
	or.b	d0,d1                               	; 22898
	move.b	dat_228be(pc,d1.w),d0               	; 2289a
	ext.w	d0                                  	; 2289e
	move.w	d0,dat_2b894                        	; 228a0
	btst	#$7,$bfe001.l                       	; 228a6
	seq.b	d0                                  	; 228ae
	ext.w	d0                                  	; 228b0
	move.w	d0,dat_2b896                        	; 228b2
	movem.l	(a7)+,d0-d1/a2                      	; 228b8
	rts	                                    	; 228bc

dat_228be:
	dc.w	$ff04,$0302,$00ff,$ff01,$07ff,$ffff,$0605,$ffff	; 228be

sub_228ce:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 228ce
	mulu.w	#$7e,d1                             	; 228d2
	ext.l	d0                                  	; 228d6
	divu.w	#$10,d0                             	; 228d8
	lsl.w	#$1,d0                              	; 228dc
	add.w	d0,d1                               	; 228de
	movea.l	dat_28d48,a0                        	; 228e0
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

sub_2290a:
	movem.l	d1-d7/a0-a6,-(a7)                   	; 2290a
	movea.l	dat_2b960,a5                        	; 2290e
	move.w	#$20,dat_2b968                      	; 22914
	move.w	#$550,dat_2b96a                     	; 2291c
	cmpi.w	#$1c8,ball_x                        	; 22924
	blt.w	loc_22956                           	; 2292c
	move.w	#$390,dat_2b968                     	; 22930
	cmpi.w	#$2b8,ball_y                        	; 22938
	bgt.w	loc_22974                           	; 22940
	movea.l	dat_2b964,a5                        	; 22944
	move.w	#$20,dat_2b96a                      	; 2294a
	bra.w	loc_22974                           	; 22952

loc_22956:
	cmpi.w	#$2b8,ball_y                        	; 22956
	blt.w	loc_2296c                           	; 2295e
	movea.l	dat_2b964,a5                        	; 22962
	bra.w	loc_22974                           	; 22968

loc_2296c:
	move.w	#$20,dat_2b96a                      	; 2296c

loc_22974:
	move.w	dat_2b3ac,d0                        	; 22974
	sub.w	d0,dat_2b968                        	; 2297a
	move.w	dat_2b3b0,d0                        	; 22980
	sub.w	d0,dat_2b96a                        	; 22986
	subi.w	#$30,dat_2b968                      	; 2298c
	subi.w	#$30,dat_2b96a                      	; 22994
	andi.w	#$fff0,dat_2b968                    	; 2299c
	andi.w	#$fff0,dat_2b96a                    	; 229a4
	move.w	dat_2b968,d0                        	; 229ac
