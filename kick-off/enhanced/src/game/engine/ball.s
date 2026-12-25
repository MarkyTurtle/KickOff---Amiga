; ball.s - ball physics, posts, goal and out-of-play detection


ball_reset:
	move.w	#$0,ball_visible                       	; 1ed88
	move.l	#$0,ball_vx                         	; 1ed90
	move.l	#$0,ball_vy                         	; 1ed9a
	move.l	#$0,ball_vz                         	; 1eda4
	move.l	#$1c80000,ball_x                    	; 1edae
	move.l	#$2b80000,ball_y                    	; 1edb8
	move.l	#$0,ball_z                          	; 1edc2
	move.l	#$0,ball_blit                       	; 1edcc
	move.l	#$0,shadow_blit                       	; 1edd6
	move.w	#$0,ball_out_state                  	; 1ede0
	clr.l	ball_swerve                         	; 1ede8
	move.w	#$ffff,in_goal_timer                    	; 1edee
	rts	                                    	; 1edf6

; ball drawn at y - z/2, shadow offset right by z/2; larger frames when high
ball_draw:
	move.w	#$ffff,ball_visible                    	; 1edf8
	lea.l	ball_blit,a3                        	; 1ee00
	jsr	xor_erase                           	; 1ee06
	lea.l	shadow_blit,a3                        	; 1ee0c
	jsr	xor_erase                           	; 1ee12
	move.l	ball_x,d0                           	; 1ee18
	move.l	ball_y,d1                           	; 1ee1e
	move.l	draw_offset_x,d3                        	; 1ee24
	andi.l	#$ffff0000,d3                       	; 1ee2a
	sub.l	d3,d0                               	; 1ee30
	swap	d0                                  	; 1ee32
	move.w	d0,d4                               	; 1ee34
	move.l	draw_offset_y,d3                        	; 1ee36
	andi.l	#$ffff0000,d3                       	; 1ee3c
	sub.l	d3,d1                               	; 1ee42
	swap	d1                                  	; 1ee44
	move.w	d1,d5                               	; 1ee46
	move.l	ball_z,d3                           	; 1ee48
	asr.l	#$8,d3                              	; 1ee4e
	asr.l	#$8,d3                              	; 1ee50
	asr.l	#$1,d3                              	; 1ee52
	add.w	d3,d0                               	; 1ee54
	move.w	ball_z,d3                           	; 1ee56
	asr.w	#$1,d3                              	; 1ee5c
	sub.w	d3,d1                               	; 1ee5e
	move.w	d0,d6                               	; 1ee60
	sub.w	d4,d6                               	; 1ee62
	cmpi.w	#$4,d6                              	; 1ee64
	blt.w	loc_1eeb2                           	; 1ee68
	move.w	#$d0,d3                             	; 1ee6c
	subi.w	#$8,d0                              	; 1ee70
	subi.w	#$8,d1                              	; 1ee74
	jsr	ball_draw_xor                       	; 1ee78
	lea.l	ball_blit,a3                        	; 1ee7e
	move.w	d4,d0                               	; 1ee84
	move.w	d5,d1                               	; 1ee86
	move.w	ball_z,d3                           	; 1ee88
	asr.w	#$1,d3                              	; 1ee8e
	sub.w	d3,d1                               	; 1ee90
	asr.w	#$4,d3                              	; 1ee92
	cmpi.w	#$4,d3                              	; 1ee94
	blt.w	loc_1ee9e                           	; 1ee98
	moveq	#3,d3                               	; 1ee9c

loc_1ee9e:
	addi.w	#$cc,d3                             	; 1ee9e
	subi.w	#$8,d0                              	; 1eea2
	subi.w	#$8,d1                              	; 1eea6
	jsr	ball_draw_xor                       	; 1eeaa
	rts	                                    	; 1eeb0

loc_1eeb2:
	clr.l	(a3)                                	; 1eeb2
	lea.l	ball_blit,a3                        	; 1eeb4
	move.w	d4,d0                               	; 1eeba
	move.w	d5,d1                               	; 1eebc
	move.w	ball_z,d3                           	; 1eebe
	asr.w	#$1,d3                              	; 1eec4
	sub.w	d3,d1                               	; 1eec6
	move.w	#$c8,d3                             	; 1eec8
	add.w	d6,d3                               	; 1eecc
	subi.w	#$8,d0                              	; 1eece
	subi.w	#$8,d1                              	; 1eed2
	jsr	ball_draw_xor                       	; 1eed6
	rts	                                    	; 1eedc

; Removes the ball and its shadow, and stops drawing them
ball_hide:
	lea.l	ball_blit,a3                        	; 1eede
	jsr	xor_erase                           	; 1eee4
	lea.l	shadow_blit,a3                        	; 1eeea
	jsr	xor_erase                           	; 1eef0
	clr.w	ball_visible                           	; 1eef6
	clr.l	ball_blit                           	; 1eefc
	clr.l	shadow_blit                           	; 1ef02
	rts	                                    	; 1ef08

; swerve added to vy and decays 1/16 per frame; gravity $D84; drag 1/128 towards wind (airborne) or 0 (on ground)
ball_move:
	tst.l	ball_swerve                         	; 1ef0a
	beq.w	loc_1ef32                           	; 1ef10
	move.l	ball_swerve,d0                      	; 1ef14
	add.l	d0,ball_vy                          	; 1ef1a
	asr.l	#$4,d0                              	; 1ef20
	sub.l	d0,ball_swerve                      	; 1ef22
	subi.l	#$1,ball_swerve                     	; 1ef28

loc_1ef32:
	subi.l	#$d84,ball_vz                       	; 1ef32
	move.l	ball_vx,d0                          	; 1ef3c
	move.l	ball_vy,d1                          	; 1ef42
	move.l	ball_vz,d2                          	; 1ef48
	move.l	wind_x,d4                           	; 1ef4e
	move.l	wind_y,d5                           	; 1ef54
	cmpi.w	#$4,ball_z                          	; 1ef5a
	bgt.w	loc_1ef6a                           	; 1ef62
	clr.l	d4                                  	; 1ef66
	clr.l	d5                                  	; 1ef68

loc_1ef6a:
	move.l	d4,d3                               	; 1ef6a
	sub.l	d0,d3                               	; 1ef6c
	asr.l	#$7,d3                              	; 1ef6e
	add.l	d3,d0                               	; 1ef70
	move.l	d5,d3                               	; 1ef72
	sub.l	d1,d3                               	; 1ef74
	asr.l	#$7,d3                              	; 1ef76
	add.l	d3,d1                               	; 1ef78
	move.l	#$0,d3                              	; 1ef7a
	sub.l	d2,d3                               	; 1ef80
	asr.l	#$7,d3                              	; 1ef82
	add.l	d3,d2                               	; 1ef84
	add.l	d2,ball_z                           	; 1ef86
	bpl.w	ball_move_x                           	; 1ef8c
		; bounce: vz = -vz * 3/4, vx and vy lose 1/32
	neg.l	d2                                  	; 1ef90
	move.l	d2,d3                               	; 1ef92
	asl.l	#$1,d3                              	; 1ef94
	swap	d3                                  	; 1ef96
	tst.w	d3                                  	; 1ef98
	beq.w	loc_1efbc                           	; 1ef9a
	lea.l	sound_bounce,a2                        	; 1ef9e
	cmpi.w	#$4,d3                              	; 1efa4
	blt.w	loc_1efae                           	; 1efa8
	moveq	#3,d3                               	; 1efac

loc_1efae:
	addq.w	#$1,d3                              	; 1efae
	move.w	d3,sound_bounce                        	; 1efb0
	jsr	sfx_ch0_if_free                     	; 1efb6

loc_1efbc:
	add.l	d2,ball_z                           	; 1efbc
	move.l	d2,d3                               	; 1efc2
	asr.l	#$2,d3                              	; 1efc4
	sub.l	d3,d2                               	; 1efc6
	move.l	d0,d3                               	; 1efc8
	asr.l	#$5,d3                              	; 1efca
	sub.l	d3,d0                               	; 1efcc
	move.l	d1,d3                               	; 1efce
	asr.l	#$5,d3                              	; 1efd0
	sub.l	d3,d1                               	; 1efd2

; Sideways, and out over a side line
ball_move_x:
	add.l	d0,ball_x                           	; 1efd4
	cmpi.w	#$390,ball_x                        	; 1efda
	bcs.w	loc_1f012                           	; 1efe2
	tst.w	ball_out_state                      	; 1efe6
	bne.w	ball_move_y                           	; 1efec
	move.w	#$1,ball_out_state                  	; 1eff0
	move.w	ball_x,ball_out_x                    	; 1eff8
	move.w	ball_y,ball_out_y                    	; 1f002
	jmp	ball_move_y                           	; 1f00c

loc_1f012:
	cmpi.w	#$1,ball_out_state                  	; 1f012
	bne.w	ball_move_y                           	; 1f01a
	clr.w	ball_out_state                      	; 1f01e

; Lengthways, and over a goal line: goal, frame of the goal, net, or out
ball_move_y:
	add.l	d1,ball_y                           	; 1f024
	cmpi.w	#$570,ball_y                        	; 1f02a
	bcs.w	loc_1f2f8                           	; 1f032
	cmpi.w	#$3,ball_out_state                  	; 1f036
	beq.w	ball_in_net                           	; 1f03e
	cmpi.w	#$4,ball_out_state                  	; 1f042
	beq.w	ball_in_net                           	; 1f04a
	cmpi.w	#$2,ball_out_state                  	; 1f04e
	beq.w	ball_behind_goal                           	; 1f056
	tst.w	in_goal_timer                           	; 1f05a
	ble.w	loc_1f070                           	; 1f060
	subi.w	#$1,in_goal_timer                       	; 1f064
	bra.w	ball_store_speed                           	; 1f06c

loc_1f070:
	cmpi.w	#$194,ball_x                        	; 1f070
	blt.w	ball_over_goal_line                           	; 1f078
	cmpi.w	#$1fc,ball_x                        	; 1f07c
	bgt.w	ball_over_goal_line                           	; 1f084
	cmpi.w	#$24,ball_z                         	; 1f088
	bgt.w	ball_over_goal_line                           	; 1f090
	tst.w	ball_y                              	; 1f094
	bmi.w	loc_1f0b8                           	; 1f09a
	cmpi.w	#$58c,ball_y                        	; 1f09e
	bgt.w	ball_over_goal_line                           	; 1f0a6
	tst.w	in_goal_timer                           	; 1f0aa
	bmi.w	ball_hit_frame                           	; 1f0b0
	bra.w	loc_1f0ce                           	; 1f0b4

loc_1f0b8:
	cmpi.w	#$ffe4,ball_y                       	; 1f0b8
	blt.w	ball_over_goal_line                           	; 1f0c0
	tst.w	in_goal_timer                           	; 1f0c4
	bmi.w	ball_hit_frame                           	; 1f0ca

loc_1f0ce:
	cmpi.w	#$19c,ball_x                        	; 1f0ce
	ble.w	loc_1f104                           	; 1f0d6
	cmpi.w	#$1f4,ball_x                        	; 1f0da
	bge.w	loc_1f104                           	; 1f0e2
	cmpi.w	#$1c,ball_z                         	; 1f0e6
	bge.w	loc_1f0f6                           	; 1f0ee
	bra.w	ball_goal                           	; 1f0f2

loc_1f0f6:
	neg.l	d2                                  	; 1f0f6
	add.l	d2,ball_z                           	; 1f0f8
	asr.l	#$1,d2                              	; 1f0fe
	bra.w	ball_over_goal_line                           	; 1f100

loc_1f104:
	neg.l	d0                                  	; 1f104
	add.l	d0,ball_x                           	; 1f106
	asr.l	#$1,d0                              	; 1f10c
	bra.w	ball_over_goal_line                           	; 1f10e

; post and bar: reflect using the angle table at $2A858 (sin,cos * 10000), then halve all speeds
ball_hit_frame:
	move.w	#$5,in_goal_timer                       	; 1f112
	cmpi.w	#$1c,ball_z                         	; 1f11a
	bgt.w	ball_hit_bar                           	; 1f122
	cmpi.w	#$19c,ball_x                        	; 1f126
	ble.w	loc_1f14c                           	; 1f12e
	cmpi.w	#$1f4,ball_x                        	; 1f132
	blt.w	ball_hit_bar                           	; 1f13a
	move.w	ball_x,d3                           	; 1f13e
	subi.w	#$1f4,d3                            	; 1f144
	bra.w	loc_1f156                           	; 1f148

loc_1f14c:
	move.w	ball_x,d3                           	; 1f14c
	subi.w	#$194,d3                            	; 1f152

loc_1f156:
	lea.l	sound_post,a2                        	; 1f156
	jsr	sfx_ch0_if_free                     	; 1f15c
	lea.l	post_angles,a2                        	; 1f162
	lsl.w	#$2,d3                              	; 1f168
	move.l	d0,d4                               	; 1f16a
	asr.l	#$6,d4                              	; 1f16c
	muls.w	(a2,d3.w),d4                        	; 1f16e
	move.l	d1,d5                               	; 1f172
	asr.l	#$6,d5                              	; 1f174
	muls.w	$2(a2,d3.w),d5                      	; 1f176
	add.l	d4,d5                               	; 1f17a
	divs.w	#$2710,d5                           	; 1f17c
	ext.l	d5                                  	; 1f180
	asl.l	#$6,d5                              	; 1f182
	move.l	d5,d0                               	; 1f184
	move.l	d1,d4                               	; 1f186
	asr.l	#$6,d4                              	; 1f188
	muls.w	(a2,d3.w),d4                        	; 1f18a
	move.l	d0,d5                               	; 1f18e
	asr.l	#$6,d5                              	; 1f190
	muls.w	$2(a2,d3.w),d5                      	; 1f192
	sub.l	d4,d5                               	; 1f196
	divs.w	#$2710,d5                           	; 1f198
	ext.l	d5                                  	; 1f19c
	asl.l	#$6,d5                              	; 1f19e
	move.l	d5,d1                               	; 1f1a0
	tst.w	ball_y                              	; 1f1a2
	bpl.w	loc_1f1ae                           	; 1f1a8
	neg.l	d0                                  	; 1f1ac

loc_1f1ae:
	move.l	d0,d3                               	; 1f1ae
	asr.l	#$1,d3                              	; 1f1b0
	sub.l	d3,d0                               	; 1f1b2
	move.l	d1,d3                               	; 1f1b4
	asr.l	#$1,d3                              	; 1f1b6
	sub.l	d3,d1                               	; 1f1b8
	move.l	d2,d3                               	; 1f1ba
	asr.l	#$1,d3                              	; 1f1bc
	sub.l	d3,d2                               	; 1f1be
	bra.w	ball_store_speed                           	; 1f1c0

; Between height 28 and 36: off the bar. The angle comes from post_angles by the height
ball_hit_bar:
	cmpi.w	#$1c,ball_z                         	; 1f1c4
	blt.w	ball_goal                           	; 1f1cc
	move.w	ball_z,d3                           	; 1f1d0
	subi.w	#$1c,d3                             	; 1f1d6
	lea.l	sound_post,a2                        	; 1f1da
	jsr	sfx_ch0_if_free                     	; 1f1e0
	lea.l	post_angles,a2                        	; 1f1e6
	lsl.w	#$2,d3                              	; 1f1ec
	move.l	d2,d4                               	; 1f1ee
	asr.l	#$6,d4                              	; 1f1f0
	muls.w	(a2,d3.w),d4                        	; 1f1f2
	move.l	d1,d5                               	; 1f1f6
	asr.l	#$6,d5                              	; 1f1f8
	muls.w	$2(a2,d3.w),d5                      	; 1f1fa
	add.l	d4,d5                               	; 1f1fe
	divs.w	#$2710,d5                           	; 1f200
	ext.l	d5                                  	; 1f204
	asl.l	#$6,d5                              	; 1f206
	move.l	d5,d2                               	; 1f208
	move.l	d1,d4                               	; 1f20a
	asr.l	#$6,d4                              	; 1f20c
	muls.w	(a2,d3.w),d4                        	; 1f20e
	move.l	d2,d5                               	; 1f212
	asr.l	#$6,d5                              	; 1f214
	muls.w	$2(a2,d3.w),d5                      	; 1f216
	sub.l	d4,d5                               	; 1f21a
	divs.w	#$2710,d5                           	; 1f21c
	ext.l	d5                                  	; 1f220
	asl.l	#$6,d5                              	; 1f222
	move.l	d5,d1                               	; 1f224
	tst.w	ball_y                              	; 1f226
	bpl.w	loc_1f232                           	; 1f22c
	neg.l	d2                                  	; 1f230

loc_1f232:
	move.l	d0,d3                               	; 1f232
	asr.l	#$1,d3                              	; 1f234
	sub.l	d3,d0                               	; 1f236
	move.l	d1,d3                               	; 1f238
	asr.l	#$1,d3                              	; 1f23a
	sub.l	d3,d1                               	; 1f23c
	move.l	d2,d3                               	; 1f23e
	asr.l	#$1,d3                              	; 1f240
	sub.l	d3,d2                               	; 1f242
	bra.w	ball_store_speed                           	; 1f244

; ball over the line between posts and under the bar = goal
ball_goal:
	tst.w	ball_y                              	; 1f248
	bpl.w	loc_1f25e                           	; 1f24e
	move.w	#$3,ball_out_state                  	; 1f252
	bra.w	loc_1f266                           	; 1f25a

loc_1f25e:
	move.w	#$4,ball_out_state                  	; 1f25e

loc_1f266:
	tst.w	ends_swapped                           	; 1f266
	beq.w	ball_store_speed                           	; 1f26c
	eori.w	#$7,ball_out_state                  	; 1f270
	bra.w	ball_store_speed                           	; 1f278

; Out for a goal kick or a corner. Notes where
ball_over_goal_line:
	tst.w	ball_out_state                      	; 1f27c
	bne.w	ball_store_speed                           	; 1f282
	move.w	#$2,ball_out_state                  	; 1f286
	move.w	ball_x,ball_out_x                    	; 1f28e
	move.w	ball_y,ball_out_y                    	; 1f298
	bra.w	ball_store_speed                           	; 1f2a2

; After a goal: the net slows and stops it
ball_in_net:
	cmpi.w	#$ffec,ball_y                       	; 1f2a6
	bgt.w	loc_1f2ba                           	; 1f2ae
	asr.l	#$1,d0                              	; 1f2b2
	clr.l	d1                                  	; 1f2b4
	bra.w	loc_1f2ca                           	; 1f2b6

loc_1f2ba:
	cmpi.w	#$582,ball_y                        	; 1f2ba
	blt.w	loc_1f2ca                           	; 1f2c2
	asr.l	#$1,d0                              	; 1f2c6
	clr.l	d1                                  	; 1f2c8

loc_1f2ca:
	cmpi.w	#$19c,ball_x                        	; 1f2ca
	blt.w	loc_1f2e2                           	; 1f2d2
	cmpi.w	#$1f4,ball_x                        	; 1f2d6
	blt.w	loc_1f2e6                           	; 1f2de

loc_1f2e2:
	clr.l	d0                                  	; 1f2e2
	asr.l	#$1,d1                              	; 1f2e4

loc_1f2e6:
	cmpi.w	#$1c,ball_z                         	; 1f2e6
	blt.w	ball_store_speed                           	; 1f2ee
	neg.l	d2                                  	; 1f2f2
	bra.w	ball_store_speed                           	; 1f2f4

loc_1f2f8:
	move.w	#$ffff,in_goal_timer                    	; 1f2f8
	cmpi.w	#$2,ball_out_state                  	; 1f300
	bne.w	ball_store_speed                           	; 1f308
	clr.w	ball_out_state                      	; 1f30c
	bra.w	ball_store_speed                           	; 1f312

; Out, and behind the goal: may land on the net from outside
ball_behind_goal:
	cmpi.w	#$ffe8,ball_y                       	; 1f316
	blt.w	ball_store_speed                           	; 1f31e
	cmpi.w	#$588,ball_y                        	; 1f322
	bgt.w	ball_store_speed                           	; 1f32a
	cmpi.w	#$194,ball_x                        	; 1f32e
	blt.w	ball_store_speed                           	; 1f336
	cmpi.w	#$1fc,ball_x                        	; 1f33a
	bgt.w	ball_store_speed                           	; 1f342
	cmpi.w	#$24,ball_z                         	; 1f346
	bgt.w	ball_store_speed                           	; 1f34e
	cmpi.w	#$20,ball_z                         	; 1f352
	bgt.w	loc_1f376                           	; 1f35a
	cmpi.w	#$19c,ball_x                        	; 1f35e
	blt.w	loc_1f3a0                           	; 1f366
	cmpi.w	#$1f4,ball_x                        	; 1f36a
	bgt.w	loc_1f3a0                           	; 1f372

loc_1f376:
	sub.l	d2,ball_z                           	; 1f376
	neg.l	d2                                  	; 1f37c
	asr.l	#$2,d2                              	; 1f37e
	cmpi.w	#$2b8,ball_y                        	; 1f380
	bgt.w	loc_1f396                           	; 1f388
	subi.l	#$4e20,d1                           	; 1f38c
	bra.w	ball_store_speed                           	; 1f392

loc_1f396:
	addi.l	#$4e20,d1                           	; 1f396
	bra.w	ball_store_speed                           	; 1f39c

loc_1f3a0:
	sub.l	d0,ball_x                           	; 1f3a0
	neg.l	d0                                  	; 1f3a6
	asr.l	#$2,d0                              	; 1f3a8

; Stores the new speed, draws the ball, then checks the boards
ball_store_speed:
	move.l	d0,ball_vx                          	; 1f3aa
	move.l	d1,ball_vy                          	; 1f3b0
	move.l	d2,ball_vz                          	; 1f3b6
	tst.w	ball_visible                           	; 1f3bc
	beq.w	ball_find_zone                           	; 1f3c2
	jsr	ball_draw(pc)                       	; 1f3c6
	jsr	ball_hit_boards                           	; 1f3ca

; direction and speed, then the pitch zone: x/304 * 4 + y/348, 3 columns by 4 rows
ball_find_zone:
	moveq	#0,d4                               	; 1f3d0
	move.w	ball_vx,d2                          	; 1f3d2
	move.w	ball_vy,d3                          	; 1f3d8
	move.w	d2,d0                               	; 1f3de
	move.w	d3,d1                               	; 1f3e0
	tst.w	d2                                  	; 1f3e2
	bpl.w	loc_1f3ea                           	; 1f3e4
	neg.w	d2                                  	; 1f3e8

loc_1f3ea:
	tst.w	d3                                  	; 1f3ea
	bpl.w	loc_1f3f2                           	; 1f3ec
	neg.w	d3                                  	; 1f3f0

loc_1f3f2:
	asl.w	#$1,d2                              	; 1f3f2
	cmp.w	d3,d2                               	; 1f3f4
	bge.w	loc_1f408                           	; 1f3f6
	tst.w	d1                                  	; 1f3fa
	ble.w	loc_1f436                           	; 1f3fc
	moveq	#4,d4                               	; 1f400
	jmp	loc_1f436                           	; 1f402

loc_1f408:
	asr.w	#$1,d2                              	; 1f408
	asl.w	#$1,d3                              	; 1f40a
	cmp.w	d2,d3                               	; 1f40c
	bge.w	loc_1f422                           	; 1f40e
	moveq	#2,d4                               	; 1f412
	tst.w	d0                                  	; 1f414
	bge.w	loc_1f436                           	; 1f416
	moveq	#6,d4                               	; 1f41a
	jmp	loc_1f436                           	; 1f41c

loc_1f422:
	moveq	#1,d4                               	; 1f422
	tst.w	d0                                  	; 1f424
	bge.w	loc_1f42c                           	; 1f426
	moveq	#7,d4                               	; 1f42a

loc_1f42c:
	tst.w	d1                                  	; 1f42c
	ble.w	loc_1f436                           	; 1f42e
	eori.w	#$2,d4                              	; 1f432

loc_1f436:
	move.w	d4,ball_direction                        	; 1f436
	move.l	ball_vx,d0                          	; 1f43c
	asr.l	#$8,d0                              	; 1f442
	move.l	ball_vy,d1                          	; 1f444
	asr.l	#$8,d1                              	; 1f44a
	muls.w	d0,d0                               	; 1f44c
	muls.w	d1,d1                               	; 1f44e
	add.l	d0,d1                               	; 1f450
	move.l	d1,ball_speed_sq                        	; 1f452
	move.w	ball_x,d0                           	; 1f458
	ext.l	d0                                  	; 1f45e
	divs.w	#$130,d0                            	; 1f460
	tst.w	d0                                  	; 1f464
	bge.w	loc_1f46c                           	; 1f466
	moveq	#0,d0                               	; 1f46a

loc_1f46c:
	cmpi.w	#$3,d0                              	; 1f46c
	blt.w	loc_1f476                           	; 1f470
	moveq	#2,d0                               	; 1f474

loc_1f476:
	asl.w	#$2,d0                              	; 1f476
	move.w	ball_y,d1                           	; 1f478
	ext.l	d1                                  	; 1f47e
	divs.w	#$15c,d1                            	; 1f480
	tst.w	d1                                  	; 1f484
	bge.w	loc_1f48c                           	; 1f486
	moveq	#0,d1                               	; 1f48a

loc_1f48c:
	cmpi.w	#$4,d1                              	; 1f48c
	blt.w	loc_1f496                           	; 1f490
	moveq	#3,d1                               	; 1f494

loc_1f496:
	add.w	d1,d0                               	; 1f496
	move.w	d0,ball_zone                        	; 1f498
	moveq	#0,d2                               	; 1f49e
	move.w	ball_x,d0                           	; 1f4a0
	move.w	d0,ball_line_x2                        	; 1f4a6
	move.w	ball_y,d1                           	; 1f4ac
	cmpi.w	#$2b8,d1                            	; 1f4b2
	blt.w	loc_1f4c4                           	; 1f4b6
	move.w	#$570,d1                            	; 1f4ba
	sub.w	ball_y,d1                           	; 1f4be

loc_1f4c4:
	add.w	d1,d0                               	; 1f4c4
	move.w	d0,ball_line_x1                        	; 1f4c6
	sub.w	d1,d0                               	; 1f4cc
	sub.w	d1,d0                               	; 1f4ce
	move.w	d0,ball_line_x3                        	; 1f4d0
	rts	                                    	; 1f4d6

; advertising boards and stand behind the pitch
ball_hit_boards:
	move.w	ball_x,d2                           	; 1f4d8
	move.w	ball_y,d3                           	; 1f4de
	cmpi.w	#$8,ball_z                          	; 1f4e4
	bgt.w	loc_1f5a0                           	; 1f4ec
	cmpi.w	#$ffcc,d2                           	; 1f4f0
	bgt.w	loc_1f524                           	; 1f4f4
	cmpi.w	#$ffbc,d2                           	; 1f4f8
	blt.w	loc_1f598                           	; 1f4fc
	cmpi.w	#$fff2,d3                           	; 1f500
	blt.w	loc_1f590                           	; 1f504
	cmpi.w	#$580,d3                            	; 1f508
	bgt.w	loc_1f590                           	; 1f50c
	cmpi.w	#$2a4,d3                            	; 1f510
	blt.w	board_left                           	; 1f514
	cmpi.w	#$2cc,d3                            	; 1f518
	bgt.w	board_left                           	; 1f51c
	bra.w	loc_1f590                           	; 1f520

loc_1f524:
	cmpi.w	#$3d0,d2                            	; 1f524
	blt.w	loc_1f548                           	; 1f528
	cmpi.w	#$3e0,d2                            	; 1f52c
	bgt.w	loc_1f598                           	; 1f530
	cmpi.w	#$fff2,d3                           	; 1f534
	blt.w	loc_1f590                           	; 1f538
	cmpi.w	#$580,d3                            	; 1f53c
	bgt.w	loc_1f590                           	; 1f540
	bra.w	board_right                           	; 1f544

loc_1f548:
	cmpi.w	#$ffd2,d3                           	; 1f548
	bgt.w	loc_1f56c                           	; 1f54c
	cmpi.w	#$ffc2,d3                           	; 1f550
	blt.w	loc_1f5b4                           	; 1f554
	cmpi.w	#$ffec,d2                           	; 1f558
	blt.w	loc_1f590                           	; 1f55c
	cmpi.w	#$3b0,d2                            	; 1f560
	bgt.w	loc_1f590                           	; 1f564
	bra.w	board_top                           	; 1f568

loc_1f56c:
	cmpi.w	#$5a0,d3                            	; 1f56c
	blt.w	loc_1f590                           	; 1f570
	cmpi.w	#$5b0,d3                            	; 1f574
	bgt.w	loc_1f5b4                           	; 1f578
	cmpi.w	#$ffec,d2                           	; 1f57c
	blt.w	loc_1f590                           	; 1f580
	cmpi.w	#$3b0,d2                            	; 1f584
	bgt.w	loc_1f590                           	; 1f588
	bra.w	board_bottom                           	; 1f58c

loc_1f590:
	clr.w	hit_board                           	; 1f590
	rts	                                    	; 1f596

loc_1f598:
	move.w	#$ffff,hit_board                    	; 1f598

loc_1f5a0:
	cmpi.w	#$ff94,d2                           	; 1f5a0
	blt.w	wall_side                           	; 1f5a4
	cmpi.w	#$40c,d2                            	; 1f5a8
	bgt.w	wall_side                           	; 1f5ac
	bra.w	loc_1f5ba                           	; 1f5b0

loc_1f5b4:
	clr.w	hit_board                           	; 1f5b4

loc_1f5ba:
	cmpi.w	#$ffc6,d3                           	; 1f5ba
	blt.w	wall_end                           	; 1f5be
	cmpi.w	#$5be,d3                            	; 1f5c2
	bgt.w	wall_end                           	; 1f5c6
	clr.w	hit_outer_wall                           	; 1f5ca
	rts	                                    	; 1f5d0

; Advertising boards. The first touch takes half the speed and turns it into height; later ones push it back a little
board_left:
	addi.l	#$fa0,ball_vx                       	; 1f5d2
	tst.w	hit_board                           	; 1f5dc
	bmi.w	ball_stop                           	; 1f5e2
	bne.w	loc_1f60a                           	; 1f5e6
	addq.w	#$1,hit_board                       	; 1f5ea
	move.l	ball_vx,d0                          	; 1f5f0
	asr.l	#$1,d0                              	; 1f5f6
	sub.l	d0,ball_vx                          	; 1f5f8
	bpl.w	loc_1f604                           	; 1f5fe
	neg.l	d0                                  	; 1f602

loc_1f604:
	add.l	d0,ball_vz                          	; 1f604

loc_1f60a:
	rts	                                    	; 1f60a

; The same on the right
board_right:
	subi.l	#$fa0,ball_vx                       	; 1f60c
	tst.w	hit_board                           	; 1f616
	bmi.w	ball_stop                           	; 1f61c
	bne.w	loc_1f644                           	; 1f620
	addq.w	#$1,hit_board                       	; 1f624
	move.l	ball_vx,d0                          	; 1f62a
	asr.l	#$1,d0                              	; 1f630
	sub.l	d0,ball_vx                          	; 1f632
	bpl.w	loc_1f63e                           	; 1f638
	neg.l	d0                                  	; 1f63c

loc_1f63e:
	add.l	d0,ball_vz                          	; 1f63e

loc_1f644:
	rts	                                    	; 1f644

; Behind the top goal
board_top:
	addi.l	#$fa0,ball_vy                       	; 1f646
	tst.w	hit_board                           	; 1f650
	bne.w	loc_1f67a                           	; 1f656
	addq.w	#$1,hit_board                       	; 1f65a
	move.l	ball_vy,d0                          	; 1f660
	asr.l	#$1,d0                              	; 1f666
	sub.l	d0,ball_vy                          	; 1f668
	bpl.w	loc_1f674                           	; 1f66e
	neg.l	d0                                  	; 1f672

loc_1f674:
	add.l	d0,ball_vz                          	; 1f674

loc_1f67a:
	rts	                                    	; 1f67a

; Behind the bottom goal
board_bottom:
	subi.l	#$fa0,ball_vy                       	; 1f67c
	tst.w	hit_board                           	; 1f686
	bne.w	loc_1f6b0                           	; 1f68c
	addq.w	#$1,hit_board                       	; 1f690
	move.l	ball_vy,d0                          	; 1f696
	asr.l	#$1,d0                              	; 1f69c
	sub.l	d0,ball_vy                          	; 1f69e
	bpl.w	loc_1f6aa                           	; 1f6a4
	neg.l	d0                                  	; 1f6a8

loc_1f6aa:
	add.l	d0,ball_vz                          	; 1f6aa

loc_1f6b0:
	rts	                                    	; 1f6b0

; Stands still
ball_stop:
	clr.l	ball_vx                             	; 1f6b2
	clr.l	ball_vy                             	; 1f6b8
	rts	                                    	; 1f6be

; The wall behind the boards: a quarter of the speed, the other way, once
wall_side:
	tst.w	hit_outer_wall                           	; 1f6c0
	bne.w	loc_1f6e0                           	; 1f6c6
	addq.w	#$1,hit_outer_wall                       	; 1f6ca
	move.l	ball_vx,d0                          	; 1f6d0
	asr.l	#$2,d0                              	; 1f6d6
	neg.l	d0                                  	; 1f6d8
	move.l	d0,ball_vx                          	; 1f6da

loc_1f6e0:
	rts	                                    	; 1f6e0

; The wall behind the goals: stops it
wall_end:
	tst.w	hit_outer_wall                           	; 1f6e2
	bne.w	loc_1f704                           	; 1f6e8
	addq.w	#$1,hit_outer_wall                       	; 1f6ec
	move.l	ball_vx,d0                          	; 1f6f2
	clr.l	ball_vy                             	; 1f6f8
	clr.l	ball_vx                             	; 1f6fe

loc_1f704:
	rts	                                    	; 1f704
	dc.w	$0000                               	; 1f706
