; teams.s - team set-up, formations, per-team update


sub_1f708:
	clr.l	$9e(a5)                             	; 1f708
	move.w	d0,$14(a5)                          	; 1f70c
	move.w	#$ffff,$12(a5)                      	; 1f710
	clr.w	$8(a5)                              	; 1f716
	clr.w	$10(a5)                             	; 1f71a
	clr.w	$e(a5)                              	; 1f71e
	move.w	(a3)+,0(a5)                         	; 1f722
	move.w	(a3)+,$4(a5)                        	; 1f726
	move.w	#$ffff,$20(a5)                      	; 1f72a
	move.w	#$0,$c(a5)                          	; 1f730
	move.w	#$0,$9c(a5)                         	; 1f736
	clr.w	$32(a5)                             	; 1f73c
	clr.w	$30(a5)                             	; 1f740
	clr.w	$34(a5)                             	; 1f744
	clr.w	$1c(a5)                             	; 1f748
	rts	                                    	; 1f74c

sub_1f74e:
	move.l	a5,team_a                           	; 1f74e

teams_build:
	movea.l	team_a,a5                           	; 1f754
	lea.l	dat_2a884,a3                        	; 1f75a
	moveq	#0,d0                               	; 1f760

loc_1f762:
	jsr	sub_1f708(pc)                       	; 1f762
	adda.l	#$172,a5                            	; 1f766
	addq.w	#$1,d0                              	; 1f76c
	cmpi.w	#$b,d0                              	; 1f76e
	bne.s	loc_1f762                           	; 1f772
	move.l	a5,team_b                           	; 1f774
	moveq	#0,d0                               	; 1f77a

loc_1f77c:
	jsr	sub_1f708(pc)                       	; 1f77c
	adda.l	#$172,a5                            	; 1f780
	addq.w	#$1,d0                              	; 1f786
	cmpi.w	#$b,d0                              	; 1f788
	bne.s	loc_1f77c                           	; 1f78c
	jsr	sub_1f796                           	; 1f78e
	rts	                                    	; 1f794

sub_1f796:
	lea.l	team_a,a2                           	; 1f796
	clr.l	$1a(a2)                             	; 1f79c
	clr.l	$16(a2)                             	; 1f7a0
	clr.l	$12(a2)                             	; 1f7a4
	clr.l	$a(a2)                              	; 1f7a8
	clr.l	$e(a2)                              	; 1f7ac
	move.w	#$ffff,$24(a2)                      	; 1f7b0
	lea.l	team_b,a2                           	; 1f7b6
	clr.l	$1a(a2)                             	; 1f7bc
	clr.l	$16(a2)                             	; 1f7c0
	clr.l	$12(a2)                             	; 1f7c4
	clr.l	$a(a2)                              	; 1f7c8
	clr.l	$e(a2)                              	; 1f7cc
	move.w	#$ffff,$24(a2)                      	; 1f7d0
	clr.w	dat_2b6cc                           	; 1f7d6
	rts	                                    	; 1f7dc

sub_1f7de:
	lea.l	team_a,a1                           	; 1f7de
	tst.w	d2                                  	; 1f7e4
	beq.w	loc_1f7f0                           	; 1f7e6
	lea.l	team_b,a1                           	; 1f7ea

loc_1f7f0:
	jsr	tactic_load                         	; 1f7f0
	movea.l	0(a1),a5                            	; 1f7f6
	clr.l	$16(a1)                             	; 1f7fa
	move.l	d3,$12(a1)                          	; 1f7fe
	beq.w	loc_1f812                           	; 1f802
	movea.l	a5,a4                               	; 1f806
	adda.l	#$172,a4                            	; 1f808
	move.l	a4,$16(a1)                          	; 1f80e

loc_1f812:
	move.w	d1,$8(a1)                           	; 1f812
	clr.l	$4(a1)                              	; 1f816
	clr.l	$1a(a1)                             	; 1f81a
	lea.l	dat_2a884,a3                        	; 1f81e
	move.w	#$a,d7                              	; 1f824

loc_1f828:
	move.w	#$ffff,$12(a5)                      	; 1f828
	move.w	$24(a5),$a(a5)                      	; 1f82e
	move.w	#$21,$c(a5)                         	; 1f834
	move.w	(a3)+,d1                            	; 1f83a
	move.w	(a3)+,d2                            	; 1f83c
	move.w	d1,d3                               	; 1f83e
	subi.w	#$2ee,d3                            	; 1f840
	tst.w	$8(a1)                              	; 1f844
	beq.w	loc_1f854                           	; 1f848
	move.w	#$570,d4                            	; 1f84c
	sub.w	d2,d4                               	; 1f850
	move.w	d4,d2                               	; 1f852

loc_1f854:
	move.w	d1,$86(a5)                          	; 1f854
	move.w	d2,$88(a5)                          	; 1f858
	move.w	d3,0(a5)                            	; 1f85c
	move.w	d2,$4(a5)                           	; 1f860
	adda.l	#$172,a5                            	; 1f864
	dbra	d7,loc_1f828                        	; 1f86a
	rts	                                    	; 1f86e
	lea.l	dat_2a884,a3                        	; 1f870
	move.w	#$a,d7                              	; 1f876

loc_1f87a:
	move.w	#$4,$c(a5)                          	; 1f87a
	move.w	(a3)+,d1                            	; 1f880
	move.w	(a3)+,d2                            	; 1f882
	tst.w	$8(a1)                              	; 1f884
	beq.w	loc_1f894                           	; 1f888
	move.w	#$570,d3                            	; 1f88c
	sub.w	d2,d3                               	; 1f890
	move.w	d3,d2                               	; 1f892

loc_1f894:
	move.w	d1,$8a(a5)                          	; 1f894
	move.w	d2,$90(a5)                          	; 1f898
	adda.l	#$172,a5                            	; 1f89c
	dbra	d7,loc_1f87a                        	; 1f8a2
	rts	                                    	; 1f8a6

tactic_mirror:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1f8a8
	movea.l	0(a1),a5                            	; 1f8ac
	move.w	#$a,d7                              	; 1f8b0

loc_1f8b4:
	move.w	#$0,d6                              	; 1f8b4

loc_1f8b8:
	move.w	#$570,d0                            	; 1f8b8
	sub.w	$48(a5,d6.w),d0                     	; 1f8bc
	move.w	d0,$48(a5,d6.w)                     	; 1f8c0
	move.w	#$390,d0                            	; 1f8c4
	sub.w	$46(a5,d6.w),d0                     	; 1f8c8
	move.w	d0,$46(a5,d6.w)                     	; 1f8cc
	addq.w	#$4,d6                              	; 1f8d0
	cmpi.w	#$40,d6                             	; 1f8d2
	bne.s	loc_1f8b8                           	; 1f8d6
	adda.l	#$172,a5                            	; 1f8d8
	dbra	d7,loc_1f8b4                        	; 1f8de
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1f8e2
	rts	                                    	; 1f8e6

; TACTxxx.DAT: 10 outfield players, 64 bytes each = 16 (x,y) targets. Slots 0-11 = pitch zone of the ball, 12-15 = set pieces. Last 60 bytes of each file are never read
tactic_load:
	cmp.w	$24(a1),d4                          	; 1f8e8
	beq.w	loc_1f9bc                           	; 1f8ec
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1f8f0
	tst.w	d4                                  	; 1f8f4
	beq.w	loc_1f918                           	; 1f8f6
	cmpi.w	#$1,d4                              	; 1f8fa
	beq.w	loc_1f922                           	; 1f8fe
	cmpi.w	#$2,d4                              	; 1f902
	beq.w	loc_1f92c                           	; 1f906
	cmpi.w	#$3,d4                              	; 1f90a
	beq.w	loc_1f936                           	; 1f90e
	jmp	fatal_exit                          	; 1f912

loc_1f918:
	lea.l	dat_2a8b0,a2                        	; 1f918
	bra.w	loc_1f93c                           	; 1f91e

loc_1f922:
	lea.l	dat_2a8bc,a2                        	; 1f922
	bra.w	loc_1f93c                           	; 1f928

loc_1f92c:
	lea.l	dat_2a8c8,a2                        	; 1f92c
	bra.w	loc_1f93c                           	; 1f932

loc_1f936:
	lea.l	dat_2a8d4,a2                        	; 1f936

loc_1f93c:
	move.l	#$3ed,d2                            	; 1f93c
	move.l	a2,d1                               	; 1f942
	jsr	dos_open                            	; 1f944
	move.l	d0,dat_2b6ce                        	; 1f94a
	movea.l	0(a1),a5                            	; 1f950
	adda.l	#$172,a5                            	; 1f954
	move.w	#$9,d7                              	; 1f95a

loc_1f95e:
	lea.l	$46(a5),a2                          	; 1f95e
	move.l	a2,d2                               	; 1f962
	move.l	#$40,d3                             	; 1f964
	move.l	dat_2b6ce,d1                        	; 1f96a
	jsr	dos_read                            	; 1f970
	adda.l	#$172,a5                            	; 1f976
	dbra	d7,loc_1f95e                        	; 1f97c
	move.l	dat_2b6ce,d1                        	; 1f980
	jsr	dos_close                           	; 1f986
	move.w	d4,$24(a1)                          	; 1f98c
	move.w	#$46,d0                             	; 1f990
	movea.l	0(a1),a5                            	; 1f994
	move.w	#$f,d1                              	; 1f998

loc_1f99c:
	move.w	#$1c8,(a5,d0.w)                     	; 1f99c
	move.w	#$12,$2(a5,d0.w)                    	; 1f9a2
	addq.l	#$4,d0                              	; 1f9a8
	dbra	d1,loc_1f99c                        	; 1f9aa
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1f9ae
	tst.w	d1                                  	; 1f9b2
	beq.w	loc_1f9bc                           	; 1f9b4
	jsr	tactic_mirror(pc)                   	; 1f9b8

loc_1f9bc:
	rts	                                    	; 1f9bc

teams_update:
	subq.w	#$1,dat_2b6cc                       	; 1f9be
	bge.w	loc_1f9d0                           	; 1f9c4
	move.w	#$32,dat_2b6cc                      	; 1f9c8

loc_1f9d0:
	lea.l	team_a,a0                           	; 1f9d0
	lea.l	team_b,a1                           	; 1f9d6
	move.w	#$0,dat_2b9e8                       	; 1f9dc
	move.w	#$4,dat_2b6c8                       	; 1f9e4
	jsr	team_update                         	; 1f9ec
	lea.l	team_b,a0                           	; 1f9f2
	lea.l	team_a,a1                           	; 1f9f8
	move.w	#$2,dat_2b6c8                       	; 1f9fe
	move.w	#$64,dat_2b9e8                      	; 1fa06

team_update:
	movea.l	0(a0),a5                            	; 1fa0e
	move.l	#$7fffffff,dat_2b6e8                	; 1fa12
	move.l	#$7fffffff,dat_2b6ec                	; 1fa1c
	clr.w	$36(a0)                             	; 1fa26
	move.w	#$a,d7                              	; 1fa2a

loc_1fa2e:
	tst.w	$c(a5)                              	; 1fa2e
	beq.w	loc_1fa86                           	; 1fa32
	move.w	dat_2b6cc,d0                        	; 1fa36
	cmp.w	$14(a5),d0                          	; 1fa3c
	bne.w	loc_1fa7a                           	; 1fa40
	tst.w	$14(a5)                             	; 1fa44
	beq.w	loc_1fa7a                           	; 1fa48
		; tiring: once every 51 frames speed -= speed / (stamina*80 + 2000)
	addq.w	#$1,$32(a5)                         	; 1fa4c
	move.w	$2a(a5),d0                          	; 1fa50
	mulu.w	#$50,d0                             	; 1fa54
	addi.l	#$7d0,d0                            	; 1fa58
	move.l	$24(a5),d1                          	; 1fa5e
	divu.w	d0,d1                               	; 1fa62
	ext.l	d1                                  	; 1fa64
	sub.l	d1,$24(a5)                          	; 1fa66
	tst.w	$30(a5)                             	; 1fa6a
	beq.w	loc_1fa7a                           	; 1fa6e
	addq.w	#$1,$24(a5)                         	; 1fa72
	subq.w	#$1,$30(a5)                         	; 1fa76

loc_1fa7a:
	jsr	player_update                       	; 1fa7a
	move.w	dat_2b6c8,d6                        	; 1fa80

loc_1fa86:
	jsr	sub_22688                           	; 1fa86
	adda.l	#$172,a5                            	; 1fa8c
	dbra	d7,loc_1fa2e                        	; 1fa92
	tst.l	$1a(a0)                             	; 1fa96
	beq.w	loc_1fab4                           	; 1fa9a
	movea.l	$1a(a0),a2                          	; 1fa9e
	move.w	$1e(a0),d0                          	; 1faa2
	eor.w	d0,(a2)                             	; 1faa6
	move.w	$20(a0),d0                          	; 1faa8
	eor.w	d0,$2(a2)                           	; 1faac
	clr.l	$1a(a0)                             	; 1fab0

loc_1fab4:
	tst.l	$12(a0)                             	; 1fab4
	beq.w	loc_1fb1e                           	; 1fab8
	movea.l	$16(a0),a5                          	; 1fabc
	tst.l	$9e(a5)                             	; 1fac0
	beq.w	loc_1fb1e                           	; 1fac4
	move.w	0(a5),d0                            	; 1fac8
	move.w	$4(a5),d1                           	; 1facc
	sub.w	dat_2b3ac,d0                        	; 1fad0
	sub.w	dat_2b3b0,d1                        	; 1fad6
	subi.w	#$8,d0                              	; 1fadc
	addi.w	#$8,d1                              	; 1fae0
	mulu.w	#$7e,d1                             	; 1fae4
	ext.l	d0                                  	; 1fae8
	divu.w	#$10,d0                             	; 1faea
	lsl.w	#$1,d0                              	; 1faee
	add.w	d0,d1                               	; 1faf0
	movea.l	dat_28d48,a2                        	; 1faf2
	adda.l	d1,a2                               	; 1faf8
	swap	d0                                  	; 1fafa
	move.l	a2,$1a(a0)                          	; 1fafc
	lsl.w	#$2,d0                              	; 1fb00
	lea.l	dat_2a8e0,a3                        	; 1fb02
	move.w	(a3,d0.w),d1                        	; 1fb08
	move.w	d1,$1e(a0)                          	; 1fb0c
	eor.w	d1,(a2)                             	; 1fb10
	move.w	$2(a3,d0.w),d1                      	; 1fb12
	move.w	d1,$20(a0)                          	; 1fb16
	eor.w	d1,$2(a2)                           	; 1fb1a

loc_1fb1e:
	move.l	dat_2b6f0,$a(a0)                    	; 1fb1e
	move.l	dat_2b6f4,$e(a0)                    	; 1fb26
	jsr	choose_controlled_player            	; 1fb2e
	rts	                                    	; 1fb34
	dc.w	$0000                               	; 1fb36

sub_1fb38:
	clr.w	dat_2b704                           	; 1fb38
	clr.w	dat_2b70c                           	; 1fb3e
	rts	                                    	; 1fb44

sub_1fb46:
	cmpi.w	#$c,0(a5)                           	; 1fb46
	blt.w	loc_1fb5a                           	; 1fb4c
	cmpi.w	#$378,0(a5)                         	; 1fb50
	blt.w	loc_1fb6e                           	; 1fb56

loc_1fb5a:
	move.w	$8(a5),d0                           	; 1fb5a
	lea.l	dat_2a922,a2                        	; 1fb5e
	move.b	(a2,d0.w),d0                        	; 1fb64
	ext.w	d0                                  	; 1fb68
	move.w	d0,$8(a5)                           	; 1fb6a

loc_1fb6e:
	rts	                                    	; 1fb6e
