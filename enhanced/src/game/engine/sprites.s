; sprites.s - XOR player and ball drawing, sprite sheet loading


ball_draw_xor:
	cmpi.w	#$14f,d0                            	; 1d830
	bcc.w	loc_1d860                           	; 1d834
	cmpi.w	#$ef,d1                             	; 1d838
	bcc.w	loc_1d860                           	; 1d83c
	movem.l	d0-d2/a0-a1/a3,-(a7)                	; 1d840
	ext.l	d3                                  	; 1d844
	lsl.w	#$1,d3                              	; 1d846
	movea.l	dat_2b4e8,a0                        	; 1d848
	move.w	(a0,d3.w),d3                        	; 1d84e
	movea.l	dat_2b388,a1                        	; 1d852
	adda.l	d3,a1                               	; 1d858
	jmp	xor_blit                            	; 1d85a

loc_1d860:
	clr.l	(a3)                                	; 1d860
	rts	                                    	; 1d862

; D0,D1 = screen x,y  D3 = frame  A3 = blit record. Waits while the beam is within 24 lines above the object, erases the old image, draws the new
player_draw_xor:
	cmpi.w	#$14f,d0                            	; 1d864
	bcc.w	loc_1d8b8                           	; 1d868
	cmpi.w	#$ef,d1                             	; 1d86c
	bcc.w	loc_1d8b8                           	; 1d870
	movem.l	d0-d2/a0-a1/a3,-(a7)                	; 1d874
	lea.l	$dff000.l,a1                        	; 1d878

loc_1d87e:
	movep.w	$4(a1),d2                           	; 1d87e
	andi.w	#$1ff,d2                            	; 1d882
	subi.w	#$14,d2                             	; 1d886
	sub.w	d1,d2                               	; 1d88a
	bmi.w	loc_1d896                           	; 1d88c
	cmpi.w	#$18,d2                             	; 1d890
	blt.s	loc_1d87e                           	; 1d894

loc_1d896:
	jsr	xor_erase                           	; 1d896
	ext.l	d3                                  	; 1d89c
	lsl.w	#$1,d3                              	; 1d89e
	movea.l	dat_2b4e8,a0                        	; 1d8a0
	move.w	(a0,d3.w),d3                        	; 1d8a6
	movea.l	dat_2b388,a1                        	; 1d8aa
	adda.l	d3,a1                               	; 1d8b0
	jmp	xor_blit                            	; 1d8b2

loc_1d8b8:
	jsr	xor_erase                           	; 1d8b8
	clr.l	(a3)                                	; 1d8be
	rts	                                    	; 1d8c0
	cmpi.w	#$14f,d0                            	; 1d8c2
	bcc.w	loc_1d94e                           	; 1d8c6
	cmpi.w	#$ef,d1                             	; 1d8ca
	bcc.w	loc_1d94e                           	; 1d8ce
	movem.l	d0-d2/a0-a1/a3,-(a7)                	; 1d8d2

; A->D XOR C (minterm $5A), 48 lines x 2 words = 16 lines x 3 interleaved planes, 42-byte rows. Record keeps dest/source/shift for the erase
xor_blit:
	mulu.w	#$7e,d1                             	; 1d8d6
	ext.l	d0                                  	; 1d8da
	divu.w	#$10,d0                             	; 1d8dc
	lsl.w	#$1,d0                              	; 1d8e0
	add.w	d0,d1                               	; 1d8e2
	movea.l	dat_28d48,a0                        	; 1d8e4
	adda.l	d1,a0                               	; 1d8ea
	swap	d0                                  	; 1d8ec
	move.l	a0,(a3)                             	; 1d8ee
	move.l	a1,$4(a3)                           	; 1d8f0
	move.w	d0,$8(a3)                           	; 1d8f4
	lea.l	$dff000.l,a3                        	; 1d8f8
	move.l	a0,$54(a3)                          	; 1d8fe
	move.l	a0,$48(a3)                          	; 1d902
	move.l	a1,$50(a3)                          	; 1d906
	move.w	#$26,$66(a3)                        	; 1d90a
	move.w	#$26,$60(a3)                        	; 1d910
	move.w	#$24,$64(a3)                        	; 1d916
	clr.w	$46(a3)                             	; 1d91c
	move.w	#$ffff,$44(a3)                      	; 1d920
	ror.w	#$4,d0                              	; 1d926
	ori.w	#$b5a,d0                            	; 1d928
	move.w	d0,$40(a3)                          	; 1d92c
	clr.w	$42(a3)                             	; 1d930
	move.w	#$c02,$58(a3)                       	; 1d934
	move.w	#$8400,$96(a3)                      	; 1d93a

	tst.b	$2(a3)					; the busy flag can lag BLTSIZE: read once and ignore
loc_1d940:
	btst	#$e,$2(a3)                          	; 1d940
	bne.s	loc_1d940                           	; 1d946
	movem.l	(a7)+,d0-d2/a0-a1/a3                	; 1d948
	rts	                                    	; 1d94c

loc_1d94e:
	clr.l	(a3)                                	; 1d94e
	rts	                                    	; 1d950

; repeats the recorded blit: a second XOR restores the background
xor_erase:
	tst.l	(a3)                                	; 1d952
	beq.w	loc_1d9ba                           	; 1d954
	movem.l	d0/a0-a1/a3,-(a7)                   	; 1d958
	movea.l	(a3),a0                             	; 1d95c
	movea.l	$4(a3),a1                           	; 1d95e
	move.w	$8(a3),d0                           	; 1d962
	lea.l	$dff000.l,a3                        	; 1d966
	move.l	a0,$54(a3)                          	; 1d96c
	move.l	a0,$48(a3)                          	; 1d970
	move.l	a1,$50(a3)                          	; 1d974
	move.w	#$26,$66(a3)                        	; 1d978
	move.w	#$26,$60(a3)                        	; 1d97e
	move.w	#$24,$64(a3)                        	; 1d984
	clr.w	$46(a3)                             	; 1d98a
	move.w	#$ffff,$44(a3)                      	; 1d98e
	ror.w	#$4,d0                              	; 1d994
	ori.w	#$b5a,d0                            	; 1d996
	move.w	d0,$40(a3)                          	; 1d99a
	clr.w	$42(a3)                             	; 1d99e
	move.w	#$c02,$58(a3)                       	; 1d9a2
	move.w	#$8400,$96(a3)                      	; 1d9a8

	tst.b	$2(a3)					; the busy flag can lag BLTSIZE: read once and ignore
loc_1d9ae:
	btst	#$e,$2(a3)                          	; 1d9ae
	bne.s	loc_1d9ae                           	; 1d9b4
	movem.l	(a7)+,d0/a0-a1/a3                   	; 1d9b6

loc_1d9ba:
	rts	                                    	; 1d9ba
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1d9bc
	move.w	#$19,d0                             	; 1d9c0

loc_1d9c4:
	jsr	wait_vblank                         	; 1d9c4
	dbra	d0,loc_1d9c4                        	; 1d9ca
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1d9ce
	rts	                                    	; 1d9d2

load_player_sheets:
	move.l	a5,dat_2b388                        	; 1d9d4
	move.l	#$3ed,d2                            	; 1d9da
	lea.l	dat_28ea0,a2                        	; 1d9e0
	move.l	a2,d1                               	; 1d9e6
	jsr	dos_open                            	; 1d9e8
	move.l	d0,dat_2b384                        	; 1d9ee
	beq.w	loc_1dab8                           	; 1d9f4
	movea.l	a5,a4                               	; 1d9f8
	adda.l	#$7918,a4                           	; 1d9fa
	move.l	a4,d2                               	; 1da00
	move.l	#$80e8,d3                           	; 1da02
	move.l	dat_2b384,d1                        	; 1da08
	jsr	dos_read                            	; 1da0e
	move.l	dat_2b384,d1                        	; 1da14
	jsr	dos_close                           	; 1da1a
	movea.l	a4,a2                               	; 1da20
	lea.l	dat_28e08,a3                        	; 1da22
	move.w	#$7,d3                              	; 1da28
	jsr	iff_palette                         	; 1da2c
	move.l	#$7800,d3                           	; 1da32
	movea.l	a5,a3                               	; 1da38
	adda.l	#$100,a4                            	; 1da3a
	jsr	iff_unpack                          	; 1da40
	movea.l	a3,a5                               	; 1da46
	move.l	#$3ed,d2                            	; 1da48
	lea.l	dat_28eac,a2                        	; 1da4e
	move.l	a2,d1                               	; 1da54
	jsr	dos_open                            	; 1da56
	move.l	d0,dat_2b384                        	; 1da5c
	beq.w	loc_1dab8                           	; 1da62
	movea.l	a5,a4                               	; 1da66
	adda.l	#$7918,a4                           	; 1da68
	move.l	a4,d2                               	; 1da6e
	move.l	#$80e8,d3                           	; 1da70
	move.l	dat_2b384,d1                        	; 1da76
	jsr	dos_read                            	; 1da7c
	move.l	dat_2b384,d1                        	; 1da82
	jsr	dos_close                           	; 1da88
	movea.l	a4,a2                               	; 1da8e
	lea.l	dat_28e08,a3                        	; 1da90
	move.w	#$7,d3                              	; 1da96
	jsr	iff_palette                         	; 1da9a
	move.l	#$7800,d3                           	; 1daa0
	movea.l	a5,a3                               	; 1daa6
	adda.l	#$100,a4                            	; 1daa8
	jsr	iff_unpack                          	; 1daae
	movea.l	a3,a5                               	; 1dab4
	rts	                                    	; 1dab6

loc_1dab8:
	jmp	fatal_exit                          	; 1dab8
	dc.w	$0000                               	; 1dabe
