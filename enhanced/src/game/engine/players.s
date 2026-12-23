; players.s - player state machine (44 states), computer and joystick control


player_update:
	tst.w	$14(a5)                             	; 1fb70
	bne.w	loc_1fb7e                           	; 1fb74
	jmp	keeper_update                       	; 1fb78

loc_1fb7e:
	cmpa.l	$16(a0),a5                          	; 1fb7e
	beq.w	loc_1fca6                           	; 1fb82
	move.w	$c(a5),d0                           	; 1fb86
	lea.l	state_table_other,a2                	; 1fb8a
	lsl.w	#$2,d0                              	; 1fb90
	movea.l	(a2,d0.w),a2                        	; 1fb92
	jsr	(a2)                                	; 1fb96
	jsr	ball_distance_sq                    	; 1fb98
	move.l	d0,$16(a5)                          	; 1fb9e
	cmp.l	dat_2b6ec,d0                        	; 1fba2
	bgt.w	loc_1fbe8                           	; 1fba8
	cmp.l	dat_2b6e8,d0                        	; 1fbac
	bgt.w	loc_1fbdc                           	; 1fbb2
	move.l	dat_2b6e8,dat_2b6ec                 	; 1fbb6
	move.l	dat_2b6f0,dat_2b6f4                 	; 1fbc0
	move.l	d0,dat_2b6e8                        	; 1fbca
	move.l	a5,dat_2b6f0                        	; 1fbd0
	jmp	loc_1fbe8                           	; 1fbd6

loc_1fbdc:
	move.l	d0,dat_2b6ec                        	; 1fbdc
	move.l	a5,dat_2b6f4                        	; 1fbe2

loc_1fbe8:
	tst.w	$1c(a5)                             	; 1fbe8
	ble.w	loc_1fbf4                           	; 1fbec
	subq.w	#$1,$1c(a5)                         	; 1fbf0

loc_1fbf4:
	rts	                                    	; 1fbf4

; 44 states for players not under joystick control
state_table_other:
	dc.l	sub_1fdd2                           	; 1fbf6
	dc.l	sub_1fdd4                           	; 1fbfa
	dc.l	sub_200fa                           	; 1fbfe
	dc.l	sub_2010e                           	; 1fc02
	dc.l	sub_20122                           	; 1fc06
	dc.l	sub_20148                           	; 1fc0a
	dc.l	sub_201bc                           	; 1fc0e
	dc.l	sub_20230                           	; 1fc12
	dc.l	sub_202b4                           	; 1fc16
	dc.l	sub_20334                           	; 1fc1a
	dc.l	throw_in_state                      	; 1fc1e
	dc.l	sub_20430                           	; 1fc22
	dc.l	sub_20446                           	; 1fc26
	dc.l	sub_204dc                           	; 1fc2a
	dc.l	sub_2053c                           	; 1fc2e
	dc.l	sub_20578                           	; 1fc32
	dc.l	sub_205a0                           	; 1fc36
	dc.l	sub_205b4                           	; 1fc3a
	dc.l	sub_1fdcc                           	; 1fc3e
	dc.l	sub_1fdcc                           	; 1fc42
	dc.l	sub_1fdcc                           	; 1fc46
	dc.l	sub_205c8                           	; 1fc4a
	dc.l	sub_2063c                           	; 1fc4e
	dc.l	sub_206b0                           	; 1fc52
	dc.l	sub_2076e                           	; 1fc56
	dc.l	sub_213d2                           	; 1fc5a
	dc.l	sub_207b6                           	; 1fc5e
	dc.l	sub_20876                           	; 1fc62
	dc.l	sub_20936                           	; 1fc66
	dc.l	sub_2095e                           	; 1fc6a
	dc.l	sub_20988                           	; 1fc6e
	dc.l	sub_209b0                           	; 1fc72
	dc.l	sub_20a18                           	; 1fc76
	dc.l	sub_20a3c                           	; 1fc7a
	dc.l	sub_20a7a                           	; 1fc7e
	dc.l	sub_20ac0                           	; 1fc82
	dc.l	sub_20b0c                           	; 1fc86
	dc.l	sub_1fdcc                           	; 1fc8a
	dc.l	sub_1fdcc                           	; 1fc8e
	dc.l	sub_1fdcc                           	; 1fc92
	dc.l	sub_20b38                           	; 1fc96
	dc.l	sub_20b88                           	; 1fc9a
	dc.l	sub_20bb4                           	; 1fc9e
	dc.l	sub_20dc4                           	; 1fca2

loc_1fca6:
	move.w	$c(a5),d0                           	; 1fca6
	lea.l	state_table_controlled,a2           	; 1fcaa
	lsl.w	#$2,d0                              	; 1fcb0
	movea.l	(a2,d0.w),a2                        	; 1fcb2
	jsr	(a2)                                	; 1fcb6
	jsr	ball_distance_sq                    	; 1fcb8
	move.l	d0,$16(a5)                          	; 1fcbe
	cmp.l	dat_2b6ec,d0                        	; 1fcc2
	bgt.w	loc_1fd08                           	; 1fcc8
	cmp.l	dat_2b6e8,d0                        	; 1fccc
	bgt.w	loc_1fcfc                           	; 1fcd2
	move.l	dat_2b6e8,dat_2b6ec                 	; 1fcd6
	move.l	dat_2b6f0,dat_2b6f4                 	; 1fce0
	move.l	d0,dat_2b6e8                        	; 1fcea
	move.l	a5,dat_2b6f0                        	; 1fcf0
	jmp	loc_1fd08                           	; 1fcf6

loc_1fcfc:
	move.l	d0,dat_2b6ec                        	; 1fcfc
	move.l	a5,dat_2b6f4                        	; 1fd02

loc_1fd08:
	tst.w	$1c(a5)                             	; 1fd08
	ble.w	loc_1fd14                           	; 1fd0c
	subq.w	#$1,$1c(a5)                         	; 1fd10

loc_1fd14:
	rts	                                    	; 1fd14

; the same 44 states for the joystick-controlled player
state_table_controlled:
	dc.l	sub_1fdd2                           	; 1fd16
	dc.l	sub_20ea4                           	; 1fd1a
	dc.l	sub_200fa                           	; 1fd1e
	dc.l	sub_2010e                           	; 1fd22
	dc.l	sub_20122                           	; 1fd26
	dc.l	sub_20148                           	; 1fd2a
	dc.l	sub_201bc                           	; 1fd2e
	dc.l	sub_20230                           	; 1fd32
	dc.l	sub_202b4                           	; 1fd36
	dc.l	sub_20334                           	; 1fd3a
	dc.l	sub_21196                           	; 1fd3e
	dc.l	sub_211a8                           	; 1fd42
	dc.l	sub_212b0                           	; 1fd46
	dc.l	sub_21358                           	; 1fd4a
	dc.l	sub_2053c                           	; 1fd4e
	dc.l	sub_20578                           	; 1fd52
	dc.l	sub_205a0                           	; 1fd56
	dc.l	sub_205b4                           	; 1fd5a
	dc.l	sub_1fdc6                           	; 1fd5e
	dc.l	sub_1fdc6                           	; 1fd62
	dc.l	sub_1fdc6                           	; 1fd66
	dc.l	sub_205c8                           	; 1fd6a
	dc.l	sub_2063c                           	; 1fd6e
	dc.l	sub_206b0                           	; 1fd72
	dc.l	sub_2076e                           	; 1fd76
	dc.l	sub_213d2                           	; 1fd7a
	dc.l	sub_207b6                           	; 1fd7e
	dc.l	sub_20876                           	; 1fd82
	dc.l	sub_20936                           	; 1fd86
	dc.l	sub_2095e                           	; 1fd8a
	dc.l	sub_20988                           	; 1fd8e
	dc.l	sub_209b0                           	; 1fd92
	dc.l	sub_20a18                           	; 1fd96
	dc.l	sub_20a3c                           	; 1fd9a
	dc.l	sub_20a7a                           	; 1fd9e
	dc.l	sub_20ac0                           	; 1fda2
	dc.l	sub_20b0c                           	; 1fda6
	dc.l	sub_1fdc6                           	; 1fdaa
	dc.l	sub_1fdc6                           	; 1fdae
	dc.l	sub_1fdc6                           	; 1fdb2
	dc.l	sub_20b38                           	; 1fdb6
	dc.l	sub_20b88                           	; 1fdba
	dc.l	sub_20bb4                           	; 1fdbe
	dc.l	sub_20dc4                           	; 1fdc2

sub_1fdc6:
	jmp	fatal_exit                          	; 1fdc6

sub_1fdcc:
	jmp	fatal_exit                          	; 1fdcc

sub_1fdd2:
	rts	                                    	; 1fdd2

sub_1fdd4:
	cmpa.l	$4(a0),a5                           	; 1fdd4
	beq.w	loc_1ff3c                           	; 1fdd8
	cmpi.w	#$10,ball_z                         	; 1fddc
	ble.w	loc_1fe2c                           	; 1fde4
	cmpi.l	#$384,$16(a5)                       	; 1fde8
	bgt.w	loc_1fe2c                           	; 1fdf0
	jsr	random                              	; 1fdf4
	move.w	rnd_seed,d0                         	; 1fdfa
	andi.l	#$ffff,d0                           	; 1fe00
	divu.w	#$2710,d0                           	; 1fe06
	swap	d0                                  	; 1fe0a
	cmpi.w	#$c8,d0                             	; 1fe0c
	bgt.w	loc_1fe2c                           	; 1fe10
	move.w	#$d,$c(a5)                          	; 1fe14
	move.w	#$ffff,$12(a5)                      	; 1fe1a
	move.w	$24(a5),$a(a5)                      	; 1fe20
	jmp	loc_2446e                           	; 1fe26

loc_1fe2c:
	move.w	ball_zone,d2                        	; 1fe2c
	cmpi.w	#$4,d2                              	; 1fe32
	beq.w	loc_1fe42                           	; 1fe36
	cmpi.w	#$7,d2                              	; 1fe3a
	bne.w	loc_1fe4e                           	; 1fe3e

loc_1fe42:
	cmpi.l	#$2710,$16(a5)                      	; 1fe42
	blt.w	loc_1fe90                           	; 1fe4a

loc_1fe4e:
	cmpi.l	#$9c4,$16(a5)                       	; 1fe4e
	blt.w	loc_1fe90                           	; 1fe56
	cmpa.l	$a(a0),a5                           	; 1fe5a
	beq.w	loc_1fe90                           	; 1fe5e
	cmpa.l	$e(a0),a5                           	; 1fe62
	bne.w	loc_1ff30                           	; 1fe66
	movea.l	$a(a0),a4                           	; 1fe6a
	move.w	0(a4),d0                            	; 1fe6e
	move.w	$4(a4),d1                           	; 1fe72
	jsr	distance_sq                         	; 1fe76
	cmpi.l	#$384,d0                            	; 1fe7c
	bgt.w	loc_1fe90                           	; 1fe82
	clr.w	$a(a5)                              	; 1fe86
	jmp	player_run_draw                     	; 1fe8a

loc_1fe90:
	tst.l	$4(a1)                              	; 1fe90
	beq.w	loc_1ff24                           	; 1fe94
	movea.l	$4(a1),a4                           	; 1fe98
	cmpi.l	#$e10,$16(a5)                       	; 1fe9c
	bgt.w	loc_1ff24                           	; 1fea4
	jsr	random                              	; 1fea8
	move.w	rnd_seed,d0                         	; 1feae
	andi.l	#$ffff,d0                           	; 1feb4
	divu.w	#$9c4,d0                            	; 1feba
	swap	d0                                  	; 1febe
	move.w	$2c(a5),d1                          	; 1fec0
	cmp.w	d1,d0                               	; 1fec4
	bge.w	loc_1ff24                           	; 1fec6
	move.w	$2c(a5),d1                          	; 1feca
	asr.w	#$2,d1                              	; 1fece
	cmp.w	d1,d0                               	; 1fed0
	blt.w	loc_1ff02                           	; 1fed2
	move.w	0(a4),d0                            	; 1fed6
	move.w	$4(a4),d1                           	; 1feda
	jsr	direction_to                        	; 1fede
	cmp.w	$8(a5),d4                           	; 1fee4
	bne.w	loc_1ff02                           	; 1fee8
	move.w	0(a4),d0                            	; 1feec
	move.w	$4(a4),d1                           	; 1fef0
	jsr	distance_sq                         	; 1fef4
	cmp.l	$16(a5),d0                          	; 1fefa
	ble.w	loc_1ff24                           	; 1fefe

loc_1ff02:
	move.w	#$c,$c(a5)                          	; 1ff02
	move.w	#$ffff,$12(a5)                      	; 1ff08
	move.w	#$0,$8a(a5)                         	; 1ff0e
	move.w	$24(a5),$a(a5)                      	; 1ff14
	asl.w	$a(a5)                              	; 1ff1a
	jmp	loc_24414                           	; 1ff1e

loc_1ff24:
	jsr	sub_22320                           	; 1ff24
	jmp	player_run_draw                     	; 1ff2a

loc_1ff30:
	jsr	sub_222b6                           	; 1ff30
	jmp	player_run_draw                     	; 1ff36

loc_1ff3c:
	move.w	$24(a5),$a(a5)                      	; 1ff3c
	tst.w	$1c(a5)                             	; 1ff42
	bgt.w	loc_1ff66                           	; 1ff46
	cmpi.l	#$40,$16(a5)                        	; 1ff4a
	bgt.w	loc_1ff66                           	; 1ff52
	cmpi.w	#$c,ball_z                          	; 1ff56
	ble.w	loc_1ff82                           	; 1ff5e
	clr.w	$a(a5)                              	; 1ff62

loc_1ff66:
	tst.w	$1e(a5)                             	; 1ff66
	bpl.w	loc_1ff72                           	; 1ff6a
	clr.l	$4(a0)                              	; 1ff6e

loc_1ff72:
	subq.w	#$1,$1e(a5)                         	; 1ff72
	jsr	sub_216a2                           	; 1ff76
	jmp	player_run_draw                     	; 1ff7c

loc_1ff82:
	jsr	note_ball_owner                     	; 1ff82
	clr.l	ball_vx                             	; 1ff88
	clr.l	ball_vy                             	; 1ff8e
	clr.l	ball_vz                             	; 1ff94
	move.w	#$12c,$1e(a5)                       	; 1ff9a
	tst.l	$12(a0)                             	; 1ffa0
	beq.w	loc_1ffb2                           	; 1ffa4
	move.l	a5,$16(a0)                          	; 1ffa8
	jmp	player_run_draw                     	; 1ffac

loc_1ffb2:
	tst.w	$8(a0)                              	; 1ffb2
	beq.w	loc_1ffc6                           	; 1ffb6
	move.w	#$1c8,d2                            	; 1ffba
	move.w	#$ffe8,d3                           	; 1ffbe
	bra.w	loc_1ffce                           	; 1ffc2

loc_1ffc6:
	move.w	#$1c8,d2                            	; 1ffc6
	move.w	#$588,d3                            	; 1ffca

loc_1ffce:
	move.w	d2,d0                               	; 1ffce
	move.w	d3,d1                               	; 1ffd0
	jsr	distance_sq                         	; 1ffd2
	cmpi.l	#$11cc4,d0                          	; 1ffd8
	ble.w	loc_2000c                           	; 1ffde
	cmpi.l	#$32c40,d0                          	; 1ffe2
	bgt.w	loc_20022                           	; 1ffe8
	jsr	random                              	; 1ffec
	move.w	rnd_seed,d0                         	; 1fff2
	andi.l	#$ffff,d0                           	; 1fff8
	divu.w	#$64,d0                             	; 1fffe
	swap	d0                                  	; 20002
	cmpi.w	#$1e,d0                             	; 20004
	bgt.w	loc_20022                           	; 20008

loc_2000c:
	move.w	d2,d0                               	; 2000c
	move.w	d3,d1                               	; 2000e
	jsr	shoot_at_goal                       	; 20010
	move.l	a5,dat_28e30                        	; 20016
	jmp	player_run_draw                     	; 2001c

loc_20022:
	cmpi.w	#$96,$4(a5)                         	; 20022
	blt.w	loc_20036                           	; 20028
	cmpi.w	#$4da,$4(a5)                        	; 2002c
	blt.w	loc_2004c                           	; 20032

loc_20036:
	move.w	d2,d0                               	; 20036
	move.w	d3,d1                               	; 20038
	jsr	sub_21db6                           	; 2003a
	move.l	a5,dat_28e30                        	; 20040
	jmp	player_run_draw                     	; 20046

loc_2004c:
	move.w	d2,d0                               	; 2004c
	move.w	d3,d1                               	; 2004e
	jsr	sub_2177c                           	; 20050
	jsr	scan_neighbours                     	; 20056
	jsr	sub_21808                           	; 2005c
	jsr	sub_21a04                           	; 20062
	cmpi.w	#$3,d5                              	; 20068
	bge.w	loc_20082                           	; 2006c
	jsr	pass_to_player                      	; 20070
	move.l	a5,dat_28e30                        	; 20076
	jmp	player_run_draw                     	; 2007c

loc_20082:
	move.w	d5,dat_2b6fa                        	; 20082
	move.w	d0,dat_2b6fe                        	; 20088
	jsr	sub_21ab2                           	; 2008e
	cmpi.w	#$3,d5                              	; 20094
	blt.w	loc_200ce                           	; 20098
	cmpi.w	#$5,dat_2b6fa                       	; 2009c
	blt.w	loc_200e0                           	; 200a4
	cmpi.w	#$5,d5                              	; 200a8
	blt.w	loc_200ce                           	; 200ac
	cmpi.w	#$7,dat_2b6fa                       	; 200b0
	blt.w	loc_200e0                           	; 200b8
	jsr	keeper_kick                         	; 200bc
	move.l	a5,dat_28e30                        	; 200c2
	jmp	player_run_draw                     	; 200c8

loc_200ce:
	jsr	dribble                             	; 200ce
	move.l	a5,dat_28e30                        	; 200d4
	jmp	player_run_draw                     	; 200da

loc_200e0:
	move.w	dat_2b6fe,$8(a5)                    	; 200e0
	jsr	pass_to_player                      	; 200e8
	move.l	a5,dat_28e30                        	; 200ee
	jmp	player_run_draw                     	; 200f4

sub_200fa:
	move.w	$76(a5),d0                          	; 200fa
	move.w	$78(a5),d1                          	; 200fe
	jsr	run_to                              	; 20102
	jmp	player_run_draw                     	; 20108

sub_2010e:
	move.w	$7a(a5),d0                          	; 2010e
	move.w	$7c(a5),d1                          	; 20112
	jsr	run_to                              	; 20116
	jmp	player_run_draw                     	; 2011c

sub_20122:
	move.w	#$fe70,d0                           	; 20122
	move.w	#$2a8,d1                            	; 20126
	tst.w	$8(a0)                              	; 2012a
	bne.w	loc_20136                           	; 2012e
	move.w	#$2c8,d1                            	; 20132

loc_20136:
	move.w	#$64,$a(a5)                         	; 20136
	jsr	run_to                              	; 2013c
	jmp	player_run_draw                     	; 20142

sub_20148:
	move.w	dat_2b514,d0                        	; 20148
	move.w	dat_2b516,d1                        	; 2014e
	jsr	distance_sq                         	; 20154
	cmpi.l	#$e10,d0                            	; 2015a
	blt.w	loc_20188                           	; 20160
	cmpi.l	#$1440,d0                           	; 20164
	bgt.w	loc_201b0                           	; 2016a
	clr.w	$a(a5)                              	; 2016e
	jsr	sub_21610                           	; 20172
	move.w	d4,$8(a5)                           	; 20178
	move.w	#$ffff,$12(a5)                      	; 2017c
	jmp	player_run_draw                     	; 20182

loc_20188:
	move.w	dat_2b514,d0                        	; 20188
	move.w	dat_2b516,d1                        	; 2018e
	jsr	direction_to                        	; 20194
	addq.w	#$4,d4                              	; 2019a
	andi.w	#$7,d4                              	; 2019c
	move.w	$24(a5),$a(a5)                      	; 201a0
	move.w	d4,$8(a5)                           	; 201a6
	jmp	player_run_draw                     	; 201aa

loc_201b0:
	jsr	sub_222b6                           	; 201b0
	jmp	player_run_draw                     	; 201b6

sub_201bc:
	move.w	dat_2b514,d0                        	; 201bc
	move.w	dat_2b516,d1                        	; 201c2
	jsr	distance_sq                         	; 201c8
	cmpi.l	#$3840,d0                           	; 201ce
	blt.w	loc_201fc                           	; 201d4
	cmpi.l	#$5100,d0                           	; 201d8
	bgt.w	loc_20224                           	; 201de
	clr.w	$a(a5)                              	; 201e2
	jsr	sub_21610                           	; 201e6
	move.w	d4,$8(a5)                           	; 201ec
	move.w	#$ffff,$12(a5)                      	; 201f0
	jmp	player_run_draw                     	; 201f6

loc_201fc:
	move.w	dat_2b514,d0                        	; 201fc
	move.w	dat_2b516,d1                        	; 20202
	jsr	direction_to                        	; 20208
	addq.w	#$4,d4                              	; 2020e
	andi.w	#$7,d4                              	; 20210
	move.w	$24(a5),$a(a5)                      	; 20214
	move.w	d4,$8(a5)                           	; 2021a
	jmp	player_run_draw                     	; 2021e

loc_20224:
	jsr	sub_222b6                           	; 20224
	jmp	player_run_draw                     	; 2022a

sub_20230:
	move.w	dat_2b514,d0                        	; 20230
	move.w	dat_2b516,d1                        	; 20236
	jsr	distance_sq                         	; 2023c
	cmpi.l	#$1b90,d0                           	; 20242
	blt.w	loc_20270                           	; 20248
	cmpi.l	#$2400,d0                           	; 2024c
	bgt.w	loc_20298                           	; 20252
	clr.w	$a(a5)                              	; 20256
	jsr	sub_21610                           	; 2025a
	move.w	d4,$8(a5)                           	; 20260
	move.w	#$ffff,$12(a5)                      	; 20264
	jmp	player_run_draw                     	; 2026a

loc_20270:
	move.w	dat_2b514,d0                        	; 20270
	move.w	dat_2b516,d1                        	; 20276
	jsr	direction_to                        	; 2027c
	addq.w	#$4,d4                              	; 20282
	andi.w	#$7,d4                              	; 20284
	move.w	$24(a5),$a(a5)                      	; 20288
	move.w	d4,$8(a5)                           	; 2028e
	jmp	player_run_draw                     	; 20292

loc_20298:
	move.w	dat_2b514,d0                        	; 20298
	move.w	dat_2b516,d1                        	; 2029e
	jsr	run_to                              	; 202a4
	jsr	sub_1fb46(pc)                       	; 202aa
	jmp	player_run_draw                     	; 202ae

sub_202b4:
	move.w	dat_2b514,d0                        	; 202b4
	move.w	dat_2b516,d1                        	; 202ba
	jsr	distance_sq                         	; 202c0
	cmpi.l	#$3840,d0                           	; 202c6
	blt.w	loc_202f4                           	; 202cc
	cmpi.l	#$5100,d0                           	; 202d0
	bgt.w	loc_2031c                           	; 202d6
	clr.w	$a(a5)                              	; 202da
	jsr	sub_21610                           	; 202de
	move.w	d4,$8(a5)                           	; 202e4
	move.w	#$ffff,$12(a5)                      	; 202e8
	jmp	player_run_draw                     	; 202ee

loc_202f4:
	move.w	dat_2b514,d0                        	; 202f4
	move.w	dat_2b516,d1                        	; 202fa
	jsr	direction_to                        	; 20300
	addq.w	#$4,d4                              	; 20306
	andi.w	#$7,d4                              	; 20308
	move.w	$24(a5),$a(a5)                      	; 2030c
	move.w	d4,$8(a5)                           	; 20312
	jmp	player_run_draw                     	; 20316

loc_2031c:
	move.w	dat_2b514,d0                        	; 2031c
	move.w	dat_2b516,d1                        	; 20322
	jsr	run_to                              	; 20328
	jmp	player_run_draw                     	; 2032e

sub_20334:
	move.w	dat_2b514,d0                        	; 20334
	bgt.w	loc_20344                           	; 2033a
	subq.w	#$4,d0                              	; 2033e
	bra.w	loc_20348                           	; 20340

loc_20344:
	addi.w	#$8,d0                              	; 20344

loc_20348:
	move.w	dat_2b516,d1                        	; 20348
	jsr	run_to                              	; 2034e
	bne.w	loc_203ce                           	; 20354
	move.w	0(a5),ball_x                        	; 20358
	move.w	$4(a5),ball_y                       	; 20360
	move.w	#$0,ball_z                          	; 20368
	clr.l	ball_vx                             	; 20370
	clr.l	ball_vy                             	; 20376
	clr.l	ball_vz                             	; 2037c
	clr.w	$10(a5)                             	; 20382
	move.w	#$a,$c(a5)                          	; 20386
	move.w	#$ffff,$12(a5)                      	; 2038c
	jsr	note_ball_owner                     	; 20392
	move.l	a5,dat_28e30                        	; 20398
	move.l	a5,$4(a0)                           	; 2039e
	clr.l	$4(a1)                              	; 203a2
	jsr	ball_hide                           	; 203a6
	move.w	#$2,$8(a5)                          	; 203ac
	tst.w	0(a5)                               	; 203b2
	blt.w	loc_203c0                           	; 203b6
	move.w	#$6,$8(a5)                          	; 203ba

loc_203c0:
	move.w	#$32,dat_2b6f8                      	; 203c0
	jmp	loc_243ac                           	; 203c8

loc_203ce:
	jmp	player_run_draw                     	; 203ce

throw_in_state:
	subq.w	#$1,dat_2b6f8                       	; 203d4
	bgt.w	loc_2042a                           	; 203da
	bne.w	loc_20410                           	; 203de
	jsr	sub_21760                           	; 203e2
	jsr	scan_neighbours                     	; 203e8
	jsr	choose_pass                         	; 203ee
	cmpi.w	#$8,d5                              	; 203f4
	blt.w	loc_2040a                           	; 203f8
	move.w	#$19,dat_2b6f8                      	; 203fc
	jmp	loc_243ac                           	; 20404

loc_2040a:
	jsr	throw_in                            	; 2040a

loc_20410:
	tst.w	$10(a5)                             	; 20410
	bpl.w	loc_2042a                           	; 20414
	jsr	ball_draw                           	; 20418
	move.w	#$1d,$c(a5)                         	; 2041e
	move.w	#$ffff,$12(a5)                      	; 20424

loc_2042a:
	jmp	loc_243ac                           	; 2042a

sub_20430:
	move.w	#$1,$c(a5)                          	; 20430
	move.w	#$ffff,$12(a5)                      	; 20436
	clr.w	$10(a5)                             	; 2043c
	jmp	player_run_draw                     	; 20440

sub_20446:
	move.w	$a(a5),d0                           	; 20446
	asr.w	#$5,d0                              	; 2044a
	sub.w	d0,$a(a5)                           	; 2044c
	cmpi.w	#$20,$a(a5)                         	; 20450
	bgt.w	loc_20474                           	; 20456
	clr.w	$a(a5)                              	; 2045a
	clr.w	$10(a5)                             	; 2045e
	move.w	#$1,$c(a5)                          	; 20462
	move.w	#$ffff,$12(a5)                      	; 20468
	jmp	player_run_draw                     	; 2046e

loc_20474:
	tst.l	$4(a1)                              	; 20474
	beq.w	loc_2049e                           	; 20478
	movea.l	$4(a1),a4                           	; 2047c
	move.w	0(a4),d0                            	; 20480
	move.w	$4(a4),d1                           	; 20484
	jsr	distance_sq                         	; 20488
	cmpi.l	#$64,d0                             	; 2048e
	bgt.w	loc_2049e                           	; 20494
	jsr	foul_check                          	; 20498

loc_2049e:
	cmpi.l	#$40,$16(a5)                        	; 2049e
	bgt.w	loc_204d6                           	; 204a6
	cmpi.w	#$c,ball_z                          	; 204aa
	bgt.w	loc_204d6                           	; 204b2
	tst.w	$1c(a5)                             	; 204b6
	bgt.w	loc_204d6                           	; 204ba
	jsr	note_ball_owner                     	; 204be
	move.l	a5,dat_28e30                        	; 204c4
	move.w	#$1,$8a(a5)                         	; 204ca
	jsr	sub_21e76                           	; 204d0

loc_204d6:
	jmp	loc_24414                           	; 204d6

sub_204dc:
	move.w	$10(a5),d0                          	; 204dc
	bmi.w	loc_2051c                           	; 204e0
	cmpi.l	#$24,$16(a5)                        	; 204e4
	bgt.w	loc_20536                           	; 204ec
	cmpi.w	#$18,ball_z                         	; 204f0
	bgt.w	loc_20536                           	; 204f8
	tst.w	$1c(a5)                             	; 204fc
	bgt.w	loc_20536                           	; 20500
	jsr	note_ball_owner                     	; 20504
	move.l	a5,dat_28e30                        	; 2050a
	jsr	sub_21ec4                           	; 20510
	jmp	loc_2446e                           	; 20516

loc_2051c:
	clr.w	$a(a5)                              	; 2051c
	move.w	#$1,$c(a5)                          	; 20520
	move.w	#$ffff,$12(a5)                      	; 20526
	clr.w	$10(a5)                             	; 2052c
	jmp	player_run_draw                     	; 20530

loc_20536:
	jmp	loc_2446e                           	; 20536

sub_2053c:
	tst.w	$10(a5)                             	; 2053c
	bmi.w	loc_20562                           	; 20540
	move.w	$a(a5),d0                           	; 20544
	asr.w	#$4,d0                              	; 20548
	sub.w	d0,$a(a5)                           	; 2054a
	cmpi.w	#$10,$a(a5)                         	; 2054e
	bgt.w	loc_2055c                           	; 20554
	clr.w	$a(a5)                              	; 20558

loc_2055c:
	jmp	loc_24502                           	; 2055c

loc_20562:
	clr.w	$10(a5)                             	; 20562
	move.w	#$f,$c(a5)                          	; 20566
	move.w	#$ffff,$12(a5)                      	; 2056c
	jmp	loc_2459c                           	; 20572

sub_20578:
	tst.w	$10(a5)                             	; 20578
	bmi.w	loc_2058a                           	; 2057c
	clr.w	$a(a5)                              	; 20580
	jmp	loc_2459c                           	; 20584

loc_2058a:
	clr.w	$10(a5)                             	; 2058a
	move.w	#$1,$c(a5)                          	; 2058e
	move.w	#$ffff,$12(a5)                      	; 20594
	jmp	player_run_draw                     	; 2059a

sub_205a0:
	move.w	$7e(a5),d0                          	; 205a0
	move.w	$80(a5),d1                          	; 205a4
	jsr	run_to                              	; 205a8
	jmp	player_run_draw                     	; 205ae

sub_205b4:
	move.w	$82(a5),d0                          	; 205b4
	move.w	$84(a5),d1                          	; 205b8
	jsr	run_to                              	; 205bc
	jmp	player_run_draw                     	; 205c2

sub_205c8:
	move.w	dat_2b514,d0                        	; 205c8
	move.w	dat_2b516,d1                        	; 205ce
	jsr	distance_sq                         	; 205d4
	cmpi.l	#$e10,d0                            	; 205da
	blt.w	loc_20608                           	; 205e0
	cmpi.l	#$1440,d0                           	; 205e4
	bgt.w	loc_20630                           	; 205ea
	clr.w	$a(a5)                              	; 205ee
	jsr	sub_21610                           	; 205f2
	move.w	d4,$8(a5)                           	; 205f8
	move.w	#$ffff,$12(a5)                      	; 205fc
	jmp	player_run_draw                     	; 20602

loc_20608:
	move.w	dat_2b514,d0                        	; 20608
	move.w	dat_2b516,d1                        	; 2060e
	jsr	direction_to                        	; 20614
	addq.w	#$4,d4                              	; 2061a
	andi.w	#$7,d4                              	; 2061c
	move.w	$24(a5),$a(a5)                      	; 20620
	move.w	d4,$8(a5)                           	; 20626
	jmp	player_run_draw                     	; 2062a

loc_20630:
	jsr	sub_222b6                           	; 20630
	jmp	player_run_draw                     	; 20636

sub_2063c:
	move.w	dat_2b514,d0                        	; 2063c
	move.w	dat_2b516,d1                        	; 20642
	jsr	distance_sq                         	; 20648
	cmpi.l	#$3840,d0                           	; 2064e
	blt.w	loc_2067c                           	; 20654
	cmpi.l	#$5100,d0                           	; 20658
	bgt.w	loc_206a4                           	; 2065e
	clr.w	$a(a5)                              	; 20662
	jsr	sub_21610                           	; 20666
	move.w	d4,$8(a5)                           	; 2066c
	move.w	#$ffff,$12(a5)                      	; 20670
	jmp	player_run_draw                     	; 20676

loc_2067c:
	move.w	dat_2b514,d0                        	; 2067c
	move.w	dat_2b516,d1                        	; 20682
	jsr	direction_to                        	; 20688
	addq.w	#$4,d4                              	; 2068e
	andi.w	#$7,d4                              	; 20690
	move.w	$24(a5),$a(a5)                      	; 20694
	move.w	d4,$8(a5)                           	; 2069a
	jmp	player_run_draw                     	; 2069e

loc_206a4:
	jsr	sub_222b6                           	; 206a4
	jmp	player_run_draw                     	; 206aa

sub_206b0:
	move.w	$8a(a5),d0                          	; 206b0
	move.w	$90(a5),d1                          	; 206b4
	jsr	run_to                              	; 206b8
	bne.w	loc_20768                           	; 206be
	move.w	#$18,$c(a5)                         	; 206c2
	move.w	#$ffff,$12(a5)                      	; 206c8
	tst.l	$12(a0)                             	; 206ce
	beq.w	loc_206e2                           	; 206d2
	move.w	#$19,$c(a5)                         	; 206d6
	move.w	#$ffff,$12(a5)                      	; 206dc

loc_206e2:
	move.w	#$96,dat_2b7e0                      	; 206e2
	clr.l	$4(a0)                              	; 206ea
	clr.l	$4(a1)                              	; 206ee
	cmpi.w	#$1c8,dat_2b514                     	; 206f2
	bge.w	loc_2070a                           	; 206fa
	move.w	#$8,ball_x                          	; 206fe
	bra.w	loc_20712                           	; 20706

loc_2070a:
	move.w	#$388,ball_x                        	; 2070a

loc_20712:
	tst.w	dat_2b516                           	; 20712
	bgt.w	loc_20728                           	; 20718
	move.w	#$8,ball_y                          	; 2071c
	bra.w	loc_20730                           	; 20724

loc_20728:
	move.w	#$568,ball_y                        	; 20728

loc_20730:
	clr.l	ball_vx                             	; 20730
	clr.l	ball_vy                             	; 20736
	clr.l	ball_vz                             	; 2073c
	clr.w	ball_z                              	; 20742
	jsr	sub_21610                           	; 20748
	move.w	d4,$8(a5)                           	; 2074e
	move.w	#$ffff,$12(a5)                      	; 20752
	tst.w	dat_2b4ec                           	; 20758
	bne.w	loc_20768                           	; 2075e
	jsr	ball_draw                           	; 20762

loc_20768:
	jmp	player_run_draw                     	; 20768

sub_2076e:
	subq.w	#$1,dat_2b7e0                       	; 2076e
	bgt.w	loc_207b0                           	; 20774
	jsr	sub_22320                           	; 20778
	cmpa.l	$4(a0),a5                           	; 2077e
	bne.w	loc_207b0                           	; 20782
	jsr	random                              	; 20786
	move.w	rnd_seed,d0                         	; 2078c
	andi.l	#$ffff,d0                           	; 20792
	divu.w	#$9,d0                              	; 20798
	swap	d0                                  	; 2079c
	jsr	corner_kick                         	; 2079e
	jsr	note_ball_owner                     	; 207a4
	move.l	a5,dat_28e30                        	; 207aa

loc_207b0:
	jmp	player_run_draw                     	; 207b0

sub_207b6:
	cmpi.w	#$390,0(a5)                         	; 207b6
	bcs.w	loc_207da                           	; 207bc
	move.l	#$e10,$98(a5)                       	; 207c0
	move.w	#$28,$c(a5)                         	; 207c8
	move.w	#$ffff,$12(a5)                      	; 207ce
	jmp	player_run_draw                     	; 207d4

loc_207da:
	move.w	dat_28df4,d0                        	; 207da
	move.w	dat_28df6,d1                        	; 207e0
	jsr	distance_sq                         	; 207e6
	cmpi.l	#$e10,d0                            	; 207ec
	blt.w	loc_2081a                           	; 207f2
	cmpi.l	#$1440,d0                           	; 207f6
	bgt.w	loc_20842                           	; 207fc
	clr.w	$a(a5)                              	; 20800
	jsr	sub_21610                           	; 20804
	move.w	d4,$8(a5)                           	; 2080a
	move.w	#$ffff,$12(a5)                      	; 2080e
	jmp	player_run_draw                     	; 20814

loc_2081a:
	move.w	dat_28df4,d0                        	; 2081a
	move.w	dat_28df6,d1                        	; 20820
	jsr	direction_to                        	; 20826
	addq.w	#$4,d4                              	; 2082c
	andi.w	#$7,d4                              	; 2082e
	move.w	$24(a5),$a(a5)                      	; 20832
	move.w	d4,$8(a5)                           	; 20838
	jmp	player_run_draw                     	; 2083c

loc_20842:
	cmpa.l	$e(a0),a5                           	; 20842
	beq.w	loc_2085e                           	; 20846
	cmpa.l	$a(a0),a5                           	; 2084a
	beq.w	loc_2085e                           	; 2084e
	jsr	sub_222b6                           	; 20852
	jmp	player_run_draw                     	; 20858

loc_2085e:
	move.w	dat_28df4,d0                        	; 2085e
	move.w	dat_28df6,d1                        	; 20864
	jsr	run_to                              	; 2086a
	jmp	player_run_draw                     	; 20870

sub_20876:
	cmpi.w	#$390,0(a5)                         	; 20876
	bcs.w	loc_2089a                           	; 2087c
	move.l	#$e10,$98(a5)                       	; 20880
	move.w	#$28,$c(a5)                         	; 20888
	move.w	#$ffff,$12(a5)                      	; 2088e
	jmp	player_run_draw                     	; 20894

loc_2089a:
	move.w	dat_28df4,d0                        	; 2089a
	move.w	dat_28df6,d1                        	; 208a0
	jsr	distance_sq                         	; 208a6
	cmpi.l	#$3840,d0                           	; 208ac
	blt.w	loc_208da                           	; 208b2
	cmpi.l	#$5100,d0                           	; 208b6
	bgt.w	loc_20902                           	; 208bc
	clr.w	$a(a5)                              	; 208c0
	jsr	sub_21610                           	; 208c4
	move.w	d4,$8(a5)                           	; 208ca
	move.w	#$ffff,$12(a5)                      	; 208ce
	jmp	player_run_draw                     	; 208d4

loc_208da:
	move.w	dat_28df4,d0                        	; 208da
	move.w	dat_28df6,d1                        	; 208e0
	jsr	direction_to                        	; 208e6
	addq.w	#$4,d4                              	; 208ec
	andi.w	#$7,d4                              	; 208ee
	move.w	$24(a5),$a(a5)                      	; 208f2
	move.w	d4,$8(a5)                           	; 208f8
	jmp	player_run_draw                     	; 208fc

loc_20902:
	cmpa.l	$e(a0),a5                           	; 20902
	beq.w	loc_2091e                           	; 20906
	cmpa.l	$a(a0),a5                           	; 2090a
	beq.w	loc_2091e                           	; 2090e
	jsr	sub_222b6                           	; 20912
	jmp	player_run_draw                     	; 20918

loc_2091e:
	move.w	dat_28df4,d0                        	; 2091e
	move.w	dat_28df6,d1                        	; 20924
	jsr	run_to                              	; 2092a
	jmp	player_run_draw                     	; 20930

sub_20936:
	move.w	dat_28df4,d0                        	; 20936
	move.w	dat_28df6,d1                        	; 2093c
	jsr	run_to                              	; 20942
	bne.w	loc_20958                           	; 20948
	move.w	#$1f,$c(a5)                         	; 2094c
	move.w	#$ffff,$12(a5)                      	; 20952

loc_20958:
	jmp	player_run_draw                     	; 20958

sub_2095e:
	clr.w	$a(a5)                              	; 2095e
	cmpa.l	dat_28dee,a5                        	; 20962
	beq.w	loc_20982                           	; 20968
	move.w	#$1,$c(a5)                          	; 2096c
	move.w	#$ffff,$12(a5)                      	; 20972
	clr.w	$10(a5)                             	; 20978
	jmp	player_run_draw                     	; 2097c

loc_20982:
	jmp	loc_243ac                           	; 20982

sub_20988:
	clr.w	$a(a5)                              	; 20988
	tst.w	$1c(a5)                             	; 2098c
	bgt.w	loc_209a4                           	; 20990
	move.w	#$1,$c(a5)                          	; 20994
	move.w	#$ffff,$12(a5)                      	; 2099a
	clr.w	$10(a5)                             	; 209a0

loc_209a4:
	jsr	sub_214c8                           	; 209a4
	jmp	player_run_draw                     	; 209aa

sub_209b0:
	move.w	ball_x,d0                           	; 209b0
	move.w	ball_y,d1                           	; 209b6
	jsr	run_to                              	; 209bc
	bne.w	loc_20a12                           	; 209c2
	jsr	note_ball_owner                     	; 209c6
	move.l	a5,dat_28e30                        	; 209cc
	move.l	a5,$4(a0)                           	; 209d2
	clr.l	$4(a1)                              	; 209d6
	jsr	sub_21760                           	; 209da
	jsr	scan_neighbours                     	; 209e0
	jsr	sub_21a56                           	; 209e6
	cmpi.w	#$8,d5                              	; 209ec
	bge.w	loc_20a12                           	; 209f0
	jsr	pass_to_player                      	; 209f4
	move.w	#$20,$c(a5)                         	; 209fa
	move.w	#$ffff,$12(a5)                      	; 20a00
	jmp	player_run_draw                     	; 20a06
	jmp	fatal_exit                          	; 20a0c

loc_20a12:
	jmp	player_run_draw                     	; 20a12

sub_20a18:
	clr.w	$a(a5)                              	; 20a18
	cmpa.l	dat_28dee,a5                        	; 20a1c
	beq.w	loc_20a36                           	; 20a22
	move.w	#$1,$c(a5)                          	; 20a26
	move.w	#$ffff,$12(a5)                      	; 20a2c
	clr.w	$10(a5)                             	; 20a32

loc_20a36:
	jmp	player_run_draw                     	; 20a36

sub_20a3c:
	move.w	$86(a5),d0                          	; 20a3c
	move.w	$88(a5),d1                          	; 20a40
	jsr	run_to                              	; 20a44
	bne.w	loc_20a66                           	; 20a4a
	clr.w	$a(a5)                              	; 20a4e
	move.w	#$4,$8(a5)                          	; 20a52
	tst.w	$8(a0)                              	; 20a58
	beq.w	loc_20a66                           	; 20a5c
	move.w	#$0,$8(a5)                          	; 20a60

loc_20a66:
	tst.w	$a(a5)                              	; 20a66
	beq.w	loc_20a74                           	; 20a6a
	move.w	#$a0,$a(a5)                         	; 20a6e

loc_20a74:
	jmp	player_run_draw                     	; 20a74

sub_20a7a:
	clr.w	$a(a5)                              	; 20a7a
	addq.w	#$1,dat_2b702                       	; 20a7e
	bpl.w	loc_20a90                           	; 20a84
	move.w	#$0,dat_2b702                       	; 20a88

loc_20a90:
	cmpi.w	#$18,dat_2b702                      	; 20a90
	blt.w	loc_20aa4                           	; 20a98
	move.w	#$0,dat_2b702                       	; 20a9c

loc_20aa4:
	cmpi.w	#$12,dat_2b702                      	; 20aa4
	blt.w	loc_20ab8                           	; 20aac
	jsr	sub_24c70                           	; 20ab0
	rts	                                    	; 20ab6

loc_20ab8:
	jsr	player_run_draw                     	; 20ab8
	rts	                                    	; 20abe

sub_20ac0:
	move.w	$10(a5),d0                          	; 20ac0
	bmi.w	loc_20ace                           	; 20ac4
	jmp	loc_24bda                           	; 20ac8

loc_20ace:
	clr.w	$10(a5)                             	; 20ace
	jsr	random                              	; 20ad2
	move.w	rnd_seed,d0                         	; 20ad8
	andi.l	#$ffff,d0                           	; 20ade
	divu.w	#$32,d0                             	; 20ae4
	swap	d0                                  	; 20ae8
	addi.w	#$32,d0                             	; 20aea
	move.w	d0,$8a(a5)                          	; 20aee
	move.w	#$24,$c(a5)                         	; 20af2
	move.w	$7a(a5),d0                          	; 20af8
	move.w	$7c(a5),d1                          	; 20afc
	jsr	run_to                              	; 20b00
	jmp	player_run_draw                     	; 20b06

sub_20b0c:
	subq.w	#$1,$8a(a5)                         	; 20b0c
	ble.w	loc_20b28                           	; 20b10
	move.w	$7a(a5),d0                          	; 20b14
	move.w	$7c(a5),d1                          	; 20b18
	jsr	run_to                              	; 20b1c
	jmp	player_run_draw                     	; 20b22

loc_20b28:
	clr.w	$10(a5)                             	; 20b28
	move.w	#$23,$c(a5)                         	; 20b2c
	jmp	loc_24bda                           	; 20b32

sub_20b38:
	move.w	dat_28df4,d0                        	; 20b38
	move.w	dat_28df6,d1                        	; 20b3e
	jsr	distance_sq                         	; 20b44
	cmp.l	$98(a5),d0                          	; 20b4a
	blt.w	loc_20b66                           	; 20b4e
	cmpi.w	#$390,0(a5)                         	; 20b52
	bcc.w	loc_20b66                           	; 20b58
	clr.w	$a(a5)                              	; 20b5c
	jmp	player_run_draw                     	; 20b60

loc_20b66:
	move.w	#$2,$8(a5)                          	; 20b66
	cmpi.w	#$1c8,0(a5)                         	; 20b6c
	blt.w	loc_20b7c                           	; 20b72
	move.w	#$6,$8(a5)                          	; 20b76

loc_20b7c:
	move.w	$24(a5),$a(a5)                      	; 20b7c
	jmp	player_run_draw                     	; 20b82

sub_20b88:
	move.w	ball_x,d0                           	; 20b88
	move.w	ball_y,d1                           	; 20b8e
	cmpi.w	#$2b8,d1                            	; 20b94
	blt.w	loc_20ba4                           	; 20b98
	subi.w	#$18,d1                             	; 20b9c
	bra.w	loc_20ba8                           	; 20ba0

loc_20ba4:
	addi.w	#$18,d1                             	; 20ba4

loc_20ba8:
	jsr	run_to                              	; 20ba8
	jmp	player_run_draw                     	; 20bae

sub_20bb4:
	tst.l	$12(a0)                             	; 20bb4
	bne.w	loc_20c14                           	; 20bb8
	move.w	ball_x,d0                           	; 20bbc
	move.w	ball_y,d1                           	; 20bc2
	jsr	run_to                              	; 20bc8
	bne.w	loc_20c0e                           	; 20bce
	jsr	note_ball_owner                     	; 20bd2
	move.l	a5,dat_28e30                        	; 20bd8
	move.w	#$1,d0                              	; 20bde
	movea.l	a0,a2                               	; 20be2
	jsr	sub_214a8                           	; 20be4
	move.w	#$1,d0                              	; 20bea
	movea.l	a1,a2                               	; 20bee
	jsr	sub_214a8                           	; 20bf0
	movea.l	0(a1),a2                            	; 20bf6
	move.w	#$34,$c(a2)                         	; 20bfa
	jsr	sub_220d0                           	; 20c00
	clr.w	$4(a0)                              	; 20c06
	clr.w	$4(a1)                              	; 20c0a

loc_20c0e:
	jmp	player_run_draw                     	; 20c0e

loc_20c14:
	tst.w	dat_2b70c                           	; 20c14
	bne.w	loc_20c32                           	; 20c1a
	movea.l	$12(a0),a2                          	; 20c1e
	tst.w	$2(a2)                              	; 20c22
	bpl.w	loc_20cf8                           	; 20c26
	move.w	#$1,dat_2b70c                       	; 20c2a

loc_20c32:
	move.w	ball_x,d0                           	; 20c32
	move.w	ball_y,d1                           	; 20c38
	jsr	run_to                              	; 20c3e
	move.w	#$96,$a(a5)                         	; 20c44
	tst.w	d0                                  	; 20c4a
	bne.w	loc_20ce6                           	; 20c4c
	jsr	note_ball_owner                     	; 20c50
	move.l	a5,dat_28e30                        	; 20c56
	move.w	#$1,d0                              	; 20c5c
	movea.l	a0,a2                               	; 20c60
	jsr	sub_214a8                           	; 20c62
	move.w	#$1,d0                              	; 20c68
	movea.l	a1,a2                               	; 20c6c
	jsr	sub_214a8                           	; 20c6e
	movea.l	0(a1),a2                            	; 20c74
	move.w	#$34,$c(a2)                         	; 20c78
	lea.l	dat_2b70e,a3                        	; 20c7e
	jsr	xor_erase                           	; 20c84
	move.w	dat_2b706,d0                        	; 20c8a
	move.w	dat_2b708,d1                        	; 20c90
	sub.w	ball_x,d0                           	; 20c96
	sub.w	ball_y,d1                           	; 20c9c
	muls.w	#$2ee0,d0                           	; 20ca2
	muls.w	#$2ee0,d1                           	; 20ca6
	move.l	d0,ball_vx                          	; 20caa
	move.l	d1,ball_vy                          	; 20cb0
	move.w	dat_2b70c,d2                        	; 20cb6
	mulu.w	#$4e20,d2                           	; 20cbc
	move.l	d2,ball_vz                          	; 20cc0
	clr.w	$4(a0)                              	; 20cc6
	clr.w	$4(a1)                              	; 20cca
	clr.w	dat_2b70c                           	; 20cce
	clr.w	dat_2b704                           	; 20cd4
	move.w	#$f,$1c(a5)                         	; 20cda
	jmp	player_run_draw                     	; 20ce0

loc_20ce6:
	movea.l	$12(a0),a2                          	; 20ce6
	tst.w	$2(a2)                              	; 20cea
	bpl.w	loc_20cf8                           	; 20cee
	addq.w	#$1,dat_2b70c                       	; 20cf2

loc_20cf8:
	jsr	sub_20d04                           	; 20cf8
	jmp	player_run_draw                     	; 20cfe

sub_20d04:
	tst.w	dat_2b704                           	; 20d04
	bne.w	loc_20d58                           	; 20d0a
	move.w	#$1,dat_2b704                       	; 20d0e
	move.w	ball_x,dat_2b706                    	; 20d16
	move.w	ball_y,dat_2b708                    	; 20d20
	cmpi.w	#$2b8,dat_2b708                     	; 20d2a
	bgt.w	loc_20d42                           	; 20d32
	subi.w	#$32,dat_2b708                      	; 20d36
	bra.w	loc_20d4a                           	; 20d3e

loc_20d42:
	addi.w	#$32,dat_2b708                      	; 20d42

loc_20d4a:
	clr.l	dat_2b70e                           	; 20d4a
	move.w	#$2,dat_2b70a                       	; 20d50

loc_20d58:
	lea.l	dat_2b70e,a3                        	; 20d58
	move.w	dat_2b706,d0                        	; 20d5e
	move.w	dat_2b708,d1                        	; 20d64
	sub.w	dat_2b3ac,d0                        	; 20d6a
	sub.w	dat_2b3b0,d1                        	; 20d70
	subi.w	#$8,d0                              	; 20d76
	subi.w	#$8,d1                              	; 20d7a
	move.w	#$60,d3                             	; 20d7e
	cmpi.w	#$2b8,ball_y                        	; 20d82
	blt.w	loc_20d92                           	; 20d8a
	addi.w	#$64,d3                             	; 20d8e

loc_20d92:
	jsr	player_draw_xor                     	; 20d92
	move.w	dat_2b70a,d4                        	; 20d98
	add.w	d4,dat_2b706                        	; 20d9e
	cmpi.w	#$1fa,dat_2b706                     	; 20da4
	bgt.w	loc_20dbc                           	; 20dac
	cmpi.w	#$196,dat_2b706                     	; 20db0
	bgt.w	loc_20dc2                           	; 20db8

loc_20dbc:
	neg.w	dat_2b70a                           	; 20dbc

loc_20dc2:
	rts	                                    	; 20dc2

sub_20dc4:
	cmpi.w	#$2b8,ball_y                        	; 20dc4
	bgt.w	loc_20e32                           	; 20dcc
	cmpi.l	#$3840,$16(a5)                      	; 20dd0
	blt.w	loc_20e0e                           	; 20dd8
	cmpi.l	#$3d09,$16(a5)                      	; 20ddc
	bge.w	loc_20df6                           	; 20de4
	cmpi.w	#$d8,$4(a5)                         	; 20de8
	blt.w	loc_20e0e                           	; 20dee
	bra.w	loc_20e94                           	; 20df2

loc_20df6:
	cmpi.w	#$d8,$4(a5)                         	; 20df6
	blt.w	loc_20e0e                           	; 20dfc
	cmpi.w	#$e8,$4(a5)                         	; 20e00
	blt.w	loc_20e94                           	; 20e06
	bge.w	loc_20e26                           	; 20e0a

loc_20e0e:
	move.w	#$4,$8(a5)                          	; 20e0e
	move.w	#$ffff,$12(a5)                      	; 20e14
	move.w	$24(a5),$a(a5)                      	; 20e1a
	jmp	player_run_draw                     	; 20e20

loc_20e26:
	jsr	sub_222b6                           	; 20e26
	jmp	player_run_draw                     	; 20e2c

loc_20e32:
	cmpi.l	#$3840,$16(a5)                      	; 20e32
	blt.w	loc_20e70                           	; 20e3a
	cmpi.l	#$3d09,$16(a5)                      	; 20e3e
	bge.w	loc_20e58                           	; 20e46
	cmpi.w	#$498,$4(a5)                        	; 20e4a
	bgt.w	loc_20e70                           	; 20e50
	bra.w	loc_20e94                           	; 20e54

loc_20e58:
	cmpi.w	#$498,$4(a5)                        	; 20e58
	bgt.w	loc_20e70                           	; 20e5e
	cmpi.w	#$488,$4(a5)                        	; 20e62
	bgt.w	loc_20e94                           	; 20e68
	ble.w	loc_20e88                           	; 20e6c

loc_20e70:
	move.w	#$0,$8(a5)                          	; 20e70
	move.w	#$ffff,$12(a5)                      	; 20e76
	move.w	$24(a5),$a(a5)                      	; 20e7c
	jmp	player_run_draw                     	; 20e82

loc_20e88:
	jsr	sub_222b6                           	; 20e88
	jmp	player_run_draw                     	; 20e8e

loc_20e94:
	clr.w	$a(a5)                              	; 20e94
	jsr	sub_214c8                           	; 20e98
	jmp	player_run_draw                     	; 20e9e

sub_20ea4:
	move.w	#$ffff,$12(a5)                      	; 20ea4
	movea.l	$12(a0),a2                          	; 20eaa
	tst.w	$14(a5)                             	; 20eae
	beq.w	loc_214a2                           	; 20eb2
	cmpa.l	$4(a0),a5                           	; 20eb6
	beq.w	loc_21072                           	; 20eba
	tst.l	$4(a1)                              	; 20ebe
	beq.w	loc_20fbe                           	; 20ec2
	movea.l	$4(a1),a4                           	; 20ec6
	tst.w	$14(a4)                             	; 20eca
	bne.w	loc_20ede                           	; 20ece
	jsr	sub_2146c                           	; 20ed2
	jmp	player_run_draw                     	; 20ed8

loc_20ede:
	move.w	0(a4),d0                            	; 20ede
	move.w	$4(a4),d1                           	; 20ee2
	jsr	distance_sq                         	; 20ee6
	cmpi.l	#$90,d0                             	; 20eec
	bgt.w	loc_20f08                           	; 20ef2
	jsr	sub_2146c                           	; 20ef6
	jsr	sub_24e10                           	; 20efc
	jmp	player_run_draw                     	; 20f02

loc_20f08:
	cmpi.l	#$40,$16(a5)                        	; 20f08
	bgt.w	loc_20f62                           	; 20f10
	cmpi.w	#$c,ball_z                          	; 20f14
	bgt.w	loc_20f62                           	; 20f1c
	movea.l	$12(a0),a2                          	; 20f20
	tst.w	$2(a2)                              	; 20f24
	bpl.w	loc_20f56                           	; 20f28
	jsr	sub_21456                           	; 20f2c
	move.w	#$b,$c(a5)                          	; 20f32
	move.w	#$ffff,$12(a5)                      	; 20f38
	clr.l	ball_vx                             	; 20f3e
	clr.l	ball_vy                             	; 20f44
	clr.l	ball_vz                             	; 20f4a
	jmp	player_run_draw                     	; 20f50

loc_20f56:
	jsr	sub_21456                           	; 20f56
	jmp	player_run_draw                     	; 20f5c

loc_20f62:
	movea.l	$12(a0),a2                          	; 20f62
	tst.w	$2(a2)                              	; 20f66
	bpl.w	loc_20fb2                           	; 20f6a
	cmpi.w	#$10,ball_z                         	; 20f6e
	ble.w	loc_20f90                           	; 20f76
	move.w	#$d,$c(a5)                          	; 20f7a
	move.w	#$ffff,$12(a5)                      	; 20f80
	clr.w	$10(a5)                             	; 20f86
	jmp	loc_2446e                           	; 20f8a

loc_20f90:
	move.w	#$c,$c(a5)                          	; 20f90
	move.w	#$ffff,$12(a5)                      	; 20f96
	move.w	#$0,$8a(a5)                         	; 20f9c
	move.w	$24(a5),$a(a5)                      	; 20fa2
	asl.w	$a(a5)                              	; 20fa8
	jmp	loc_24414                           	; 20fac

loc_20fb2:
	jsr	sub_2146c                           	; 20fb2
	jmp	player_run_draw                     	; 20fb8

loc_20fbe:
	cmpi.l	#$40,$16(a5)                        	; 20fbe
	bgt.w	loc_2102c                           	; 20fc6
	cmpi.w	#$c,ball_z                          	; 20fca
	bgt.w	loc_2102c                           	; 20fd2
	tst.w	$1c(a5)                             	; 20fd6
	ble.w	loc_20fea                           	; 20fda
	jsr	sub_2146c                           	; 20fde
	jmp	player_run_draw                     	; 20fe4

loc_20fea:
	movea.l	$12(a0),a2                          	; 20fea
	tst.w	$2(a2)                              	; 20fee
	bpl.w	loc_21020                           	; 20ff2
	jsr	sub_21456                           	; 20ff6
	move.w	#$b,$c(a5)                          	; 20ffc
	move.w	#$ffff,$12(a5)                      	; 21002
	clr.l	ball_vx                             	; 21008
	clr.l	ball_vy                             	; 2100e
	clr.l	ball_vz                             	; 21014
	jmp	player_run_draw                     	; 2101a

loc_21020:
	jsr	sub_21456                           	; 21020
	jmp	player_run_draw                     	; 21026

loc_2102c:
	movea.l	$12(a0),a2                          	; 2102c
	tst.w	$2(a2)                              	; 21030
	bpl.w	loc_21066                           	; 21034
	cmpi.w	#$10,ball_z                         	; 21038
	ble.w	loc_2105a                           	; 21040
	move.w	#$d,$c(a5)                          	; 21044
	move.w	#$ffff,$12(a5)                      	; 2104a
	clr.w	$10(a5)                             	; 21050
	jmp	loc_2446e                           	; 21054

loc_2105a:
	jsr	sub_2146c                           	; 2105a
	jmp	player_run_draw                     	; 21060

loc_21066:
	jsr	sub_2146c                           	; 21066
	jmp	player_run_draw                     	; 2106c

loc_21072:
	tst.w	$1c(a5)                             	; 21072
	ble.w	loc_210f0                           	; 21076
	movea.l	$12(a0),a2                          	; 2107a
	tst.w	$2(a2)                              	; 2107e
	bpl.w	loc_2109c                           	; 21082
	move.w	$8(a5),d0                           	; 21086
	jsr	shoot                               	; 2108a
	move.l	a5,dat_28e30                        	; 21090
	jmp	player_run_draw                     	; 21096

loc_2109c:
	move.w	(a2),d6                             	; 2109c
	bmi.w	loc_210e4                           	; 2109e
	move.w	$8(a5),d0                           	; 210a2
	sub.w	d6,d0                               	; 210a6
	bpl.w	loc_210ae                           	; 210a8
	neg.w	d0                                  	; 210ac

loc_210ae:
	cmpi.w	#$4,d0                              	; 210ae
	blt.w	loc_210be                           	; 210b2
	move.w	#$8,d1                              	; 210b6
	sub.w	d0,d1                               	; 210ba
	move.w	d1,d0                               	; 210bc

loc_210be:
	cmpi.w	#$3,d0                              	; 210be
	blt.w	loc_210dc                           	; 210c2
	move.w	$8(a5),d4                           	; 210c6
	jsr	sub_21dd8                           	; 210ca
	move.l	a5,dat_28e30                        	; 210d0
	jmp	player_run_draw                     	; 210d6

loc_210dc:
	cmp.w	$8(a5),d6                           	; 210dc
	bne.w	loc_210f0                           	; 210e0

loc_210e4:
	jsr	sub_2146c                           	; 210e4
	jmp	player_run_draw                     	; 210ea

loc_210f0:
	cmpi.l	#$40,$16(a5)                        	; 210f0
	bgt.w	loc_2117c                           	; 210f8
	cmpi.w	#$c,ball_z                          	; 210fc
	bgt.w	loc_2117c                           	; 21104
	move.w	#$12c,$1e(a5)                       	; 21108
	jsr	note_ball_owner                     	; 2110e
	movea.l	$12(a0),a2                          	; 21114
	tst.w	$2(a2)                              	; 21118
	bpl.w	loc_21148                           	; 2111c
	move.w	#$b,$c(a5)                          	; 21120
	move.w	#$ffff,$12(a5)                      	; 21126
	clr.l	ball_vx                             	; 2112c
	clr.l	ball_vy                             	; 21132
	clr.l	ball_vz                             	; 21138
	clr.w	$a(a5)                              	; 2113e
	jmp	player_run_draw                     	; 21142

loc_21148:
	move.w	(a2),d6                             	; 21148
	bmi.w	loc_21170                           	; 2114a
	move.l	a5,dat_28dee                        	; 2114e
	move.w	$24(a5),$a(a5)                      	; 21154
	move.w	d6,$8(a5)                           	; 2115a
	jsr	dribble                             	; 2115e
	move.l	a5,dat_28e30                        	; 21164
	jmp	player_run_draw                     	; 2116a

loc_21170:
	jsr	sub_2148a                           	; 21170
	jmp	player_run_draw                     	; 21176

loc_2117c:
	subi.w	#$1,$1e(a5)                         	; 2117c
	bge.w	loc_2118a                           	; 21182
	clr.l	$4(a0)                              	; 21186

loc_2118a:
	jsr	sub_2146c                           	; 2118a
	jmp	player_run_draw                     	; 21190

sub_21196:
	move.w	#$ffff,$12(a5)                      	; 21196
	move.l	$e(a0),$16(a0)                      	; 2119c
	jmp	throw_in_state                      	; 211a2

sub_211a8:
	move.w	#$ffff,$12(a5)                      	; 211a8
	cmpa.l	$4(a0),a5                           	; 211ae
	bne.w	loc_2129e                           	; 211b2
	movea.l	$12(a0),a2                          	; 211b6
	tst.w	$2(a2)                              	; 211ba
	bpl.w	loc_211fa                           	; 211be
	tst.w	$1c(a5)                             	; 211c2
	bgt.w	loc_211da                           	; 211c6
	move.l	0(a5),ball_x                        	; 211ca
	move.l	$4(a5),ball_y                       	; 211d2

loc_211da:
	move.w	(a2),d6                             	; 211da
	bpl.w	loc_211ec                           	; 211dc
	jsr	sub_2148a                           	; 211e0
	jmp	player_run_draw                     	; 211e6

loc_211ec:
	move.w	d6,$8(a5)                           	; 211ec
	clr.w	$a(a5)                              	; 211f0
	jmp	player_run_draw                     	; 211f4

loc_211fa:
	move.w	(a2),d6                             	; 211fa
	bmi.w	loc_2129e                           	; 211fc
	jsr	sub_218cc                           	; 21200
	move.w	$8(a5),d0                           	; 21206
	btst	d0,d2                               	; 2120a
	bne.w	loc_21266                           	; 2120c
	move.w	d0,d1                               	; 21210
	addi.w	#$1,d0                              	; 21212
	andi.w	#$7,d0                              	; 21216
	btst	d0,d2                               	; 2121a
	beq.w	loc_21256                           	; 2121c
	subi.w	#$1,d1                              	; 21220
	andi.w	#$7,d1                              	; 21224
	btst	d1,d2                               	; 21228
	beq.w	loc_21266                           	; 2122a
	lea.l	dat_2b818,a3                        	; 2122e
	move.w	d0,d4                               	; 21234
	lsl.w	#$2,d4                              	; 21236
	movea.l	(a3,d4.w),a4                        	; 21238
	move.l	$16(a4),d5                          	; 2123c
	move.w	d1,d4                               	; 21240
	lsl.w	#$2,d4                              	; 21242
	movea.l	(a3,d4.w),a4                        	; 21244
	cmp.l	$16(a4),d5                          	; 21248
	blt.w	loc_21266                           	; 2124c
	move.w	d1,d0                               	; 21250
	bra.w	loc_21266                           	; 21252

loc_21256:
	subi.w	#$1,d1                              	; 21256
	andi.w	#$7,d1                              	; 2125a
	btst	d1,d2                               	; 2125e
	beq.w	loc_21278                           	; 21260
	move.w	d1,d0                               	; 21264

loc_21266:
	jsr	sub_21b70                           	; 21266
	move.l	a5,dat_28e30                        	; 2126c
	jmp	player_run_draw                     	; 21272

loc_21278:
	move.w	$24(a5),$a(a5)                      	; 21278
	movea.l	$12(a0),a2                          	; 2127e
	move.w	d6,$8(a5)                           	; 21282
	move.w	d6,d0                               	; 21286
	jsr	shoot                               	; 21288
	move.l	a5,dat_28e30                        	; 2128e
	clr.l	$4(a0)                              	; 21294
	jmp	player_run_draw                     	; 21298

loc_2129e:
	move.w	#$1,$c(a5)                          	; 2129e
	move.w	#$ffff,$12(a5)                      	; 212a4
	jmp	player_run_draw                     	; 212aa

sub_212b0:
	move.w	#$ffff,$12(a5)                      	; 212b0
	move.w	$a(a5),d0                           	; 212b6
	asr.w	#$5,d0                              	; 212ba
	sub.w	d0,$a(a5)                           	; 212bc
	cmpi.w	#$20,$a(a5)                         	; 212c0
	bgt.w	loc_212f0                           	; 212c6
	clr.w	$a(a5)                              	; 212ca
	movea.l	$12(a0),a2                          	; 212ce
	tst.w	$2(a2)                              	; 212d2
	bmi.w	loc_212ea                           	; 212d6
	clr.w	$10(a5)                             	; 212da
	move.w	#$1,$c(a5)                          	; 212de
	move.w	#$ffff,$12(a5)                      	; 212e4

loc_212ea:
	jmp	player_run_draw                     	; 212ea

loc_212f0:
	tst.l	$4(a1)                              	; 212f0
	beq.w	loc_2131a                           	; 212f4
	movea.l	$4(a1),a4                           	; 212f8
	move.w	0(a4),d0                            	; 212fc
	move.w	$4(a4),d1                           	; 21300
	jsr	distance_sq                         	; 21304
	cmpi.l	#$64,d0                             	; 2130a
	bgt.w	loc_2131a                           	; 21310
	jsr	foul_check                          	; 21314

loc_2131a:
	cmpi.l	#$40,$16(a5)                        	; 2131a
	bgt.w	loc_21352                           	; 21322
	cmpi.w	#$c,ball_z                          	; 21326
	bgt.w	loc_21352                           	; 2132e
	tst.w	$1c(a5)                             	; 21332
	bgt.w	loc_21352                           	; 21336
	jsr	note_ball_owner                     	; 2133a
	move.l	a5,dat_28e30                        	; 21340
	move.w	#$1,$8a(a5)                         	; 21346
	jsr	sub_21e76                           	; 2134c

loc_21352:
	jmp	loc_24414                           	; 21352

sub_21358:
	move.w	#$ffff,$12(a5)                      	; 21358
	move.w	$10(a5),d0                          	; 2135e
	bmi.w	loc_213ac                           	; 21362
	cmpi.l	#$24,$16(a5)                        	; 21366
	bgt.w	loc_213cc                           	; 2136e
	cmpi.w	#$18,ball_z                         	; 21372
	bgt.w	loc_213cc                           	; 2137a
	tst.w	$1c(a5)                             	; 2137e
	bgt.w	loc_21394                           	; 21382
	movea.l	$12(a0),a2                          	; 21386
	move.w	(a2),d0                             	; 2138a
	bmi.w	loc_21394                           	; 2138c
	move.w	d0,$8(a5)                           	; 21390

loc_21394:
	jsr	note_ball_owner                     	; 21394
	move.l	a5,dat_28e30                        	; 2139a
	jsr	sub_21eec                           	; 213a0
	jmp	loc_2446e                           	; 213a6

loc_213ac:
	clr.w	$a(a5)                              	; 213ac
	movea.l	$12(a0),a2                          	; 213b0
	tst.w	$2(a2)                              	; 213b4
	bmi.w	loc_213cc                           	; 213b8
	move.w	#$1,$c(a5)                          	; 213bc
	move.w	#$ffff,$12(a5)                      	; 213c2
	clr.w	$10(a5)                             	; 213c8

loc_213cc:
	jmp	loc_2446e                           	; 213cc

sub_213d2:
	move.w	#$ffff,$12(a5)                      	; 213d2
	subi.w	#$1,dat_2b7e0                       	; 213d8
	cmpi.w	#$32,dat_2b7e0                      	; 213e0
	bne.w	loc_213f8                           	; 213e8
	jsr	sub_2290a                           	; 213ec
	move.w	d0,dat_2b7e2                        	; 213f2

loc_213f8:
	tst.w	dat_2b7e0                           	; 213f8
	bgt.w	loc_2144a                           	; 213fe
	jsr	sub_22320                           	; 21402
	cmpa.l	$4(a0),a5                           	; 21408
	bne.w	loc_2144a                           	; 2140c
	move.w	dat_2b7e2,d0                        	; 21410
	jsr	corner_kick                         	; 21416
	move.w	#$1,d0                              	; 2141c
	movea.l	a0,a2                               	; 21420
	jsr	sub_214a8                           	; 21422
	tst.w	dat_28d4c                           	; 21428
	bne.w	loc_2143a                           	; 2142e
	movea.l	a1,a2                               	; 21432
	jsr	sub_214a8                           	; 21434

loc_2143a:
	jsr	note_ball_owner                     	; 2143a
	move.l	a5,dat_28e30                        	; 21440
	clr.w	$10(a5)                             	; 21446

loc_2144a:
	jmp	player_run_draw                     	; 2144a
	jmp	fatal_exit                          	; 21450

sub_21456:
	move.l	a5,$4(a0)                           	; 21456
	clr.l	$4(a1)                              	; 2145a
	move.w	#$c8,$1e(a5)                        	; 2145e
	jsr	note_ball_owner                     	; 21464
	rts	                                    	; 2146a

sub_2146c:
	move.w	(a2),d6                             	; 2146c
	bmi.w	loc_21484                           	; 2146e
	move.w	d6,$8(a5)                           	; 21472
	move.w	$24(a5),$a(a5)                      	; 21476
	addi.w	#$14,$a(a5)                         	; 2147c
	rts	                                    	; 21482

loc_21484:
	clr.w	$a(a5)                              	; 21484
	rts	                                    	; 21488

sub_2148a:
	clr.w	$a(a5)                              	; 2148a
	rts	                                    	; 2148e
	dc.w	$3b52,$0008,$3b6d,$0024,$000a,$066d,$0014,$000a	; 21490
	dc.w	$4e75                               	; 214a0

loc_214a2:
	jmp	fatal_exit                          	; 214a2
