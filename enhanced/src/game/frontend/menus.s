; menus.s - program header, start-up, main menu, single game, options, team stats, wind

start:
	jmp	game_init                           	; 1b01c

main_menu:
	jsr	sub_1bd9c                           	; 1b022
	lea.l	dat_27256,a2                        	; 1b028
	lea.l	dat_2b894,a3                        	; 1b02e
	move.w	dat_2aeec,d0                        	; 1b034
	jsr	menu_select                         	; 1b03a
	move.w	d0,dat_2aeec                        	; 1b040
	lea.l	menu_actions,a4                     	; 1b046
	move.w	d0,d1                               	; 1b04c
	lsl.w	#$2,d1                              	; 1b04e
	movea.l	(a4,d1.w),a4                        	; 1b050
	jsr	(a4)                                	; 1b054
	jmp	main_menu(pc)                       	; 1b056
	dc.w	$4e75                               	; 1b05a

sub_1b05c:
	lea.l	dat_27284,a2                        	; 1b05c
	lea.l	dat_2b894,a3                        	; 1b062
	move.w	dat_2aeee,d0                        	; 1b068
	jsr	menu_select                         	; 1b06e
	move.w	d0,dat_2aeee                        	; 1b074
	cmpi.w	#$2,d0                              	; 1b07a
	beq.w	loc_1b10a                           	; 1b07e
	move.w	d0,$9a(a6)                          	; 1b082
	move.w	#$0,$9c(a6)                         	; 1b086
	move.l	a3,$8a(a6)                          	; 1b08c
	move.l	#$0,$8e(a6)                         	; 1b090
	move.w	#$1,$14(a6)                         	; 1b098
	move.w	#$0,$92(a6)                         	; 1b09e
	move.w	#$0,$94(a6)                         	; 1b0a4
	move.w	#$0,$fc(a6)                         	; 1b0aa
	move.l	#$2bf20,$a2(a6)                     	; 1b0b0
	clr.l	$9e(a6)                             	; 1b0b8
	clr.w	$86(a6)                             	; 1b0bc
	clr.w	$88(a6)                             	; 1b0c0
	clr.l	$f0(a6)                             	; 1b0c4
	clr.l	$f4(a6)                             	; 1b0c8
	move.w	#$c00,$96(a6)                       	; 1b0cc
	move.w	#$f,$98(a6)                         	; 1b0d2
	lea.l	dat_2721c,a2                        	; 1b0d8
	move.l	a2,dat_2af2c                        	; 1b0de
	lea.l	dat_27232,a2                        	; 1b0e4
	move.l	a2,dat_2af30                        	; 1b0ea
	movea.l	$16(a6),a5                          	; 1b0f0
	move.w	#$fffa,d0                           	; 1b0f4
	jsr	team_make_stats                     	; 1b0f8
	clr.w	dat_2b380                           	; 1b0fe
	jsr	sub_1c602                           	; 1b104

loc_1b10a:
	rts	                                    	; 1b10a

sub_1b10c:
	lea.l	dat_27298,a2                        	; 1b10c
	lea.l	dat_2b894,a3                        	; 1b112
	move.w	dat_2aef0,d0                        	; 1b118
	jsr	menu_select                         	; 1b11e
	move.w	d0,dat_2aef0                        	; 1b124
	movea.l	#$0,a2                              	; 1b12a
	cmpi.w	#$2,d0                              	; 1b130
	beq.w	loc_1b272                           	; 1b134
	tst.w	d0                                  	; 1b138
	beq.w	loc_1b144                           	; 1b13a
	lea.l	dat_2b890,a2                        	; 1b13e

loc_1b144:
	clr.w	$86(a6)                             	; 1b144
	clr.w	$88(a6)                             	; 1b148
	clr.l	$f0(a6)                             	; 1b14c
	clr.l	$f4(a6)                             	; 1b150
	move.w	#$1,$9a(a6)                         	; 1b154
	move.w	#$0,$9c(a6)                         	; 1b15a
	move.l	a2,$8a(a6)                          	; 1b160
	move.l	a3,$8e(a6)                          	; 1b164
	move.w	#$0,$14(a6)                         	; 1b168
	move.w	#$0,$92(a6)                         	; 1b16e
	move.w	#$0,$94(a6)                         	; 1b174
	move.w	#$1,$fc(a6)                         	; 1b17a
	move.l	#$2bf20,$a2(a6)                     	; 1b180
	clr.l	$9e(a6)                             	; 1b188
	move.w	#$c00,$96(a6)                       	; 1b18c
	move.w	#$f,$98(a6)                         	; 1b192
	lea.l	dat_2721c,a4                        	; 1b198
	move.l	a4,dat_2af2c                        	; 1b19e
	lea.l	dat_27232,a4                        	; 1b1a4
	move.l	a4,dat_2af30                        	; 1b1aa
	movea.l	$16(a6),a5                          	; 1b1b0
	move.w	#$fffa,d0                           	; 1b1b4
	movem.l	a2-a3,-(a7)                         	; 1b1b8
	jsr	team_make_stats                     	; 1b1bc
	movea.l	$4e(a6),a5                          	; 1b1c2
	move.w	#$fffa,d0                           	; 1b1c6
	jsr	team_make_stats                     	; 1b1ca
	clr.w	dat_2b380                           	; 1b1d0
	jsr	sub_1c602                           	; 1b1d6
	movem.l	(a7)+,a2-a3                         	; 1b1dc
	move.w	#$1,$9a(a6)                         	; 1b1e0
	move.w	#$0,$9c(a6)                         	; 1b1e6
	move.l	a3,$8a(a6)                          	; 1b1ec
	move.l	a2,$8e(a6)                          	; 1b1f0
	move.w	#$0,$14(a6)                         	; 1b1f4
	move.w	#$0,$92(a6)                         	; 1b1fa
	move.w	#$0,$94(a6)                         	; 1b200
	move.w	#$1,$fc(a6)                         	; 1b206
	move.l	#$2bf20,$a2(a6)                     	; 1b20c
	clr.l	$9e(a6)                             	; 1b214
	move.w	$86(a6),d0                          	; 1b218
	move.w	$88(a6),$86(a6)                     	; 1b21c
	move.w	d0,$88(a6)                          	; 1b222
	move.w	#$f,$96(a6)                         	; 1b226
	move.w	#$c00,$98(a6)                       	; 1b22c
	lea.l	dat_2721c,a2                        	; 1b232
	move.l	a2,dat_2af30                        	; 1b238
	lea.l	dat_27232,a2                        	; 1b23e
	move.l	a2,dat_2af2c                        	; 1b244
	movea.l	$16(a6),a5                          	; 1b24a
	move.w	#$fffa,d0                           	; 1b24e
	jsr	team_make_stats                     	; 1b252
	movea.l	$4e(a6),a5                          	; 1b258
	move.w	#$fffa,d0                           	; 1b25c
	jsr	team_make_stats                     	; 1b260
	clr.w	dat_2b380                           	; 1b266
	jsr	sub_1c602                           	; 1b26c

loc_1b272:
	rts	                                    	; 1b272

sub_1b274:
	lea.l	dat_272ac,a2                        	; 1b274
	lea.l	dat_2b894,a3                        	; 1b27a
	move.w	dat_2aef2,d0                        	; 1b280
	jsr	menu_select                         	; 1b286
	move.w	d0,dat_2aef2                        	; 1b28c
	cmpi.w	#$3,d0                              	; 1b292
	beq.w	loc_1b2ae                           	; 1b296
	cmpi.w	#$2,d0                              	; 1b29a
	beq.w	loc_1b39c                           	; 1b29e
	cmpi.w	#$0,d0                              	; 1b2a2
	beq.w	loc_1b2b0                           	; 1b2a6
	bra.w	loc_1b326                           	; 1b2aa

loc_1b2ae:
	rts	                                    	; 1b2ae

loc_1b2b0:
	lea.l	dat_27304,a2                        	; 1b2b0
	lea.l	dat_2b894,a3                        	; 1b2b6
	move.l	a3,$8a(a6)                          	; 1b2bc
	clr.l	$8e(a6)                             	; 1b2c0
	move.w	dat_2aef4,d0                        	; 1b2c4
	jsr	menu_select                         	; 1b2ca
	move.w	d0,dat_2aef4                        	; 1b2d0
	move.w	d0,dat_2aeea                        	; 1b2d6
	lea.l	dat_272e2,a2                        	; 1b2dc
	lea.l	dat_2b894,a3                        	; 1b2e2
	move.w	dat_2aef6,d0                        	; 1b2e8
	jsr	menu_select                         	; 1b2ee
	move.w	d0,dat_2aef6                        	; 1b2f4
	move.w	d0,dat_2aee8                        	; 1b2fa
	lea.l	dat_2721c,a2                        	; 1b300
	move.l	a2,dat_2af2c                        	; 1b306
	lea.l	dat_27232,a2                        	; 1b30c
	move.l	a2,dat_2af30                        	; 1b312
	clr.w	dat_2b380                           	; 1b318
	jsr	sub_1b3fc                           	; 1b31e
	rts	                                    	; 1b324

loc_1b326:
	lea.l	dat_272e2,a2                        	; 1b326
	lea.l	dat_2b894,a3                        	; 1b32c
	move.l	a3,$8a(a6)                          	; 1b332
	move.w	dat_2aef6,d0                        	; 1b336
	jsr	menu_select                         	; 1b33c
	move.w	d0,dat_2aef6                        	; 1b342
	move.w	d0,dat_2aee8                        	; 1b348
	lea.l	dat_272c0,a2                        	; 1b34e
	lea.l	dat_2b890,a3                        	; 1b354
	move.l	a3,$8e(a6)                          	; 1b35a
	move.w	dat_2aef8,d0                        	; 1b35e
	jsr	menu_select                         	; 1b364
	move.w	d0,dat_2aef8                        	; 1b36a
	move.w	d0,dat_2aeea                        	; 1b370
	lea.l	dat_2721c,a2                        	; 1b376
	move.l	a2,dat_2af2c                        	; 1b37c
	lea.l	dat_27227,a2                        	; 1b382
	move.l	a2,dat_2af30                        	; 1b388
	clr.w	dat_2b380                           	; 1b38e
	jsr	sub_1b3fc                           	; 1b394
	rts	                                    	; 1b39a

loc_1b39c:
	rts	                                    	; 1b39c

sub_1b39e:
	lea.l	dat_27326,a2                        	; 1b39e
	lea.l	dat_2b894,a3                        	; 1b3a4
	move.w	dat_2aefc,d0                        	; 1b3aa
	jsr	menu_select                         	; 1b3b0
	move.w	d0,dat_2aefc                        	; 1b3b6
	lsl.w	#$2,d0                              	; 1b3bc
	lea.l	dat_27340,a2                        	; 1b3be
	move.l	(a2,d0.w),dat_2af34                 	; 1b3c4
	rts	                                    	; 1b3cc

sub_1b3ce:
	movea.l	$16(a6),a5                          	; 1b3ce
	move.w	dat_2aee8,d0                        	; 1b3d2
	neg.w	d0                                  	; 1b3d8
	subi.w	#$1,d0                              	; 1b3da
	jsr	team_make_stats                     	; 1b3de
	movea.l	$4e(a6),a5                          	; 1b3e4
	move.w	dat_2aeea,d0                        	; 1b3e8
	neg.w	d0                                  	; 1b3ee
	subi.w	#$1,d0                              	; 1b3f0
	jsr	team_make_stats                     	; 1b3f4
	rts	                                    	; 1b3fa

sub_1b3fc:
	move.w	#$f,$96(a6)                         	; 1b3fc
	move.w	#$c00,$98(a6)                       	; 1b402
	clr.l	$f0(a6)                             	; 1b408
	clr.l	$f4(a6)                             	; 1b40c
	cmpi.w	#$2,dat_2aee8                       	; 1b410
	bgt.w	loc_1b42e                           	; 1b418
	cmpi.w	#$2,dat_2aeea                       	; 1b41c
	bgt.w	loc_1b42e                           	; 1b424
	jsr	match_random_wind                   	; 1b428

loc_1b42e:
	jsr	sub_1b3ce(pc)                       	; 1b42e
	jsr	sub_1c3a8                           	; 1b432
	lea.l	dat_27354,a2                        	; 1b438
	lea.l	dat_2b894,a3                        	; 1b43e
	clr.w	d0                                  	; 1b444
	jsr	menu_select                         	; 1b446
	cmpi.w	#$0,d0                              	; 1b44c
	beq.s	sub_1b3fc                           	; 1b450
	rts	                                    	; 1b452

menu_vars_reset:
	clr.w	dat_2aeec                           	; 1b454
	clr.w	dat_2aeee                           	; 1b45a
	clr.w	dat_2aef0                           	; 1b460
	clr.w	dat_2aef2                           	; 1b466
	clr.w	dat_2aef4                           	; 1b46c
	clr.w	dat_2aef6                           	; 1b472
	clr.w	dat_2aef8                           	; 1b478
	clr.w	dat_2aefa                           	; 1b47e
	clr.w	dat_2aefc                           	; 1b484
	move.l	#$3a98,dat_2af34                    	; 1b48a
	rts	                                    	; 1b494

; Forbid(), wait for top of frame, sprites off, open DOS, load everything, then loop forever on main_menu
game_init:
	movea.l	$4.w,a6                             	; 1b496
	jsr	-$84(a6)                            	; 1b49a

loc_1b49e:
	cmpi.b	#$0,$dff006.l                       	; 1b49e
	bne.s	loc_1b49e                           	; 1b4a6
	move.w	#$20,$dff096.l                      	; 1b4a8
	jsr	save_exit_sp                        	; 1b4b0
	jsr	dos_open_library                    	; 1b4b6
	jsr	frontend_load                       	; 1b4bc
	jsr	loading_done
	move.l	a5,dat_2b330                        	; 1b4c2
	jsr	sub_1bd9c                           	; 1b4c8
	clr.w	dat_2b3a2                           	; 1b4ce
	lea.l	dat_2723c,a2                        	; 1b4d4
	lea.l	dat_2b894,a3                        	; 1b4da
	clr.w	d0                                  	; 1b4e0
	jsr	menu_select                         	; 1b4e2
	move.w	d0,dat_2b3a2                        	; 1b4e8
	jsr	sub_1b928                           	; 1b4ee
	jsr	sub_1c6a6                           	; 1b4f4
	jsr	menu_vars_reset(pc)                 	; 1b4fa
	move.w	#$0,$9a(a6)                         	; 1b4fe
	move.w	#$0,$9c(a6)                         	; 1b504
	move.l	#$0,$8a(a6)                         	; 1b50a
	move.l	#$0,$8e(a6)                         	; 1b512
	move.w	#$0,$14(a6)                         	; 1b51a
	move.w	#$0,$92(a6)                         	; 1b520
	move.w	#$0,$94(a6)                         	; 1b526
	move.w	#$0,$fc(a6)                         	; 1b52c
	jsr	sub_1b65c                           	; 1b532

loc_1b538:
	jsr	main_menu(pc)                       	; 1b538
	bra.s	loc_1b538                           	; 1b53c
	dc.w	$0000                               	; 1b53e

sub_1b540:
	tst.w	d1                                  	; 1b540
	bge.w	loc_1b54e                           	; 1b542
	move.w	#$0,d1                              	; 1b546
	bra.w	loc_1b55a                           	; 1b54a

loc_1b54e:
	cmpi.w	#$64,d1                             	; 1b54e
	ble.w	loc_1b55a                           	; 1b552
	move.w	#$64,d1                             	; 1b556

loc_1b55a:
	rts	                                    	; 1b55a

; D0 = class -6..+1 (row of team_class_table). Copies speed/accuracy/stamina/aggression per player, each +/- 10 at random
team_make_stats:
	addi.w	#$6,d0                              	; 1b55c
	mulu.w	#$4,d0                              	; 1b560
	lea.l	team_class_table,a2                 	; 1b564
	movea.l	(a2,d0.w),a3                        	; 1b56a
	moveq	#10,d7                              	; 1b56e

loc_1b570:
	move.w	(a3)+,d1                            	; 1b570
	jsr	random                              	; 1b572
	move.w	rnd_seed,d2                         	; 1b578
	andi.l	#$ffff,d2                           	; 1b57e
	divu.w	#$14,d2                             	; 1b584
	swap	d2                                  	; 1b588
	add.w	d2,d1                               	; 1b58a
	subi.w	#$a,d1                              	; 1b58c
	move.w	d1,$24(a5)                          	; 1b590
	move.w	(a3)+,d1                            	; 1b594
	jsr	random                              	; 1b596
	move.w	rnd_seed,d2                         	; 1b59c
	andi.l	#$ffff,d2                           	; 1b5a2
	divu.w	#$14,d2                             	; 1b5a8
	swap	d2                                  	; 1b5ac
	add.w	d2,d1                               	; 1b5ae
	subi.w	#$a,d1                              	; 1b5b0
	jsr	sub_1b540(pc)                       	; 1b5b4
	move.w	d1,$28(a5)                          	; 1b5b8
	move.w	(a3)+,d1                            	; 1b5bc
	jsr	random                              	; 1b5be
	move.w	rnd_seed,d2                         	; 1b5c4
	andi.l	#$ffff,d2                           	; 1b5ca
	divu.w	#$14,d2                             	; 1b5d0
	swap	d2                                  	; 1b5d4
	add.w	d2,d1                               	; 1b5d6
	subi.w	#$a,d1                              	; 1b5d8
	jsr	sub_1b540(pc)                       	; 1b5dc
	move.w	d1,$2a(a5)                          	; 1b5e0
	move.w	(a3)+,d1                            	; 1b5e4
	move.w	d1,d3                               	; 1b5e6
	jsr	random                              	; 1b5e8
	move.w	rnd_seed,d2                         	; 1b5ee
	andi.l	#$ffff,d2                           	; 1b5f4
	divu.w	#$14,d2                             	; 1b5fa
	swap	d2                                  	; 1b5fe
	subi.w	#$a,d2                              	; 1b600
	muls.w	d2,d3                               	; 1b604
	divs.w	#$64,d3                             	; 1b606
	add.w	d3,d1                               	; 1b60a
	jsr	sub_1b540(pc)                       	; 1b60c
	move.w	d1,$2c(a5)                          	; 1b610
	movea.l	a5,a2                               	; 1b614
	adda.l	#$36,a2                             	; 1b616
	movea.l	#$2b,a4                             	; 1b61c
	jsr	sub_1e068                           	; 1b622

loc_1b628:
	move.b	(a4)+,(a2)+                         	; 1b628
	bne.s	loc_1b628                           	; 1b62a
	move.w	#$b,d0                              	; 1b62c
	sub.w	d7,d0                               	; 1b630
	lsl.w	#$1,d0                              	; 1b632
	lea.l	dat_278a2,a4                        	; 1b634
	move.b	(a4,d0.w),-(a2)                     	; 1b63a
	move.b	$1(a4,d0.w),$1(a2)                  	; 1b63e
	clr.b	$2(a2)                              	; 1b644
	clr.w	$96(a5)                             	; 1b648
	clr.w	$94(a5)                             	; 1b64c
	adda.l	#$172,a5                            	; 1b650
	dbra	d7,loc_1b570                        	; 1b656
	rts	                                    	; 1b65a

sub_1b65c:
	jsr	sub_1bd9c                           	; 1b65c
	jsr	sub_1bb5a                           	; 1b662
	jsr	sub_1bdd6                           	; 1b668
	move.w	#$1,d0                              	; 1b66e
	move.w	#$0,d1                              	; 1b672
	mulu.w	#$c,d0                              	; 1b676
	addi.w	#$15,d0                             	; 1b67a
	mulu.w	#$10,d1                             	; 1b67e
	addi.w	#$1c,d1                             	; 1b682
	move.w	d0,dat_2b394                        	; 1b686
	move.w	d1,dat_2b396                        	; 1b68c
	move.w	#$102,dat_2b398                     	; 1b692
	lea.l	dat_1b6aa,a4                        	; 1b69a
	jsr	sub_1bdfa                           	; 1b6a0
	bra.w	loc_1b6ba                           	; 1b6a6

dat_1b6aa:
	dc.b	'K-I-C-K   O-F-F',0                 	; 1b6aa

loc_1b6ba:
	move.w	#$0,d0                              	; 1b6ba
	move.w	#$2,d1                              	; 1b6be
	mulu.w	#$c,d0                              	; 1b6c2
	addi.w	#$15,d0                             	; 1b6c6
	mulu.w	#$10,d1                             	; 1b6ca
	addi.w	#$1c,d1                             	; 1b6ce
	move.w	d0,dat_2b394                        	; 1b6d2
	move.w	d1,dat_2b396                        	; 1b6d8
	move.w	#$10a,dat_2b398                     	; 1b6de
	lea.l	dat_1b6f6,a4                        	; 1b6e6
	jsr	sub_1bdfa                           	; 1b6ec
	bra.w	loc_1b702                           	; 1b6f2

dat_1b6f6:
	dc.b	'WRITTEN BY',0                      	; 1b6f6
	dc.b	$00                                 	; 1b701

loc_1b702:
	move.w	#$0,d0                              	; 1b702
	move.w	#$4,d1                              	; 1b706
	mulu.w	#$c,d0                              	; 1b70a
	addi.w	#$15,d0                             	; 1b70e
	mulu.w	#$10,d1                             	; 1b712
	addi.w	#$1c,d1                             	; 1b716
	move.w	d0,dat_2b394                        	; 1b71a
	move.w	d1,dat_2b396                        	; 1b720
	move.w	#$202,dat_2b398                     	; 1b726
	lea.l	dat_1b73e,a4                        	; 1b72e
	jsr	sub_1bdfa                           	; 1b734
	bra.w	loc_1b748                           	; 1b73a

dat_1b73e:
	dc.b	'DINO DINI',0                       	; 1b73e

loc_1b748:
	move.w	#$0,d0                              	; 1b748
	move.w	#$7,d1                              	; 1b74c
	mulu.w	#$c,d0                              	; 1b750
	addi.w	#$15,d0                             	; 1b754
	mulu.w	#$10,d1                             	; 1b758
	addi.w	#$1c,d1                             	; 1b75c
	move.w	d0,dat_2b394                        	; 1b760
	move.w	d1,dat_2b396                        	; 1b766
	move.w	#$10a,dat_2b398                     	; 1b76c
	lea.l	dat_1b784,a4                        	; 1b774
	jsr	print_string                        	; 1b77a
	bra.w	loc_1b790                           	; 1b780

dat_1b784:
	dc.b	' COPYRIGHT ',0                     	; 1b784

loc_1b790:
	move.w	#$103,dat_2b398                     	; 1b790
	lea.l	dat_1b7a8,a4                        	; 1b798
	jsr	print_string                        	; 1b79e
	bra.w	loc_1b7ae                           	; 1b7a4

dat_1b7a8:
	dc.b	'ANCO ',0                           	; 1b7a8

loc_1b7ae:
	move.w	#$10a,dat_2b398                     	; 1b7ae
	lea.l	dat_1b7c6,a4                        	; 1b7b6
	jsr	print_string                        	; 1b7bc
	bra.w	loc_1b7cc                           	; 1b7c2

dat_1b7c6:
	dc.b	'1989',0                            	; 1b7c6
	dc.b	$00                                 	; 1b7cb

loc_1b7cc:
	move.w	#$12c,d2                            	; 1b7cc
	move.w	#$f0,dat_2af40                      	; 1b7d0
	move.w	#$f00,dat_2af42                     	; 1b7d8
	move.w	#$ff0,dat_2af50                     	; 1b7e0
	jsr	sub_1bc88                           	; 1b7e8
	move.w	#$fa,d2                             	; 1b7ee
	jsr	sub_1baf2                           	; 1b7f2
	rts	                                    	; 1b7f8

frontend_load:
	lea.l	game_block,a6                       	; 1b7fa
	move.l	a6,dat_2af14                        	; 1b800
	movea.l	0(a6),a2                            	; 1b806
	jsr	(a2)                                	; 1b80a
	lea.l	loc_1c65e,a2                        	; 1b80c
	move.l	a2,$c(a6)                           	; 1b812
	move.w	#$1f,d0                             	; 1b816
	lea.l	$dff180.l,a0                        	; 1b81a

loc_1b820:
	clr.w	(a0)+                               	; 1b820
	dbra	d0,loc_1b820                        	; 1b822
	clr.w	dat_2af2a                           	; 1b826
	clr.w	dat_2af28                           	; 1b82c
	movea.l	a5,a4                               	; 1b832
	move.l	#$3ed,d2                            	; 1b834
	lea.l	dat_278bc,a2                        	; 1b83a
	move.l	a2,d1                               	; 1b840
	jsr	dos_open                            	; 1b842
	move.l	d0,dat_2af1e                        	; 1b848
	beq.w	loc_1c660                           	; 1b84e
	move.l	a5,dat_2af24                        	; 1b852
	movea.l	dat_2b4e4,a4                        	; 1b858
	move.l	a4,d2                               	; 1b85e
	move.l	#$80e8,d3                           	; 1b860
	move.l	dat_2af1e,d1                        	; 1b866
	jsr	dos_read                            	; 1b86c
	move.l	dat_2af1e,d1                        	; 1b872
	jsr	dos_close                           	; 1b878
	movea.l	dat_2af24,a3                        	; 1b87e
	movea.l	a4,a2                               	; 1b884
	move.w	#$f,d3                              	; 1b886
	jsr	iff_palette                         	; 1b88a
	adda.l	#$118,a4                            	; 1b890
	move.l	#$7d00,d3                           	; 1b896
	jsr	iff_unpack                          	; 1b89c
	movea.l	a3,a5                               	; 1b8a2
	rts	                                    	; 1b8a4

sub_1b8a6:
	lea.l	dat_278c9,a0                        	; 1b8a6
	move.l	a0,d1                               	; 1b8ac
	move.l	#$3ed,d2                            	; 1b8ae
	jsr	dos_open                            	; 1b8b4
	move.l	d0,dat_2af1e                        	; 1b8ba
	move.l	a5,d2                               	; 1b8c0
	move.l	dat_2af1e,d1                        	; 1b8c2
	move.l	#$c350,d3                           	; 1b8c8
	jsr	dos_read                            	; 1b8ce
	move.l	dat_2af1e,d1                        	; 1b8d4
	jsr	dos_close                           	; 1b8da
	lea.l	$dff180.l,a3                        	; 1b8e0
	movea.l	a5,a4                               	; 1b8e6
	movea.l	a4,a2                               	; 1b8e8
	move.w	#$1f,d3                             	; 1b8ea
	jsr	iff_palette                         	; 1b8ee
	movea.l	dat_2b4e4,a3                        	; 1b8f4
	adda.l	#$e4,a4                             	; 1b8fa
	move.l	#$9c40,d3                           	; 1b900
	jsr	iff_unpack                          	; 1b906
	movea.l	dat_2b4e4,a2                        	; 1b90c
	jsr	sub_26f48                           	; 1b912
	move.w	#$4881,$8e(a4)                      	; 1b918
	move.w	#$10c1,$90(a4)                      	; 1b91e
	rts	                                    	; 1b924

sub_1b926:
	rts	                                    	; 1b926

sub_1b928:
	rts	                                    	; 1b928
	dc.w	$4e75                               	; 1b92a

loc_1b92c:
	lea.l	game_block,a6                       	; 1b92c
	movea.l	$8(a6),a2                           	; 1b932
	jmp	(a2)                                	; 1b936

; sum of five rnd(400) minus 1000: bell-shaped, -1000..+995
rnd_bell:
	jsr	random                              	; 1b938
	move.w	rnd_seed,d0                         	; 1b93e
	andi.l	#$ffff,d0                           	; 1b944
	divu.w	#$190,d0                            	; 1b94a
	swap	d0                                  	; 1b94e
	jsr	random                              	; 1b950
	move.w	rnd_seed,d1                         	; 1b956
	andi.l	#$ffff,d1                           	; 1b95c
	divu.w	#$190,d1                            	; 1b962
	swap	d1                                  	; 1b966
	add.w	d0,d1                               	; 1b968
	jsr	random                              	; 1b96a
	move.w	rnd_seed,d0                         	; 1b970
	andi.l	#$ffff,d0                           	; 1b976
	divu.w	#$190,d0                            	; 1b97c
	swap	d0                                  	; 1b980
	add.w	d0,d1                               	; 1b982
	jsr	random                              	; 1b984
	move.w	rnd_seed,d0                         	; 1b98a
	andi.l	#$ffff,d0                           	; 1b990
	divu.w	#$190,d0                            	; 1b996
	swap	d0                                  	; 1b99a
	add.w	d0,d1                               	; 1b99c
	jsr	random                              	; 1b99e
	move.w	rnd_seed,d0                         	; 1b9a4
	andi.l	#$ffff,d0                           	; 1b9aa
	divu.w	#$190,d0                            	; 1b9b0
	swap	d0                                  	; 1b9b4
	add.w	d0,d1                               	; 1b9b6
	subi.w	#$3e8,d1                            	; 1b9b8
	rts	                                    	; 1b9bc

; rolls the match wind: wind_x/y = rnd_bell * 100 (16.16), i.e. up to about +/-1.5 px per frame
match_random_wind:
	jsr	rnd_bell(pc)                        	; 1b9be
	muls.w	#$64,d1                             	; 1b9c2
	move.l	d1,$f0(a6)                          	; 1b9c6
	jsr	rnd_bell(pc)                        	; 1b9ca
	muls.w	#$64,d1                             	; 1b9ce
	move.l	d1,$f4(a6)                          	; 1b9d2
	rts	                                    	; 1b9d6

sub_1b9d8:
	movem.l	d0-d7/a0-a3/a5-a6,-(a7)             	; 1b9d8

loc_1b9dc:
	move.l	a3,d1                               	; 1b9dc
	move.l	#$3ed,d2                            	; 1b9de
	jsr	dos_open                            	; 1b9e4
	move.l	d0,dat_2af1e                        	; 1b9ea
	beq.s	loc_1b9dc                           	; 1b9f0
	move.l	dat_2b4e4,d2                        	; 1b9f2
	addi.l	#$a028,d2                           	; 1b9f8
	move.l	dat_2af1e,d1                        	; 1b9fe
	move.l	#$4e20,d3                           	; 1ba04
	jsr	dos_read                            	; 1ba0a
	move.l	dat_2af1e,d1                        	; 1ba10
	jsr	dos_close                           	; 1ba16
	movea.l	d2,a4                               	; 1ba1c
	movem.l	(a7)+,d0-d7/a0-a3/a5-a6             	; 1ba1e
	rts	                                    	; 1ba22

sub_1ba24:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1ba24
	jsr	sub_1b9d8(pc)                       	; 1ba28
	mulu.w	#$a0,d1                             	; 1ba2c
	ext.l	d0                                  	; 1ba30
	divu.w	#$10,d0                             	; 1ba32
	lsl.w	#$1,d0                              	; 1ba36
	add.w	d0,d1                               	; 1ba38
	movea.l	dat_2b4e4,a3                        	; 1ba3a
	adda.l	d1,a3                               	; 1ba40
	swap	d0                                  	; 1ba42
	adda.l	#$b4,a4                             	; 1ba44
	jsr	iff_unpack                          	; 1ba4a
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1ba50
	rts	                                    	; 1ba54

sub_1ba56:
	move.w	#$0,d6                              	; 1ba56

sub_1ba5a:
	movea.l	a2,a5                               	; 1ba5a
	adda.l	#$2,a2                              	; 1ba5c
	move.w	(a2)+,d5                            	; 1ba62
	move.w	#$ffff,dat_2af22                    	; 1ba64

loc_1ba6c:
	movea.l	a2,a3                               	; 1ba6c
	move.w	d6,d7                               	; 1ba6e
	lsl.w	#$3,d7                              	; 1ba70
	add.w	d6,d7                               	; 1ba72
	add.w	d6,d7                               	; 1ba74
	ext.l	d7                                  	; 1ba76
	adda.l	d7,a3                               	; 1ba78
	move.w	(a3)+,d0                            	; 1ba7a
	move.w	(a3)+,d1                            	; 1ba7c
	move.w	(a3)+,d3                            	; 1ba7e
	move.w	(a3)+,d4                            	; 1ba80
	move.w	(a3)+,d2                            	; 1ba82
	jsr	sub_1e170                           	; 1ba84
	lea.l	dat_2b894,a4                        	; 1ba8a

loc_1ba90:
	jsr	joystick_read                       	; 1ba90
	tst.w	$2(a4)                              	; 1ba96
	bmi.w	loc_1baea                           	; 1ba9a
	move.w	(a4),d7                             	; 1ba9e
	cmp.w	dat_2af22,d7                        	; 1baa0
	beq.s	loc_1ba90                           	; 1baa6
	move.w	d7,dat_2af22                        	; 1baa8
	tst.w	(a5)                                	; 1baae
	beq.w	loc_1babc                           	; 1bab0
	subi.w	#$2,d7                              	; 1bab4
	andi.w	#$7,d7                              	; 1bab8

loc_1babc:
	cmpi.w	#$2,d7                              	; 1babc
	beq.w	loc_1baca                           	; 1bac0
	cmpi.w	#$6,d7                              	; 1bac4
	bne.s	loc_1ba90                           	; 1bac8

loc_1baca:
	lsr.w	#$1,d7                              	; 1baca
	subi.w	#$2,d7                              	; 1bacc
	sub.w	d7,d6                               	; 1bad0
	bpl.w	loc_1bada                           	; 1bad2
	move.w	#$0,d6                              	; 1bad6

loc_1bada:
	cmp.w	d5,d6                               	; 1bada
	ble.w	loc_1bae2                           	; 1badc
	move.w	d5,d6                               	; 1bae0

loc_1bae2:
	jsr	sub_1e170                           	; 1bae2
	bra.s	loc_1ba6c                           	; 1bae8

loc_1baea:
	jsr	sub_1e170                           	; 1baea
	rts	                                    	; 1baf0

sub_1baf2:
	movem.l	d0-d2/a0-a2,-(a7)                   	; 1baf2

loc_1baf6:
	jsr	wait_vblank                         	; 1baf6
	dbra	d2,loc_1baf6                        	; 1bafc
	movem.l	(a7)+,d0-d2/a0-a2                   	; 1bb00
	rts	                                    	; 1bb04

sub_1bb06:
	movem.l	d0-d2/a0-a3,-(a7)                   	; 1bb06

loc_1bb0a:
	lea.l	dat_2b894,a3                        	; 1bb0a
	jsr	joystick_read                       	; 1bb10
	jsr	wait_vblank                         	; 1bb16
	tst.w	$2(a3)                              	; 1bb1c
	bmi.s	loc_1bb0a                           	; 1bb20
	lea.l	dat_2b890,a3                        	; 1bb22
	tst.w	$2(a3)                              	; 1bb28
	bmi.s	loc_1bb0a                           	; 1bb2c

loc_1bb2e:
	lea.l	dat_2b894,a3                        	; 1bb2e
	jsr	joystick_read                       	; 1bb34
	jsr	wait_vblank                         	; 1bb3a
	tst.w	$2(a3)                              	; 1bb40
	bmi.w	loc_1bb54                           	; 1bb44
	lea.l	dat_2b890,a3                        	; 1bb48
	tst.w	$2(a3)                              	; 1bb4e
	bpl.s	loc_1bb2e                           	; 1bb52

loc_1bb54:
	movem.l	(a7)+,d0-d2/a0-a3                   	; 1bb54
	rts	                                    	; 1bb58
