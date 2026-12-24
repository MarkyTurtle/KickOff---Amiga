; league.s - league competition: tables, fixtures, results, load and save


loc_1c660:
	move.l	#$ff88ee8f,d0                       	; 1c660
	jmp	fatal_exit                          	; 1c666
	dc.w	$203c,$ffff,$0001                   	; 1c66c
	jmp	fatal_exit                          	; 1c672

sub_1c678:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1c678
	moveq	#-1,d0                              	; 1c67c
	move.l	a4,-(a7)                            	; 1c67e

loc_1c680:
	addq.w	#$1,d0                              	; 1c680
	tst.b	(a4)+                               	; 1c682
	bne.s	loc_1c680                           	; 1c684
	movea.l	(a7)+,a4                            	; 1c686
	lsr.w	#$1,d0                              	; 1c688
	move.w	#$1a,d1                             	; 1c68a
	sub.w	d0,d1                               	; 1c68e
	mulu.w	#$6,d1                              	; 1c690
	move.w	d1,dat_2b394                        	; 1c694
	jsr	print_string                        	; 1c69a
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1c6a0
	rts	                                    	; 1c6a4

sub_1c6a6:
	jsr	sub_1c6cc                           	; 1c6a6
	lea.l	dat_2b060,a3                        	; 1c6ac
	move.w	#$7,d7                              	; 1c6b2

loc_1c6b6:
	clr.w	0(a3)                               	; 1c6b6
	adda.l	#$10,a3                             	; 1c6ba
	dbra	d7,loc_1c6b6                        	; 1c6c0
	jsr	sub_1ce72                           	; 1c6c4
	rts	                                    	; 1c6ca

sub_1c6cc:
	lea.l	dat_27d2e,a3                        	; 1c6cc
	move.w	dat_2b3a2,d7                        	; 1c6d2
	lsl.w	#$2,d7                              	; 1c6d8
	movea.l	(a3,d7.w),a3                        	; 1c6da
	lea.l	dat_2b0e0,a2                        	; 1c6de
	move.w	#$0,d7                              	; 1c6e4

loc_1c6e8:
	move.w	d7,d6                               	; 1c6e8
	lsl.w	#$4,d6                              	; 1c6ea

loc_1c6ec:
	move.b	(a3)+,(a2,d6.w)                     	; 1c6ec
	beq.w	loc_1c6f8                           	; 1c6f0
	addq.w	#$1,d6                              	; 1c6f4
	bra.s	loc_1c6ec                           	; 1c6f6

loc_1c6f8:
	addq.w	#$1,d7                              	; 1c6f8
	cmpi.w	#$8,d7                              	; 1c6fa
	bne.s	loc_1c6e8                           	; 1c6fe
	rts	                                    	; 1c700

sub_1c702:
	lea.l	dat_2b060,a3                        	; 1c702
	move.w	d7,d6                               	; 1c708
	mulu.w	#$10,d6                             	; 1c70a
	adda.l	d6,a3                               	; 1c70e
	lea.l	dat_2b0e0,a4                        	; 1c710
	move.w	$c(a3),d1                           	; 1c716
	mulu.w	#$10,d1                             	; 1c71a
	addi.w	#$58,d1                             	; 1c71e
	move.w	d1,dat_2b396                        	; 1c722
	move.w	#$20,dat_2b394                      	; 1c728
	move.w	#$56,dat_2b398                      	; 1c730
	move.w	d7,d0                               	; 1c738
	mulu.w	#$10,d0                             	; 1c73a
	adda.l	d0,a4                               	; 1c73e
	jsr	print_string                        	; 1c740
	rts	                                    	; 1c746

sub_1c748:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1c748
	jsr	sub_1c702(pc)                       	; 1c74c
	lea.l	dat_27c32,a2                        	; 1c750
	lea.l	dat_2b060,a3                        	; 1c756
	move.w	d7,d6                               	; 1c75c
	mulu.w	#$10,d6                             	; 1c75e
	adda.l	d6,a3                               	; 1c762
	lea.l	dat_27d1e,a4                        	; 1c764
	move.w	d7,d5                               	; 1c76a
	lsl.w	#$1,d5                              	; 1c76c
	move.w	$c(a3),d4                           	; 1c76e
	lsl.w	#$1,d4                              	; 1c772
	lea.l	dat_2af3e,a5                        	; 1c774
	move.w	(a4,d5.w),(a5,d4.w)                 	; 1c77a
	move.w	(a2)+,dat_2b394                     	; 1c780
	addi.w	#$2,dat_2b394                       	; 1c786
	move.w	(a3)+,d0                            	; 1c78e
	cmpi.w	#$3,d0                              	; 1c790
	beq.w	loc_1c7a8                           	; 1c794
	cmpi.w	#$0,d0                              	; 1c798
	beq.w	loc_1c7b0                           	; 1c79c
	addi.w	#$30,d0                             	; 1c7a0
	bra.w	loc_1c7b4                           	; 1c7a4

loc_1c7a8:
	move.w	#$4a,d0                             	; 1c7a8
	bra.w	loc_1c7b4                           	; 1c7ac

loc_1c7b0:
	move.w	#$43,d0                             	; 1c7b0

loc_1c7b4:
	jsr	sub_1de38                           	; 1c7b4
	move.w	#$4,d6                              	; 1c7ba

loc_1c7be:
	move.w	(a2)+,dat_2b394                     	; 1c7be
	subi.w	#$18,dat_2b394                      	; 1c7c4
	move.w	(a3)+,d0                            	; 1c7cc
	jsr	print_number                        	; 1c7ce
	dbra	d6,loc_1c7be                        	; 1c7d4
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1c7d8
	rts	                                    	; 1c7dc

sub_1c7de:
	tst.w	dat_2b048                           	; 1c7de
	bne.w	sub_1c7ea                           	; 1c7e4
	rts	                                    	; 1c7e8

sub_1c7ea:
	move.w	#$2a,d0                             	; 1c7ea
	jsr	sub_1de38                           	; 1c7ee
	subi.w	#$6,dat_2b394                       	; 1c7f4
	rts	                                    	; 1c7fc

sub_1c7fe:
	jsr	sub_1c702(pc)                       	; 1c7fe
	jsr	sub_1c7de(pc)                       	; 1c802
	lea.l	dat_2b0e0,a4                        	; 1c806
	move.w	d7,d0                               	; 1c80c
	mulu.w	#$10,d0                             	; 1c80e
	adda.l	d0,a4                               	; 1c812
	move.w	#$ffff,d1                           	; 1c814

loc_1c818:
	addq.w	#$1,d1                              	; 1c818
	tst.b	(a4)+                               	; 1c81a
	bne.s	loc_1c818                           	; 1c81c
	tst.w	d1                                  	; 1c81e
	ble.w	loc_1c828                           	; 1c820
	subq.l	#$2,a4                              	; 1c824
	clr.b	(a4)                                	; 1c826

loc_1c828:
	jsr	sub_1c702(pc)                       	; 1c828
	jsr	sub_1c7de(pc)                       	; 1c82c
	rts	                                    	; 1c830

sub_1c832:
	jsr	sub_1c702(pc)                       	; 1c832
	jsr	sub_1c7de(pc)                       	; 1c836
	lea.l	dat_2b0e0,a4                        	; 1c83a
	move.w	d7,d0                               	; 1c840
	mulu.w	#$10,d0                             	; 1c842
	adda.l	d0,a4                               	; 1c846
	move.w	#$ffff,d1                           	; 1c848

loc_1c84c:
	addq.w	#$1,d1                              	; 1c84c
	tst.b	(a4)+                               	; 1c84e
	bne.s	loc_1c84c                           	; 1c850
	cmpi.w	#$f,d1                              	; 1c852
	bge.w	loc_1c85e                           	; 1c856
	clr.b	(a4)                                	; 1c85a
	move.b	d2,-(a4)                            	; 1c85c

loc_1c85e:
	jsr	sub_1c702(pc)                       	; 1c85e
	jsr	sub_1c7de(pc)                       	; 1c862
	rts	                                    	; 1c866

sub_1c868:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1c868
	jsr	sub_1b926                           	; 1c86c
	lea.l	dat_2b060,a3                        	; 1c872
	move.w	#$0,d6                              	; 1c878

loc_1c87c:
	cmp.w	$c(a3),d7                           	; 1c87c
	beq.w	loc_1c88e                           	; 1c880
	addq.w	#$1,d6                              	; 1c884
	adda.l	#$10,a3                             	; 1c886
	bra.s	loc_1c87c                           	; 1c88c

loc_1c88e:
	move.w	d6,d7                               	; 1c88e
	jsr	sub_1c702(pc)                       	; 1c890
	jsr	sub_1c702(pc)                       	; 1c894
	move.w	#$1,dat_2b04a                       	; 1c898
	move.w	#$1,dat_2b048                       	; 1c8a0
	jsr	sub_1c7ea(pc)                       	; 1c8a8
	move.w	#$19,d6                             	; 1c8ac

loc_1c8b0:
	subi.w	#$1,d6                              	; 1c8b0
	bpl.w	loc_1c8c8                           	; 1c8b4
	jsr	sub_1c7ea(pc)                       	; 1c8b8
	eori.w	#$1,dat_2b048                       	; 1c8bc
	move.w	#$19,d6                             	; 1c8c4

loc_1c8c8:
	jsr	wait_vblank                         	; 1c8c8
	jsr	joystick_read                       	; 1c8ce
	lea.l	dat_2b894,a3                        	; 1c8d4
	tst.w	$2(a3)                              	; 1c8da
	bpl.w	loc_1c8f0                           	; 1c8de
	tst.w	dat_2b04a                           	; 1c8e2
	beq.w	loc_1c9b6                           	; 1c8e8
	bra.w	loc_1c8f6                           	; 1c8ec

loc_1c8f0:
	clr.w	dat_2b04a                           	; 1c8f0

loc_1c8f6:
	jsr	key_poll                            	; 1c8f6
	tst.w	d0                                  	; 1c8fc
	bmi.s	loc_1c8b0                           	; 1c8fe
	jsr	key_to_ascii                        	; 1c900
	cmpi.w	#$80,d0                             	; 1c906
	bne.w	loc_1c958                           	; 1c90a
	move.w	dat_2b394,-(a7)                     	; 1c90e
	move.w	dat_2b396,-(a7)                     	; 1c914
	jsr	sub_1c748(pc)                       	; 1c91a
	lea.l	dat_2b060,a4                        	; 1c91e
	move.w	d7,d0                               	; 1c924
	mulu.w	#$10,d0                             	; 1c926
	adda.l	d0,a4                               	; 1c92a
	tst.w	0(a4)                               	; 1c92c
	beq.w	loc_1c93e                           	; 1c930
	move.w	#$0,0(a4)                           	; 1c934
	bra.w	loc_1c944                           	; 1c93a

loc_1c93e:
	move.w	#$3,0(a4)                           	; 1c93e

loc_1c944:
	jsr	sub_1c748(pc)                       	; 1c944
	move.w	(a7)+,dat_2b396                     	; 1c948
	move.w	(a7)+,dat_2b394                     	; 1c94e
	bra.w	loc_1c8b0                           	; 1c954

loc_1c958:
	cmpi.w	#$2d,d0                             	; 1c958
	beq.w	loc_1c9ac                           	; 1c95c
	cmpi.w	#$20,d0                             	; 1c960
	beq.w	loc_1c9ac                           	; 1c964
	cmpi.w	#$30,d0                             	; 1c968
	blt.w	loc_1c978                           	; 1c96c
	cmpi.w	#$39,d0                             	; 1c970
	ble.w	loc_1c9ac                           	; 1c974

loc_1c978:
	cmpi.w	#$d,d0                              	; 1c978
	beq.w	loc_1c9b6                           	; 1c97c
	cmpi.w	#$7f,d0                             	; 1c980
	beq.w	loc_1c990                           	; 1c984
	cmpi.w	#$8,d0                              	; 1c988
	bne.w	loc_1c998                           	; 1c98c

loc_1c990:
	jsr	sub_1c7fe(pc)                       	; 1c990
	bra.w	loc_1c8b0                           	; 1c994

loc_1c998:
	andi.w	#$5f,d0                             	; 1c998
	cmpi.w	#$41,d0                             	; 1c99c
	blt.w	loc_1c8b0                           	; 1c9a0
	cmpi.w	#$5a,d0                             	; 1c9a4
	bgt.w	loc_1c8b0                           	; 1c9a8

loc_1c9ac:
	move.w	d0,d2                               	; 1c9ac
	jsr	sub_1c832(pc)                       	; 1c9ae
	bra.w	loc_1c8b0                           	; 1c9b2

loc_1c9b6:
	jsr	sub_1c7de(pc)                       	; 1c9b6
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1c9ba
	rts	                                    	; 1c9be

sub_1c9c0:
	move.w	#$7,d7                              	; 1c9c0

loc_1c9c4:
	jsr	sub_1c748(pc)                       	; 1c9c4
	dbra	d7,loc_1c9c4                        	; 1c9c8
	rts	                                    	; 1c9cc

sub_1c9ce:
	move.w	#$0,d7                              	; 1c9ce

loc_1c9d2:
	move.w	d7,d5                               	; 1c9d2
	mulu.w	#$10,d5                             	; 1c9d4
	lea.l	dat_2b060,a2                        	; 1c9d8
	adda.l	d5,a2                               	; 1c9de
	adda.l	#$2,a2                              	; 1c9e0
	move.w	#$4,d6                              	; 1c9e6

loc_1c9ea:
	clr.w	(a2)+                               	; 1c9ea
	dbra	d6,loc_1c9ea                        	; 1c9ec
	move.w	d7,(a2)+                            	; 1c9f0
	addq.w	#$1,d7                              	; 1c9f2
	cmpi.w	#$8,d7                              	; 1c9f4
	bne.s	loc_1c9d2                           	; 1c9f8
	lea.l	dat_2b060,a2                        	; 1c9fa
	move.w	#$c8,d7                             	; 1ca00

loc_1ca04:
	jsr	random                              	; 1ca04
	move.w	rnd_seed,d0                         	; 1ca0a
	andi.l	#$ffff,d0                           	; 1ca10
	divu.w	#$8,d0                              	; 1ca16
	swap	d0                                  	; 1ca1a
	jsr	random                              	; 1ca1c
	move.w	rnd_seed,d1                         	; 1ca22
	andi.l	#$ffff,d1                           	; 1ca28
	divu.w	#$8,d1                              	; 1ca2e
	swap	d1                                  	; 1ca32
	mulu.w	#$10,d0                             	; 1ca34
	mulu.w	#$10,d1                             	; 1ca38
	move.w	$c(a2,d0.w),d2                      	; 1ca3c
	move.w	$c(a2,d1.w),$c(a2,d0.w)             	; 1ca40
	move.w	d2,$c(a2,d1.w)                      	; 1ca46
	move.w	d2,$e(a2,d1.w)                      	; 1ca4a
	move.w	$c(a2,d0.w),$e(a2,d0.w)             	; 1ca4e
	dbra	d7,loc_1ca04                        	; 1ca54
	clr.w	dat_2b160                           	; 1ca58

loc_1ca5e:
	lea.l	dat_27b85,a2                        	; 1ca5e
	jsr	sub_1bcfe                           	; 1ca64
	lea.l	dat_27aa8,a3                        	; 1ca6a
	move.w	#$e,d0                              	; 1ca70
	mulu.w	dat_2b3a2,d0                        	; 1ca74
	beq.w	loc_1ca9a                           	; 1ca7a
	subi.l	#$e,d0                              	; 1ca7e
	adda.l	d0,a3                               	; 1ca84
	move.w	#$0,d0                              	; 1ca86
	move.w	#$23,d1                             	; 1ca8a
	move.l	#$1e00,d3                           	; 1ca8e
	jsr	sub_1ba24                           	; 1ca94

loc_1ca9a:
	jsr	sub_1c9c0(pc)                       	; 1ca9a

loc_1ca9e:
	lea.l	dat_27ae0,a3                        	; 1ca9e
	move.w	#$b,d0                              	; 1caa4
	mulu.w	dat_2b3a2,d0                        	; 1caa8
	adda.l	d0,a3                               	; 1caae
	move.w	#$0,d0                              	; 1cab0
	move.w	#$d6,d1                             	; 1cab4
	move.l	#$dc0,d3                            	; 1cab8
	jsr	sub_1ba24                           	; 1cabe
	jsr	sub_1bc88                           	; 1cac4
	lea.l	dat_27b90,a2                        	; 1caca
	jsr	sub_1ba56                           	; 1cad0
	cmpi.w	#$2,d6                              	; 1cad6
	beq.w	loc_1cc7c                           	; 1cada
	cmpi.w	#$1,d6                              	; 1cade
	bne.w	loc_1caf0                           	; 1cae2
	jsr	sub_1d3dc                           	; 1cae6
	bra.w	loc_1ca5e                           	; 1caec

loc_1caf0:
	jsr	sub_1d5ba                           	; 1caf0
	bra.s	loc_1ca9e                           	; 1caf6

sub_1caf8:
	lea.l	dat_2b060,a3                        	; 1caf8
	move.w	#$7,d2                              	; 1cafe

loc_1cb02:
	move.w	d2,d3                               	; 1cb02
	mulu.w	#$10,d3                             	; 1cb04
	cmp.w	$e(a3,d3.w),d1                      	; 1cb08
	dbeq	d2,loc_1cb02                        	; 1cb0c
	rts	                                    	; 1cb10

sub_1cb12:
	lea.l	dat_2b060,a3                        	; 1cb12
	mulu.w	#$10,d1                             	; 1cb18
	adda.l	d1,a3                               	; 1cb1c
	move.w	$c(a3),d1                           	; 1cb1e
	mulu.w	#$10,d1                             	; 1cb22
	addi.w	#$55,d1                             	; 1cb26
	move.w	#$15,d0                             	; 1cb2a
	move.w	#$7,d2                              	; 1cb2e
	move.w	#$96,d3                             	; 1cb32
	move.w	#$d,d4                              	; 1cb36
	jsr	sub_1e170                           	; 1cb3a
	rts	                                    	; 1cb40

sub_1cb42:
	move.w	#$7,d7                              	; 1cb42

loc_1cb46:
	move.w	#$7,d6                              	; 1cb46
	clr.w	d5                                  	; 1cb4a

loc_1cb4c:
	lea.l	dat_2b060,a3                        	; 1cb4c
	move.w	d6,d0                               	; 1cb52
	mulu.w	#$10,d0                             	; 1cb54
	movea.l	a3,a4                               	; 1cb58
	adda.l	d0,a3                               	; 1cb5a
	move.w	d7,d0                               	; 1cb5c
	mulu.w	#$10,d0                             	; 1cb5e
	adda.l	d0,a4                               	; 1cb62
	cmp.w	d6,d7                               	; 1cb64
	beq.w	loc_1cbc4                           	; 1cb66
	move.w	$a(a4),d0                           	; 1cb6a
	cmp.w	$a(a3),d0                           	; 1cb6e
	bgt.w	loc_1cbc4                           	; 1cb72
	blt.w	loc_1cbc0                           	; 1cb76
	move.w	$2(a4),d0                           	; 1cb7a
	cmp.w	$2(a3),d0                           	; 1cb7e
	bgt.w	loc_1cbc4                           	; 1cb82
	blt.w	loc_1cbc0                           	; 1cb86
	move.w	$4(a4),d0                           	; 1cb8a
	cmp.w	$4(a3),d0                           	; 1cb8e
	bgt.w	loc_1cbc4                           	; 1cb92
	blt.w	loc_1cbc0                           	; 1cb96
	move.w	$8(a4),d0                           	; 1cb9a
	cmp.w	$8(a3),d0                           	; 1cb9e
	blt.w	loc_1cbc4                           	; 1cba2
	bgt.w	loc_1cbc0                           	; 1cba6
	move.w	$e(a4),d0                           	; 1cbaa
	cmp.w	$e(a3),d0                           	; 1cbae
	blt.w	loc_1cbc4                           	; 1cbb2
	bgt.w	loc_1cbc0                           	; 1cbb6
	jmp	loc_1b92c                           	; 1cbba

loc_1cbc0:
	addi.w	#$1,d5                              	; 1cbc0

loc_1cbc4:
	dbra	d6,loc_1cb4c                        	; 1cbc4
	move.w	d5,$c(a4)                           	; 1cbc8
	dbra	d7,loc_1cb46                        	; 1cbcc
	rts	                                    	; 1cbd0

sub_1cbd2:
	clr.l	$8a(a6)                             	; 1cbd2
	clr.l	$8e(a6)                             	; 1cbd6
	lea.l	dat_2b060,a3                        	; 1cbda
	move.w	#$7,d0                              	; 1cbe0

loc_1cbe4:
	tst.w	0(a3)                               	; 1cbe4
	beq.w	loc_1cbf2                           	; 1cbe8
	move.w	#$3,0(a3)                           	; 1cbec

loc_1cbf2:
	adda.l	#$10,a3                             	; 1cbf2
	dbra	d0,loc_1cbe4                        	; 1cbf8
	lea.l	dat_2b060,a3                        	; 1cbfc
	movea.l	a3,a4                               	; 1cc02
	move.w	dat_2b04e,d0                        	; 1cc04
	mulu.w	#$10,d0                             	; 1cc0a
	adda.l	d0,a3                               	; 1cc0e
	move.w	dat_2b050,d0                        	; 1cc10
	mulu.w	#$10,d0                             	; 1cc16
	adda.l	d0,a4                               	; 1cc1a
	tst.w	0(a3)                               	; 1cc1c
	beq.w	loc_1cc5c                           	; 1cc20
	lea.l	dat_2b894,a2                        	; 1cc24
	move.l	a2,$8a(a6)                          	; 1cc2a
	move.w	dat_2b04e,d7                        	; 1cc2e
	move.w	#$1,0(a3)                           	; 1cc34
	tst.w	0(a4)                               	; 1cc3a
	beq.w	loc_1cc7a                           	; 1cc3e
	lea.l	dat_2b890,a2                        	; 1cc42
	move.l	a2,$8e(a6)                          	; 1cc48
	move.w	dat_2b050,d7                        	; 1cc4c
	move.w	#$2,0(a4)                           	; 1cc52
	bra.w	loc_1cc7a                           	; 1cc58

loc_1cc5c:
	tst.w	0(a4)                               	; 1cc5c
	beq.w	loc_1cc7a                           	; 1cc60
	lea.l	dat_2b894,a2                        	; 1cc64
	move.l	a2,$8e(a6)                          	; 1cc6a
	move.w	dat_2b050,d7                        	; 1cc6e
	move.w	#$1,0(a4)                           	; 1cc74

loc_1cc7a:
	rts	                                    	; 1cc7a

loc_1cc7c:
	lea.l	dat_27b85,a2                        	; 1cc7c
	jsr	sub_1bcfe                           	; 1cc82
	lea.l	dat_27b4e,a3                        	; 1cc88
	move.w	#$b,d0                              	; 1cc8e
	mulu.w	dat_2b3a2,d0                        	; 1cc92
	adda.l	d0,a3                               	; 1cc98
	move.w	#$0,d0                              	; 1cc9a
	move.w	#$d6,d1                             	; 1cc9e
	move.l	#$dc0,d3                            	; 1cca2
	jsr	sub_1ba24                           	; 1cca8
	move.w	dat_2b160,d0                        	; 1ccae
	lea.l	dat_27c3e,a2                        	; 1ccb4
	lsl.w	#$2,d0                              	; 1ccba
	move.w	(a2,d0.w),d1                        	; 1ccbc
	jsr	sub_1caf8(pc)                       	; 1ccc0
	move.w	d2,dat_2b04e                        	; 1ccc4
	move.w	$2(a2,d0.w),d1                      	; 1ccca
	jsr	sub_1caf8(pc)                       	; 1ccce
	move.w	d2,dat_2b050                        	; 1ccd2
	jsr	sub_1cbd2(pc)                       	; 1ccd8
	jsr	sub_1c9c0(pc)                       	; 1ccdc
	jsr	sub_1bc88                           	; 1cce0
	move.w	dat_2b04e,d1                        	; 1cce6
	jsr	sub_1cb12(pc)                       	; 1ccec
	move.w	dat_2b050,d1                        	; 1ccf0
	jsr	sub_1cb12(pc)                       	; 1ccf6
	lea.l	dat_27c10,a2                        	; 1ccfa
	jsr	sub_1ba56                           	; 1cd00
	cmpi.w	#$2,d6                              	; 1cd06
	beq.w	loc_1ce70                           	; 1cd0a
	cmpi.w	#$1,d6                              	; 1cd0e
	bne.w	loc_1cd24                           	; 1cd12
	jsr	sub_1d472                           	; 1cd16
	tst.w	d0                                  	; 1cd1c
	bmi.w	loc_1cc7c                           	; 1cd1e
	rts	                                    	; 1cd22

loc_1cd24:
	lea.l	dat_27d1e,a2                        	; 1cd24
	move.w	dat_2b04e,d0                        	; 1cd2a
	lsl.w	#$1,d0                              	; 1cd30
	move.w	(a2,d0.w),$96(a6)                   	; 1cd32
	move.w	dat_2b050,d0                        	; 1cd38
	lsl.w	#$1,d0                              	; 1cd3e
	move.w	(a2,d0.w),$98(a6)                   	; 1cd40
	jsr	match_random_wind                   	; 1cd46
	movea.l	$16(a6),a5                          	; 1cd4c
	move.w	dat_2b04e,d0                        	; 1cd50
	jsr	team_make_stats                     	; 1cd56
	movea.l	$4e(a6),a5                          	; 1cd5c
	move.w	dat_2b050,d0                        	; 1cd60
	jsr	team_make_stats                     	; 1cd66
	lea.l	dat_2b0e0,a3                        	; 1cd6c
	move.w	dat_2b04e,d0                        	; 1cd72
	mulu.w	#$10,d0                             	; 1cd78
	adda.l	d0,a3                               	; 1cd7c
	move.l	a3,dat_2af2c                        	; 1cd7e
	lea.l	dat_2b0e0,a3                        	; 1cd84
	move.w	dat_2b050,d0                        	; 1cd8a
	mulu.w	#$10,d0                             	; 1cd90
	adda.l	d0,a3                               	; 1cd94
	move.l	a3,dat_2af30                        	; 1cd96
	move.w	#$1,dat_2b380                       	; 1cd9c
	jsr	sub_1c3a8                           	; 1cda4
	move.w	dat_2b04e,d0                        	; 1cdaa
	mulu.w	#$10,d0                             	; 1cdb0
	lea.l	dat_2b060,a3                        	; 1cdb4
	adda.l	d0,a3                               	; 1cdba
	move.w	dat_2b050,d0                        	; 1cdbc
	mulu.w	#$10,d0                             	; 1cdc2
	lea.l	dat_2b060,a4                        	; 1cdc6
	adda.l	d0,a4                               	; 1cdcc
	addi.w	#$1,$2(a3)                          	; 1cdce
	addi.w	#$1,$2(a4)                          	; 1cdd4
	move.w	$86(a6),d0                          	; 1cdda
	cmp.w	$88(a6),d0                          	; 1cdde
	beq.w	loc_1ce16                           	; 1cde2
	blt.w	loc_1ce00                           	; 1cde6
	addi.w	#$1,$4(a3)                          	; 1cdea
	addi.w	#$1,$8(a4)                          	; 1cdf0
	addi.w	#$3,$a(a3)                          	; 1cdf6
	bra.w	loc_1ce2e                           	; 1cdfc

loc_1ce00:
	addi.w	#$1,$4(a4)                          	; 1ce00
	addi.w	#$1,$8(a3)                          	; 1ce06
	addi.w	#$3,$a(a4)                          	; 1ce0c
	bra.w	loc_1ce2e                           	; 1ce12

loc_1ce16:
	addi.w	#$1,$6(a3)                          	; 1ce16
	addi.w	#$1,$6(a4)                          	; 1ce1c
	addi.w	#$1,$a(a3)                          	; 1ce22
	addi.w	#$1,$a(a4)                          	; 1ce28

loc_1ce2e:
	jsr	sub_1cb42(pc)                       	; 1ce2e
	addi.w	#$1,dat_2b160                       	; 1ce32
	move.w	dat_2b160,d0                        	; 1ce3a
	andi.w	#$3,d0                              	; 1ce40
	bne.w	loc_1ce48                           	; 1ce44

loc_1ce48:
	cmpi.w	#$38,dat_2b160                      	; 1ce48
	blt.w	loc_1cc7c                           	; 1ce50
	lea.l	dat_27b85,a2                        	; 1ce54
	jsr	sub_1bcfe                           	; 1ce5a
	jsr	sub_1c9c0(pc)                       	; 1ce60
	jsr	sub_1bc88                           	; 1ce64
	jsr	key_wait                            	; 1ce6a

loc_1ce70:
	rts	                                    	; 1ce70

; buffers for league files: the menu picture's scratch memory, past the picture
sub_1ce72:
	movea.l	dat_2b4e4,a0
	adda.l	#$a000,a0
	move.l	a0,dat_2b052
	adda.l	#$200,a0
	move.l	a0,dat_2b056
	rts

; A league is an AmigaDOS file, NAME.LGE: $FADEBADE, name (16 bytes), league (258 bytes), as the original wrote to
; raw sectors. On the game's own disk they go in the drawer LEAGUES, on any other disk in the root
LEAGUE_FILE	equ	4+16+258

; checks the disk in the drive, and chooses the drawer for it. Error in D0, with the flags set for it
league_drawer:
	movem.l	d1/a0-a1,-(a7)
	movea.l	dat_2b052,a0
	jsr	check_disk
	bne.s	.done
	jsr	program_disk
	seq	on_program_disk
	lea	root_drawer,a0
	bne.s	.copy
	lea	leagues_drawer,a0
.copy:
	lea	league_path,a1
.next:
	move.b	(a0)+,(a1)+
	bne.s	.next
	subq.l	#1,a1
	move.l	a1,league_path_end
	moveq	#0,d0
.done:
	movem.l	(a7)+,d1/a0-a1
	tst.l	d0
	rts

; A4 = name. Returns A0 = path of its file
league_file:
	movem.l	a1/a4,-(a7)
	movea.l	league_path_end,a1
	cmpi.b	#'/',-1(a1)
	beq.s	.name
	cmpi.b	#':',-1(a1)
	beq.s	.name
	move.b	#'/',(a1)+
.name:
	move.b	(a4)+,(a1)+
	bne.s	.name
	subq.l	#1,a1
	lea	league_suffix,a0
.suffix:
	move.b	(a0)+,(a1)+
	bne.s	.suffix
	lea	league_path,a0
	movem.l	(a7)+,a1/a4
	rts

on_program_disk:
	dc.b	0
root_drawer:
	dc.b	'DF0:',0
leagues_drawer:
	dc.b	'DF0:LEAGUES',0
league_suffix:
	dc.b	'.LGE',0
league_path:
	dcb.b	40,0
	even
league_path_end:
	dc.l	0

; lists the leagues on the disk, at most 20. Their number goes in D7 and dat_2b04c. D0 = error
sub_1cfc0:
	moveq	#0,d6
	moveq	#0,d7
	jsr	league_drawer(pc)
	bne.w	.done
	lea	league_path,a0
	movea.l	dat_2b056,a1
	moveq	#DOS_DIRECTORY,d0
	jsr	dos_call
	jsr	dos_motor_off
	tst.l	dos_error
	bne.w	.done
	movea.l	dat_2b056,a2			; 32 bytes each: type, length of name, name
	lea.l	dat_2b18e,a3
	move.l	dos_length,d5
	bra.s	.next
.entry:
	tst.b	(a2)				; 2 = drawer, -3 = file
	bpl.s	.skip
	moveq	#0,d0
	move.b	1(a2),d0
	subq.w	#4,d0				; without .LGE
	ble.s	.skip
	cmpi.w	#15,d0				; longer than the game can type
	bgt.s	.skip
	lea	2(a2,d0.w),a0
	lea	league_suffix,a1
	moveq	#3,d1
.suffix:
	move.b	(a0)+,d2
	move.b	(a1)+,d3
	eor.b	d2,d3
	andi.b	#$df,d3
	bne.s	.skip
	dbra	d1,.suffix
	lea	2(a2),a0
	movea.l	a3,a1
	subq.w	#1,d0
.name:
	move.b	(a0)+,(a1)+
	dbra	d0,.name
	clr.b	(a1)
	move.w	#$f,dat_2b398
	jsr	sub_1d060
	lea	16(a3),a3
	addq.l	#1,d6
	addq.w	#1,d7
	cmpi.w	#$14,d7
	beq.s	.listed
.skip:
	lea	32(a2),a2
.next:
	subq.l	#1,d5
	bpl.s	.entry
.listed:
	moveq	#0,d0
.done:
	move.w	d7,dat_2b04c
	tst.l	d0
	rts

sub_1d014:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1d014
	move.w	#$f,d2                              	; 1d018

loc_1d01c:
	move.b	(a4)+,d0                            	; 1d01c
	cmp.b	(a3)+,d0                            	; 1d01e
	bne.w	loc_1d032                           	; 1d020
	tst.w	d0                                  	; 1d024
	beq.w	loc_1d032                           	; 1d026
	dbra	d2,loc_1d01c                        	; 1d02a
	move.w	#$0,d0                              	; 1d02e

loc_1d032:
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1d032
	rts	                                    	; 1d036

sub_1d038:
	move.w	#$0,d0                              	; 1d038
	lea.l	dat_2b18e,a3                        	; 1d03c

loc_1d042:
	jsr	sub_1d014(pc)                       	; 1d042
	beq.w	loc_1d05e                           	; 1d046
	addq.w	#$1,d0                              	; 1d04a
	adda.l	#$10,a3                             	; 1d04c
	cmp.w	dat_2b04c,d0                        	; 1d052
	blt.s	loc_1d042                           	; 1d058
	move.w	#$ffff,d0                           	; 1d05a

loc_1d05e:
	rts	                                    	; 1d05e

sub_1d060:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1d060
	move.w	d6,d5                               	; 1d064
	mulu.w	#$a,d5                              	; 1d066
	addi.w	#$1e,d5                             	; 1d06a
	move.w	#$5,dat_2b394                       	; 1d06e
	move.w	d5,dat_2b396                        	; 1d076
	move.w	d6,d5                               	; 1d07c
	mulu.w	#$10,d5                             	; 1d07e
	lea.l	dat_2b18e,a4                        	; 1d082
	adda.l	d5,a4                               	; 1d088
	jsr	print_string                        	; 1d08a
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1d090
	rts	                                    	; 1d094

sub_1d096:
	lea.l	dat_28d10,a4                        	; 1d096
	move.w	#$b4,dat_2b394                      	; 1d09c
	move.w	#$3c,dat_2b396                      	; 1d0a4
	lea.l	dat_28d10,a4                        	; 1d0ac
	jsr	print_string                        	; 1d0b2
	rts	                                    	; 1d0b8

sub_1d0ba:
	move.w	#$ffff,dat_2b05e                    	; 1d0ba
	move.w	#$e,dat_2b398                       	; 1d0c2
	move.w	#$b4,dat_2b394                      	; 1d0ca
	move.w	#$3e,dat_2b396                      	; 1d0d2
	lea.l	loc_1d0ea,a4                        	; 1d0da
	jsr	print_string                        	; 1d0e0
	bra.w	loc_1d0fa                           	; 1d0e6

loc_1d0ea:
	subq.w	#$7,(a7)+                           	; 1d0ea
	subq.w	#$7,(a7)+                           	; 1d0ec
	subq.w	#$7,(a7)+                           	; 1d0ee
	subq.w	#$7,(a7)+                           	; 1d0f0
	subq.w	#$7,(a7)+                           	; 1d0f2
	subq.w	#$7,(a7)+                           	; 1d0f4
	subq.w	#$7,(a7)+                           	; 1d0f6
	subq.b	#$7,d0                              	; 1d0f8

loc_1d0fa:
	move.w	#$66,dat_2b394                      	; 1d0fa
	move.w	#$2d,dat_2b396                      	; 1d102
	movea.l	#$31,a4                             	; 1d10a
	jsr	sub_1e068                           	; 1d110
	jsr	print_string                        	; 1d116
	move.w	#$d,dat_2b398                       	; 1d11c
	jsr	sub_1d096(pc)                       	; 1d124
	move.w	#$0,d6                              	; 1d128
	move.w	#$2,dat_2b398                       	; 1d12c
	jsr	sub_1d060(pc)                       	; 1d134
	move.w	#$ffff,dat_2b04a                    	; 1d138

loc_1d140:
	jsr	joystick_read                       	; 1d140
	lea.l	dat_2b894,a3                        	; 1d146
	move.w	(a3),d5                             	; 1d14c
	cmp.w	dat_2b04a,d5                        	; 1d14e
	beq.w	loc_1d1a0                           	; 1d154
	move.w	d5,dat_2b04a                        	; 1d158
	cmpi.w	#$0,d5                              	; 1d15e
	beq.w	loc_1d16e                           	; 1d162
	cmpi.w	#$4,d5                              	; 1d166
	bne.w	loc_1d1f0                           	; 1d16a

loc_1d16e:
	lsr.w	#$1,d5                              	; 1d16e
	subi.w	#$1,d5                              	; 1d170
	move.w	#$2,dat_2b398                       	; 1d174
	jsr	sub_1d060(pc)                       	; 1d17c
	add.w	d5,d6                               	; 1d180
	bpl.w	loc_1d18a                           	; 1d182
	move.w	#$0,d6                              	; 1d186

loc_1d18a:
	cmp.w	d7,d6                               	; 1d18a
	blt.w	loc_1d194                           	; 1d18c
	move.w	d7,d6                               	; 1d190
	subq.w	#$1,d6                              	; 1d192

loc_1d194:
	move.w	#$2,dat_2b398                       	; 1d194
	jsr	sub_1d060(pc)                       	; 1d19c

loc_1d1a0:
	jsr	joystick_read                       	; 1d1a0
	tst.w	$2(a3)                              	; 1d1a6
	bpl.w	loc_1d1f0                           	; 1d1aa
	move.w	#$d,dat_2b398                       	; 1d1ae
	jsr	sub_1d096(pc)                       	; 1d1b6
	lea.l	dat_28d10,a5                        	; 1d1ba
	move.w	d6,d5                               	; 1d1c0
	move.w	d6,dat_2b05e                        	; 1d1c2
	mulu.w	#$10,d5                             	; 1d1c8
	lea.l	dat_2b18e,a4                        	; 1d1cc
	adda.l	d5,a4                               	; 1d1d2

loc_1d1d4:
	move.b	(a4)+,(a5)+                         	; 1d1d4
	bne.s	loc_1d1d4                           	; 1d1d6
	move.w	#$d,dat_2b398                       	; 1d1d8
	jsr	sub_1d096(pc)                       	; 1d1e0

loc_1d1e4:
	jsr	joystick_read                       	; 1d1e4
	tst.w	$2(a3)                              	; 1d1ea
	bmi.s	loc_1d1e4                           	; 1d1ee

loc_1d1f0:
	jsr	key_poll                            	; 1d1f0
	tst.w	d0                                  	; 1d1f6
	bmi.w	loc_1d140                           	; 1d1f8
	jsr	key_to_ascii                        	; 1d1fc
	cmpi.w	#$d,d0                              	; 1d202
	beq.w	loc_1d2bc                           	; 1d206
	cmpi.w	#$2e,d0                             	; 1d20a
	beq.w	loc_1d280                           	; 1d20e
	cmpi.w	#$20,d0                             	; 1d212
	beq.w	loc_1d280                           	; 1d216
	cmpi.w	#$30,d0                             	; 1d21a
	blt.w	loc_1d22a                           	; 1d21e
	cmpi.w	#$39,d0                             	; 1d222
	ble.w	loc_1d280                           	; 1d226

loc_1d22a:
	cmpi.w	#$7f,d0                             	; 1d22a
	beq.w	loc_1d23a                           	; 1d22e
	cmpi.w	#$8,d0                              	; 1d232
	bne.w	loc_1d26c                           	; 1d236

loc_1d23a:
	move.w	#$d,dat_2b398                       	; 1d23a
	jsr	sub_1d096(pc)                       	; 1d242
	lea.l	dat_28d10,a4                        	; 1d246
	tst.b	(a4)                                	; 1d24c
	beq.w	loc_1d25c                           	; 1d24e

loc_1d252:
	tst.b	(a4)+                               	; 1d252
	bne.s	loc_1d252                           	; 1d254
	subq.w	#$2,a4                              	; 1d256
	move.b	#$0,(a4)                            	; 1d258

loc_1d25c:
	move.w	#$d,dat_2b398                       	; 1d25c
	jsr	sub_1d096(pc)                       	; 1d264
	bra.w	loc_1d140                           	; 1d268

loc_1d26c:
	andi.w	#$5f,d0                             	; 1d26c
	cmpi.w	#$41,d0                             	; 1d270
	blt.w	loc_1d140                           	; 1d274
	cmpi.w	#$5a,d0                             	; 1d278
	bgt.w	loc_1d140                           	; 1d27c

loc_1d280:
	move.w	#$d,dat_2b398                       	; 1d280
	jsr	sub_1d096(pc)                       	; 1d288
	move.w	#$ffff,d5                           	; 1d28c
	lea.l	dat_28d10,a4                        	; 1d290

loc_1d296:
	addq.w	#$1,d5                              	; 1d296
	tst.b	(a4)+                               	; 1d298
	bne.s	loc_1d296                           	; 1d29a
	cmpi.w	#$f,d5                              	; 1d29c
	bge.w	loc_1d2ac                           	; 1d2a0
	move.b	d0,-(a4)                            	; 1d2a4
	move.b	#$0,$1(a4)                          	; 1d2a6

loc_1d2ac:
	move.w	#$d,dat_2b398                       	; 1d2ac
	jsr	sub_1d096(pc)                       	; 1d2b4
	bra.w	loc_1d140                           	; 1d2b8

loc_1d2bc:
	lea.l	dat_28d10,a4                        	; 1d2bc
	rts	                                    	; 1d2c2

sub_1d2c4:
	move.w	#$54,dat_2b394                      	; 1d2c4
	move.w	#$a0,dat_2b396                      	; 1d2cc
	move.w	#$d,dat_2b398                       	; 1d2d4
	movea.l	#$2e,a4                             	; 1d2dc
	jsr	sub_1e068                           	; 1d2e2
	jsr	sub_1c678(pc)                       	; 1d2e8
	move.w	#$48,dat_2b394                      	; 1d2ec
	move.w	#$b0,dat_2b396                      	; 1d2f4
	move.w	#$d,dat_2b398                       	; 1d2fc
	movea.l	#$30,a4                             	; 1d304
	jsr	sub_1e068                           	; 1d30a
	jsr	sub_1c678(pc)                       	; 1d310
	rts	                                    	; 1d314

sub_1d316:
	move.w	#$48,dat_2b394                      	; 1d316
	move.w	#$a0,dat_2b396                      	; 1d31e
	move.w	#$d,dat_2b398                       	; 1d326
	movea.l	#$2f,a4                             	; 1d32e
	jsr	sub_1e068                           	; 1d334
	jsr	sub_1c678(pc)                       	; 1d33a
	move.w	#$48,dat_2b394                      	; 1d33e
	move.w	#$b0,dat_2b396                      	; 1d346
	move.w	#$d,dat_2b398                       	; 1d34e
	movea.l	#$30,a4                             	; 1d356
	jsr	sub_1e068                           	; 1d35c
	jsr	sub_1c678(pc)                       	; 1d362
	rts	                                    	; 1d366

; asks for the data disk. Any AmigaDOS disk will do, the game's own included
sub_1d368:
	jsr	sub_1b926
	jsr	sub_1d2c4(pc)
	jsr	sub_1bb06
	jsr	sub_1d2c4(pc)
	rts	

; asks for the game's disk back, if it was taken out and the game still needs it
sub_1d398:
	tst.l	league_pack
	bne.s	.done
	tst.b	on_program_disk
	bne.s	.done
.ask:
	jsr	sub_1b926
	jsr	sub_1d316(pc)
	jsr	sub_1bb06
	jsr	sub_1d316(pc)
	movea.l	dat_2b052,a0
	jsr	program_disk
	bne.s	.ask
.done:
	rts	

sub_1d3c8:
	move.l	#$27ff,d0                           	; 1d3c8
	movea.l	dat_2b4e4,a0                        	; 1d3ce

loc_1d3d4:
	clr.l	(a0)+                               	; 1d3d4
	dbra	d0,loc_1d3d4                        	; 1d3d6
	rts	                                    	; 1d3da

sub_1d3dc:
	jsr	sub_1d3c8(pc)                       	; 1d3dc
	move.w	#$78,dat_2b394                      	; 1d3e0
	move.w	#$0,dat_2b396                       	; 1d3e8
	move.w	#$d,dat_2b398                       	; 1d3f0
	movea.l	#$2c,a4                             	; 1d3f8
	jsr	sub_1e068                           	; 1d3fe
	jsr	sub_1c678(pc)                       	; 1d404
	jsr	sub_1d368(pc)                       	; 1d408
	jsr	sub_1cfc0(pc)
	bne.w	loc_1d526
	tst.w	dat_2b04c
	beq.w	loc_1d526
	jsr	sub_1d0ba(pc)
	tst.b	(a4)
	beq.w	loc_1d526
	jsr	league_file(pc)
	movea.l	dat_2b052,a1
	moveq	#DOS_LOAD,d0
	jsr	dos_call
	jsr	dos_motor_off
	tst.l	dos_error
	bne.w	loc_1d526
	cmpi.l	#LEAGUE_FILE,dos_length
	bne.w	loc_1d526
	movea.l	dat_2b052,a0                        	; 1d442
	cmpi.l	#$fadebade,(a0)                     	; 1d448
	bne.w	loc_1d526                           	; 1d44e
	adda.l	#$14,a0                             	; 1d452
	move.w	#$101,d0                            	; 1d458
	lea.l	dat_2b060,a1                        	; 1d45c

loc_1d462:
	move.b	(a0)+,(a1)+                         	; 1d462
	dbra	d0,loc_1d462                        	; 1d464
	jsr	sub_1d398(pc)                       	; 1d468
	move.w	#$0,d0                              	; 1d46c
	rts	                                    	; 1d470

sub_1d472:
	jsr	sub_1d3c8(pc)                       	; 1d472
	move.w	#$78,dat_2b394                      	; 1d476
	move.w	#$0,dat_2b396                       	; 1d47e
	move.w	#$d,dat_2b398                       	; 1d486
	movea.l	#$2d,a4                             	; 1d48e
	jsr	sub_1e068                           	; 1d494
	jsr	sub_1c678(pc)                       	; 1d49a
	jsr	sub_1d368(pc)                       	; 1d49e
	jsr	sub_1cfc0(pc)
	bne.w	loc_1d570
	jsr	sub_1d0ba(pc)
	tst.b	(a4)
	beq.w	loc_1d570
	jsr	sub_1d038(pc)
	tst.w	d0
	bge.s	.save				; replaces the old one
	cmpi.w	#$14,dat_2b04c
	bge.w	loc_1d570
.save:
	lea.l	dat_28d10,a3
	movea.l	dat_2b052,a0                        	; 1d4ec
	move.l	#$fadebade,(a0)+                    	; 1d4f2
	move.w	#$f,d0                              	; 1d4f8

loc_1d4fc:
	move.b	(a3)+,(a0)+                         	; 1d4fc
	dbra	d0,loc_1d4fc                        	; 1d4fe
	move.w	#$101,d0                            	; 1d502
	lea.l	dat_2b060,a1                        	; 1d506

loc_1d50c:
	move.b	(a1)+,(a0)+                         	; 1d50c
	dbra	d0,loc_1d50c                        	; 1d50e
	lea.l	dat_28d10,a4
	jsr	league_file(pc)
	movea.l	dat_2b052,a1
	move.l	#LEAGUE_FILE,d1
	moveq	#DOS_SAVE,d0
	jsr	dos_call
	jsr	dos_motor_off
	tst.l	dos_error
	bne.w	loc_1d570
	jsr	sub_1d398(pc)                       	; 1d51c
	move.w	#$0,d0                              	; 1d520
	rts	                                    	; 1d524

loc_1d526:
	move.w	#$78,dat_2b394                      	; 1d526
	move.w	#$5a,dat_2b396                      	; 1d52e
	move.w	#$d,dat_2b398                       	; 1d536
	lea.l	dat_1d54e,a4                        	; 1d53e
	jsr	print_string                        	; 1d544
	bra.w	loc_1d55c                           	; 1d54a

dat_1d54e:
	dc.b	'LOAD FAILED.',0                    	; 1d54e
	dc.b	$00                                 	; 1d55b

loc_1d55c:
	jsr	disk_reason(pc)
	move.w	#$64,d2                             	; 1d55c
	jsr	sub_1baf2                           	; 1d560
	jsr	sub_1d398(pc)                       	; 1d566
	move.w	#$ffff,d0                           	; 1d56a
	rts	                                    	; 1d56e

loc_1d570:
	move.w	#$78,dat_2b394                      	; 1d570
	move.w	#$5a,dat_2b396                      	; 1d578
	move.w	#$d,dat_2b398                       	; 1d580
	lea.l	dat_1d598,a4                        	; 1d588
	jsr	print_string                        	; 1d58e
	bra.w	loc_1d5a6                           	; 1d594

dat_1d598:
	dc.b	'SAVE FAILED.',0                    	; 1d598
	dc.b	$00                                 	; 1d5a5

loc_1d5a6:
	jsr	disk_reason(pc)
	move.w	#$64,d2                             	; 1d5a6
	jsr	sub_1baf2                           	; 1d5aa
	jsr	sub_1d398(pc)                       	; 1d5b0
	move.w	#$ffff,d0                           	; 1d5b4
	rts	                                    	; 1d5b8

; prints why the last disk operation failed, if there is something the player can do about it
disk_reason:
	move.l	dos_error,d0
	lea	disk_reasons,a0
.find:
	move.w	(a0)+,d1
	beq.s	.none
	movea.l	(a0)+,a4
	cmp.w	d0,d1
	bne.s	.find
	move.w	#$78,dat_2b394
	move.w	#$66,dat_2b396
	jsr	print_string
.none:
	rts

disk_reasons:
	dc.w	28
	dc.l	reason_protected
	dc.w	29
	dc.l	reason_no_disk
	dc.w	221
	dc.l	reason_full
	dc.w	ERROR_NOT_DOS
	dc.l	reason_not_dos
	dc.w	ERROR_NOT_OFS
	dc.l	reason_not_ofs
	dc.w	0
reason_protected:
	dc.b	'DISK IS WRITE PROTECTED.',0
reason_no_disk:
	dc.b	'NO DISK IN DRIVE.',0
reason_full:
	dc.b	'DISK IS FULL.',0
reason_not_dos:
	dc.b	'NOT AN AMIGADOS DISK.',0
reason_not_ofs:
	dc.b	'NEEDS AN OFS DISK. THIS IS FFS.',0
	even

sub_1d5ba:
	lea.l	dat_27b17,a3                        	; 1d5ba
	move.w	#$b,d0                              	; 1d5c0
	mulu.w	dat_2b3a2,d0                        	; 1d5c4
	adda.l	d0,a3                               	; 1d5ca
	move.w	#$0,d0                              	; 1d5cc
	move.l	#$dc0,d3                            	; 1d5d0
	move.w	#$d6,d1                             	; 1d5d6
	jsr	sub_1ba24                           	; 1d5da
	move.w	#$0,d6                              	; 1d5e0

loc_1d5e4:
	jsr	joystick_read                       	; 1d5e4
	lea.l	dat_2b894,a3                        	; 1d5ea
	tst.w	$2(a3)                              	; 1d5f0
	bmi.s	loc_1d5e4                           	; 1d5f4
	lea.l	dat_27bb2,a2                        	; 1d5f6
	jsr	sub_1ba5a                           	; 1d5fc
	cmpi.w	#$8,d6                              	; 1d602
	beq.w	loc_1d626                           	; 1d606
	move.w	#$13,d0                             	; 1d60a
	move.w	#$99,d3                             	; 1d60e
	jsr	sub_1e170                           	; 1d612
	move.w	d6,d7                               	; 1d618
	jsr	sub_1c868(pc)                       	; 1d61a
	jsr	sub_1e170                           	; 1d61e
	bra.s	loc_1d5e4                           	; 1d624

loc_1d626:
	rts	                                    	; 1d626
