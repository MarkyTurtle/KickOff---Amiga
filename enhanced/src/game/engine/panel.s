; panel.s - bottom panel: clock, score, messages, player number


sub_23f02:
	move.w	#$ffff,dat_2b9e4                    	; 23f02
	move.l	dat_28dda,d5                        	; 23f0a
	sub.l	match_clock,d5                      	; 23f10
	bpl.w	loc_23f1c                           	; 23f16
	moveq	#0,d5                               	; 23f1a

loc_23f1c:
	divu.w	#$32,d5                             	; 23f1c
	ext.l	d5                                  	; 23f20
	divu.w	#$3c,d5                             	; 23f22
	move.l	d5,d6                               	; 23f26
	move.w	d5,dat_2b9a8                        	; 23f28
	swap	d6                                  	; 23f2e
	move.w	d6,dat_2b9aa                        	; 23f30
	jsr	sub_23fdc                           	; 23f36
	move.w	dat_28dbe,dat_2b9a4                 	; 23f3c
	move.w	dat_28dc0,dat_2b9a6                 	; 23f46
	jsr	panel_score_left                    	; 23f50
	jsr	panel_score_right                   	; 23f56
	rts	                                    	; 23f5c

sub_23f5e:
	move.w	#$7b,dat_2b394                      	; 23f5e
	move.w	#$e,dat_2b396                       	; 23f66
	move.w	#$1001,dat_2b398                    	; 23f6e
	move.w	dat_2b9a8,d0                        	; 23f76
	jmp	print_number                        	; 23f7c

sub_23f82:
	move.w	#$8d,dat_2b394                      	; 23f82
	move.w	#$e,dat_2b396                       	; 23f8a
	move.w	#$2001,dat_2b398                    	; 23f92
	move.w	dat_2b9aa,d0                        	; 23f9a
	jmp	print_number                        	; 23fa0

sub_23fa6:
	moveq	#-1,d0                              	; 23fa6
	move.l	a4,-(a7)                            	; 23fa8

loc_23faa:
	addq.w	#$1,d0                              	; 23faa
	tst.b	(a4)+                               	; 23fac
	bne.s	loc_23faa                           	; 23fae
	movea.l	(a7)+,a4                            	; 23fb0
	lsr.w	#$1,d0                              	; 23fb2
	move.w	#$1a,d1                             	; 23fb4
	sub.w	d0,d1                               	; 23fb8
	mulu.w	#$6,d1                              	; 23fba
	move.w	d1,dat_2b394                        	; 23fbe
	move.w	#$e,dat_2b396                       	; 23fc4
	move.w	#$1,dat_2b398                       	; 23fcc
	jsr	print_string                        	; 23fd4
	rts	                                    	; 23fda

sub_23fdc:
	tst.w	dat_28d4c                           	; 23fdc
	bne.w	loc_23ffa                           	; 23fe2
	jsr	sub_23f5e(pc)                       	; 23fe6
	move.w	#$3a,d0                             	; 23fea
	jsr	sub_1de38                           	; 23fee
	jsr	sub_23f82(pc)                       	; 23ff4
	rts	                                    	; 23ff8

loc_23ffa:
	movea.w	#$1,a4                              	; 23ffa
	jsr	sub_1e068                           	; 23ffe
	jsr	sub_23fa6(pc)                       	; 24004
	rts	                                    	; 24008

sub_2400a:
	tst.b	dat_2b9b2                           	; 2400a
	bne.w	loc_2401c                           	; 24010
	jsr	sub_23fdc(pc)                       	; 24014
	bra.w	loc_24026                           	; 24018

loc_2401c:
	lea.l	dat_2b9b2,a4                        	; 2401c
	jsr	sub_23fa6(pc)                       	; 24022

loc_24026:
	jsr	panel_score_left                    	; 24026
	jsr	panel_score_right                   	; 2402c
	jsr	sub_24210                           	; 24032
	rts	                                    	; 24038

panel_update:
	tst.l	dat_2b9ac                           	; 2403a
	beq.w	loc_24086                           	; 24040
	tst.b	dat_2b9b2                           	; 24044
	bne.w	loc_24056                           	; 2404a
	jsr	sub_23fdc(pc)                       	; 2404e
	bra.w	loc_24060                           	; 24052

loc_24056:
	lea.l	dat_2b9b2,a4                        	; 24056
	jsr	sub_23fa6(pc)                       	; 2405c

loc_24060:
	movea.l	dat_2b9ac,a4                        	; 24060
	jsr	sub_23fa6(pc)                       	; 24066
	move.w	#$31,d1                             	; 2406a
	lea.l	dat_2b9b2,a2                        	; 2406e
	movea.l	dat_2b9ac,a4                        	; 24074

loc_2407a:
	move.b	(a4)+,(a2)+                         	; 2407a
	dbeq	d1,loc_2407a                        	; 2407c
	clr.l	dat_2b9ac                           	; 24080

loc_24086:
	tst.w	dat_2b9b0                           	; 24086
	ble.w	loc_240ba                           	; 2408c
	subi.w	#$1,dat_2b9b0                       	; 24090
	bgt.w	loc_2411a                           	; 24098
	tst.b	dat_2b9b2                           	; 2409c
	beq.w	loc_240ba                           	; 240a2
	jsr	sub_23fdc(pc)                       	; 240a6
	lea.l	dat_2b9b2,a4                        	; 240aa
	jsr	sub_23fa6(pc)                       	; 240b0
	clr.b	dat_2b9b2                           	; 240b4

loc_240ba:
	move.l	dat_28dda,d5                        	; 240ba
	sub.l	match_clock,d5                      	; 240c0
	bpl.w	loc_240cc                           	; 240c6
	moveq	#0,d5                               	; 240ca

loc_240cc:
	divu.w	#$32,d5                             	; 240cc
	cmp.w	dat_2b9e4,d5                        	; 240d0
	beq.w	loc_24166                           	; 240d6
	move.w	d5,dat_2b9e4                        	; 240da
	tst.w	dat_28d4c                           	; 240e0
	bne.w	loc_24166                           	; 240e6
	ext.l	d5                                  	; 240ea
	divu.w	#$3c,d5                             	; 240ec
	move.l	d5,d6                               	; 240f0
	cmp.w	dat_2b9a8,d5                        	; 240f2
	beq.w	loc_2410a                           	; 240f8
	jsr	sub_23f5e(pc)                       	; 240fc
	move.w	d5,dat_2b9a8                        	; 24100
	jsr	sub_23f5e(pc)                       	; 24106

loc_2410a:
	swap	d6                                  	; 2410a
	jsr	sub_23f82(pc)                       	; 2410c
	move.w	d6,dat_2b9aa                        	; 24110
	jsr	sub_23f82(pc)                       	; 24116

loc_2411a:
	move.w	dat_28dbe,d0                        	; 2411a
	cmp.w	dat_2b9a4,d0                        	; 24120
	beq.w	loc_24140                           	; 24126
	jsr	panel_score_left                    	; 2412a
	move.w	dat_28dbe,dat_2b9a4                 	; 24130
	jsr	panel_score_left                    	; 2413a

loc_24140:
	move.w	dat_28dc0,d0                        	; 24140
	cmp.w	dat_2b9a6,d0                        	; 24146
	beq.w	loc_24166                           	; 2414c
	jsr	panel_score_right                   	; 24150
	move.w	dat_28dc0,dat_2b9a6                 	; 24156
	jsr	panel_score_right                   	; 24160

loc_24166:
	rts	                                    	; 24166
	cmpi.w	#$1,dat_2b9b0                       	; 24168
	ble.s	loc_24166                           	; 24170
	subi.w	#$1,dat_2b9b0                       	; 24172
	rts	                                    	; 2417a

sub_2417c:
	ext.l	d0                                  	; 2417c
	divu.w	#$a,d0                              	; 2417e
	tst.w	d0                                  	; 24182
	beq.w	loc_24190                           	; 24184
	addi.w	#$30,d0                             	; 24188
	bra.w	loc_24194                           	; 2418c

loc_24190:
	move.w	#$20,d0                             	; 24190

loc_24194:
	jsr	sub_1de38                           	; 24194
	swap	d0                                  	; 2419a
	addi.w	#$30,d0                             	; 2419c
	jsr	sub_1de38                           	; 241a0
	rts	                                    	; 241a6

sub_241a8:
	ext.l	d0                                  	; 241a8
	divu.w	#$a,d0                              	; 241aa
	tst.w	d0                                  	; 241ae
	beq.w	loc_241be                           	; 241b0
	addi.w	#$30,d0                             	; 241b4
	jsr	sub_1de38                           	; 241b8

loc_241be:
	swap	d0                                  	; 241be
	addi.w	#$30,d0                             	; 241c0
	jsr	sub_1de38                           	; 241c4
	rts	                                    	; 241ca

panel_score_left:
	move.w	#$10a,dat_2b394                     	; 241cc
	move.w	#$e,dat_2b396                       	; 241d4
	move.w	#$a,dat_2b398                       	; 241dc
	move.w	dat_2b9a4,d0                        	; 241e4
	jmp	sub_2417c(pc)                       	; 241ea

panel_score_right:
	move.w	#$11a,dat_2b394                     	; 241ee
	move.w	#$e,dat_2b396                       	; 241f6
	move.w	#$c,dat_2b398                       	; 241fe
	move.w	dat_2b9a6,d0                        	; 24206
	jmp	sub_241a8(pc)                       	; 2420c

sub_24210:
	tst.l	dat_2b9a0                           	; 24210
	beq.w	loc_24266                           	; 24216
	movea.l	dat_2b9a0,a2                        	; 2421a
	move.w	$14(a2),d0                          	; 24220
	addq.w	#$1,d0                              	; 24224
	move.w	#$d,dat_2b396                       	; 24226
	movea.l	team_b,a3                           	; 2422e
	cmpa.l	a3,a2                               	; 24234
	blt.w	loc_24252                           	; 24236
	move.w	#$2b,dat_2b394                      	; 2423a
	move.w	#$100c,dat_2b398                    	; 24242
	jsr	sub_241a8(pc)                       	; 2424a
	bra.w	loc_24266                           	; 2424e

loc_24252:
	move.w	#$18,dat_2b394                      	; 24252
	move.w	#$100a,dat_2b398                    	; 2425a
	jsr	sub_2417c(pc)                       	; 24262

loc_24266:
	rts	                                    	; 24266

panel_player_number:
	tst.l	dat_28dee                           	; 24268
	beq.w	loc_242d8                           	; 2426e
	movea.l	dat_28dee,a2                        	; 24272
	cmpa.l	dat_2b9a0,a2                        	; 24278
	beq.w	loc_242d8                           	; 2427e
	jsr	sub_24210(pc)                       	; 24282
	movea.l	dat_28dee,a2                        	; 24286
	move.l	a2,dat_2b9a0                        	; 2428c
	move.w	$14(a2),d0                          	; 24292
	addq.w	#$1,d0                              	; 24296
	move.w	#$d,dat_2b396                       	; 24298
	movea.l	team_b,a3                           	; 242a0
	cmpa.l	a3,a2                               	; 242a6
	blt.w	loc_242c4                           	; 242a8
	move.w	#$2b,dat_2b394                      	; 242ac
	move.w	#$100c,dat_2b398                    	; 242b4
	jsr	sub_241a8(pc)                       	; 242bc
	bra.w	loc_242d8                           	; 242c0

loc_242c4:
	move.w	#$18,dat_2b394                      	; 242c4
	move.w	#$100a,dat_2b398                    	; 242cc
	jsr	sub_2417c(pc)                       	; 242d4

loc_242d8:
	rts	                                    	; 242d8
	dc.w	$0000                               	; 242da
