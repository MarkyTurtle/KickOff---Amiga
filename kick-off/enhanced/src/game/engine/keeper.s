; keeper.s - goalkeeper states


keeper_update:
	move.w	pl_action(a5),d0                    	; 25ef4
	bne.w	loc_25f00                           	; 25ef8
	move.w	pl_state(a5),d0                     	; 25efc

loc_25f00:
	lea.l	keeper_state_table,a2               	; 25f00
	lsl.w	#$2,d0                              	; 25f06
	movea.l	(a2,d0.w),a2                        	; 25f08
	jsr	(a2)                                	; 25f0c
	jsr	ball_distance_sq                    	; 25f0e
	move.l	d0,pl_ball_distance(a5)             	; 25f14
	tst.w	pl_no_touch(a5)                     	; 25f18
	ble.w	loc_25f26                           	; 25f1c
	subi.w	#$1,pl_no_touch(a5)                 	; 25f20

loc_25f26:
	rts	                                    	; 25f26

; 54 goalkeeper states
keeper_state_table:
	dc.l	keeper_absent                           	; 25f28
	dc.l	keeper_guard                           	; 25f2c
	dc.l	keeper_our_kick_off                           	; 25f30
	dc.l	keeper_their_kick_off                           	; 25f34
	dc.l	keeper_walk_off                           	; 25f38
	dc.l	keeper_our_throw                           	; 25f3c
	dc.l	keeper_their_throw                           	; 25f40
	dc.l	keeper_bad_state                           	; 25f44
	dc.l	keeper_bad_state                           	; 25f48
	dc.l	keeper_bad_state                           	; 25f4c
	dc.l	keeper_bad_state                           	; 25f50
	dc.l	keeper_bad_state                           	; 25f54
	dc.l	keeper_bad_state                           	; 25f58
	dc.l	keeper_bad_state                           	; 25f5c
	dc.l	keeper_bad_state                           	; 25f60
	dc.l	keeper_bad_state                           	; 25f64
	dc.l	keeper_goal_kick                           	; 25f68
	dc.l	keeper_stand                           	; 25f6c
	dc.l	keeper_goal_kick_run                           	; 25f70
	dc.l	keeper_thrown                           	; 25f74
	dc.l	keeper_carry_ball                           	; 25f78
	dc.l	keeper_our_corner                           	; 25f7c
	dc.l	keeper_their_corner                           	; 25f80
	dc.l	keeper_bad_state                           	; 25f84
	dc.l	keeper_bad_state                           	; 25f88
	dc.l	keeper_bad_state                           	; 25f8c
	dc.l	keeper_our_free_kick                           	; 25f90
	dc.l	keeper_their_free_kick                           	; 25f94
	dc.l	keeper_bad_state                           	; 25f98
	dc.l	keeper_bad_state                           	; 25f9c
	dc.l	keeper_bad_state                           	; 25fa0
	dc.l	keeper_bad_state                           	; 25fa4
	dc.l	keeper_bad_state                           	; 25fa8
	dc.l	keeper_line_up                           	; 25fac
	dc.l	keeper_bad_state                           	; 25fb0
	dc.l	keeper_bad_state                           	; 25fb4
	dc.l	keeper_bad_state                           	; 25fb8
	dc.l	keeper_jump                           	; 25fbc
	dc.l	keeper_land                           	; 25fc0
	dc.l	keeper_land_ball                           	; 25fc4
	dc.l	keeper_bad_state                           	; 25fc8
	dc.l	keeper_bad_state                           	; 25fcc
	dc.l	keeper_bad_state                           	; 25fd0
	dc.l	keeper_penalty_line                           	; 25fd4
	dc.l	keeper_hold_ball                           	; 25fd8
	dc.l	keeper_dive_low                           	; 25fdc
	dc.l	keeper_lie                           	; 25fe0
	dc.l	keeper_dive_low_ball                           	; 25fe4
	dc.l	keeper_dive_high                           	; 25fe8
	dc.l	keeper_dive_high_ball                           	; 25fec
	dc.l	keeper_lie_ball                           	; 25ff0
	dc.l	keeper_crouch                           	; 25ff4
	dc.l	keeper_penalty_guess                           	; 25ff8
	dc.l	keeper_place_ball                           	; 25ffc

; Not a state for the keeper: stops the program
keeper_bad_state:
	jmp	fatal_exit                          	; 26000

; State 0. Not on the pitch
keeper_absent:
	rts	                                    	; 26006

; returns 0 if he holds the ball. Two rolls against his accuracy: miss the first and it goes past or loops off him, miss the second and he parries it
keeper_save_roll:
	jsr	note_ball_owner                     	; 26008
	tst.w	pl_no_touch(a5)                     	; 2600e
	bgt.w	loc_260fa                           	; 26012
	tst.w	foul_flag                           	; 26016
	bne.w	loc_260fa                           	; 2601c
	tst.w	ball_out_state                      	; 26020
	bne.w	loc_260fa                           	; 26026
	jsr	random                              	; 2602a
	move.w	rnd_seed,d0                         	; 26030
	andi.l	#$ffff,d0                           	; 26036
	divu.w	#$6e,d0                             	; 2603c
	swap	d0                                  	; 26040
	cmp.w	pl_skill_accuracy(a5),d0            	; 26042
	bgt.w	loc_26086                           	; 26046
	jsr	random                              	; 2604a
	move.w	rnd_seed,d0                         	; 26050
	andi.l	#$ffff,d0                           	; 26056
	divu.w	#$96,d0                             	; 2605c
	swap	d0                                  	; 26060
	cmp.w	pl_skill_accuracy(a5),d0            	; 26062
	ble.w	loc_260fe                           	; 26066
	lea.l	sound_parry,a2                        	; 2606a
	jsr	sfx_ch0_if_free                     	; 26070
	neg.l	ball_vy                             	; 26076
	asr.w	ball_vy                             	; 2607c
	bra.w	loc_26092                           	; 26082

loc_26086:
	lea.l	sound_beaten,a2                        	; 26086
	jsr	sfx_ch0_if_free                     	; 2608c

loc_26092:
	move.l	ball_vy,d0                          	; 26092
	bpl.w	loc_2609e                           	; 26098
	neg.l	d0                                  	; 2609c

loc_2609e:
	asl.l	#$8,d0                              	; 2609e
	swap	d0                                  	; 260a0
	tst.w	d0                                  	; 260a2
	beq.w	loc_260fa                           	; 260a4
	jsr	random                              	; 260a8
	move.w	rnd_seed,d1                         	; 260ae
	andi.l	#$ffff,d1                           	; 260b4
	divu.w	d0,d1                               	; 260ba
	swap	d1                                  	; 260bc
	asr.w	#$1,d0                              	; 260be
	sub.w	d0,d1                               	; 260c0
	muls.w	#$80,d1                             	; 260c2
	add.l	d1,ball_vx                          	; 260c6
	asr.w	ball_vy                             	; 260cc
	jsr	random                              	; 260d2
	move.w	rnd_seed,d0                         	; 260d8
	andi.l	#$ffff,d0                           	; 260de
	divu.w	#$3e8,d0                            	; 260e4
	swap	d0                                  	; 260e8
	muls.w	#$64,d0                             	; 260ea
	add.l	d0,ball_vz                          	; 260ee
	move.w	#$f,pl_no_touch(a5)                 	; 260f4

loc_260fa:
	moveq	#1,d0                               	; 260fa
	rts	                                    	; 260fc

loc_260fe:
	moveq	#0,d0                               	; 260fe
	rts	                                    	; 26100

; He has it: everybody else goes to states 16 and 17, and he picks a place to carry it to
keeper_has_ball:
	move.l	a5,tm_owner(a0)                     	; 26102
	clr.l	tm_owner(a1)                        	; 26106
	clr.l	ball_vx                             	; 2610a
	clr.l	ball_vy                             	; 26110
	clr.l	ball_vz                             	; 26116
	clr.w	ball_z                              	; 2611c
	move.w	pl_x(a5),ball_x                     	; 26122
	move.w	pl_y(a5),ball_y                     	; 2612a
	move.w	#$10,d0                             	; 26132  state 16: player_our_goal_kick
	movea.l	a0,a2                               	; 26136
	jsr	team_set_state                           	; 26138
	move.w	#$11,d0                             	; 2613e  state 17: player_their_goal_kick
	movea.l	a1,a2                               	; 26142
	jsr	team_set_state                           	; 26144
	jsr	random                              	; 2614a
	move.w	rnd_seed,d0                         	; 26150
	andi.l	#$ffff,d0                           	; 26156
	divu.w	#$3,d0                              	; 2615c
	swap	d0                                  	; 26160
	muls.w	#$b4,d0                             	; 26162
	addi.w	#$114,d0                            	; 26166
	move.w	d0,pl_target_x(a5)                  	; 2616a
	move.w	#$be,pl_target_y(a5)                	; 2616e
	tst.w	tm_end(a0)                          	; 26174
	beq.w	loc_26182                           	; 26178
	move.w	#$4b2,pl_target_y(a5)               	; 2617c

loc_26182:
	jsr	ball_hide                           	; 26182
	move.w	#$ffff,pl_half_heading(a5)          	; 26188
	move.w	#$32,keeper_timer                      	; 2618e
	move.w	#$0,keeper_steps                       	; 26196
	rts	                                    	; 2619e

; State 1. If the ball is within 120 and coming, works out where it will cross and dives, jumps or crouches; otherwise stands on the line between ball and goal, or comes out for a ball within 80 in his area
keeper_guard:
	cmpi.l	#$3840,pl_ball_distance(a5)         	; 261a0
	bgt.w	loc_263b0                           	; 261a8
	move.w	ball_direction,d2                        	; 261ac
	eori.w	#$4,d2                              	; 261b2
	jsr	direction_to_ball                           	; 261b6
	cmp.w	d4,d2                               	; 261bc
	bne.w	loc_263b0                           	; 261be
	cmpi.w	#$38,ball_z                         	; 261c2
	bgt.w	loc_263b0                           	; 261ca
	move.w	ball_vx,d0                          	; 261ce
	muls.w	d0,d0                               	; 261d4
	move.w	ball_vy,d1                          	; 261d6
	muls.w	d1,d1                               	; 261dc
	add.w	d1,d0                               	; 261de
	cmpi.w	#$19,d0                             	; 261e0
	blt.w	loc_263b0                           	; 261e4
	moveq	#0,d0                               	; 261e8
	tst.w	tm_end(a0)                          	; 261ea
	beq.w	loc_261f6                           	; 261ee
	move.w	#$570,d0                            	; 261f2

loc_261f6:
	sub.w	ball_y,d0                           	; 261f6
	move.l	ball_vx,d1                          	; 261fc
	asl.l	#$8,d1                              	; 26202
	swap	d1                                  	; 26204
	muls.w	d1,d0                               	; 26206
	move.l	ball_vy,d1                          	; 26208
	asl.l	#$8,d1                              	; 2620e
	swap	d1                                  	; 26210
	tst.w	d1                                  	; 26212
	beq.w	loc_263b0                           	; 26214
	divs.w	d1,d0                               	; 26218
	bvs.w	loc_263b0                           	; 2621a
	add.w	ball_x,d0                           	; 2621e
	move.w	d0,d1                               	; 26224
	sub.w	pl_x(a5),d1                         	; 26226
	move.w	d1,keeper_slide_speed                        	; 2622a
	cmpi.w	#$18c,d0                            	; 26230
	blt.w	loc_263b0                           	; 26234
	cmpi.w	#$204,d0                            	; 26238
	bgt.w	loc_263b0                           	; 2623c
	move.w	pl_y(a5),d0                         	; 26240
	sub.w	ball_y,d0                           	; 26244
	move.l	ball_vx,d1                          	; 2624a
	asl.l	#$8,d1                              	; 26250
	swap	d1                                  	; 26252
	muls.w	d1,d0                               	; 26254
	move.l	ball_vy,d1                          	; 26256
	asl.l	#$8,d1                              	; 2625c
	swap	d1                                  	; 2625e
	tst.w	d1                                  	; 26260
	beq.w	loc_263b0                           	; 26262
	divs.w	d1,d0                               	; 26266
	bvs.w	loc_263b0                           	; 26268
	add.w	ball_x,d0                           	; 2626c
	sub.w	pl_x(a5),d0                         	; 26272
	cmpi.w	#$40,d0                             	; 26276
	ble.w	loc_26282                           	; 2627a
	move.w	#$40,d0                             	; 2627e

loc_26282:
	cmpi.w	#$ffc0,d0                           	; 26282
	bge.w	loc_2628e                           	; 26286
	move.w	#$ffc0,d0                           	; 2628a

loc_2628e:
	muls.w	#$1388,d0                           	; 2628e
	move.l	d0,keeper_slide_speed                        	; 26292
	move.l	ball_vz,d0                          	; 26298
	asl.l	#$4,d0                              	; 2629e
	add.l	ball_z,d0                           	; 262a0
	swap	d0                                  	; 262a6
	cmpi.w	#$12,d0                             	; 262a8
	bgt.w	loc_26330                           	; 262ac
	move.w	keeper_slide_speed,d0                        	; 262b0
	beq.w	loc_2630a                           	; 262b6
	bmi.w	loc_262d6                           	; 262ba
	move.w	#$1,pl_heading(a5)                  	; 262be
	tst.w	tm_end(a0)                          	; 262c4
	bne.w	loc_262ea                           	; 262c8
	move.w	#$3,pl_heading(a5)                  	; 262cc
	bra.w	loc_262ea                           	; 262d2

loc_262d6:
	move.w	#$7,pl_heading(a5)                  	; 262d6
	tst.w	tm_end(a0)                          	; 262dc
	bne.w	loc_262ea                           	; 262e0
	move.w	#$5,pl_heading(a5)                  	; 262e4

loc_262ea:
	move.w	#$2d,pl_action(a5)                  	; 262ea  state 45: keeper_dive_low
	move.w	#$1,pl_state(a5)                    	; 262f0  state 1: keeper_guard
	clr.w	pl_frame(a5)                        	; 262f6
	move.w	#$ffff,pl_half_heading(a5)          	; 262fa
	clr.w	pl_speed(a5)                        	; 26300
	jmp	keeper_dive_low_draw                           	; 26304

loc_2630a:
	move.w	#$33,pl_state(a5)                   	; 2630a  state 51: keeper_crouch
	move.w	#$0,pl_action(a5)                   	; 26310  no action
	clr.w	pl_frame(a5)                        	; 26316
	move.w	#$ffff,pl_half_heading(a5)          	; 2631a
	clr.w	pl_speed(a5)                        	; 26320
	jsr	face_ball                           	; 26324
	jmp	keeper_run_draw                           	; 2632a

loc_26330:
	move.w	keeper_slide_speed,d0                        	; 26330
	beq.w	loc_2638a                           	; 26336
	bmi.w	loc_26356                           	; 2633a
	move.w	#$1,pl_heading(a5)                  	; 2633e
	tst.w	tm_end(a0)                          	; 26344
	bne.w	loc_2636a                           	; 26348
	move.w	#$3,pl_heading(a5)                  	; 2634c
	bra.w	loc_2636a                           	; 26352

loc_26356:
	move.w	#$7,pl_heading(a5)                  	; 26356
	tst.w	tm_end(a0)                          	; 2635c
	bne.w	loc_2636a                           	; 26360
	move.w	#$5,pl_heading(a5)                  	; 26364

loc_2636a:
	move.w	#$30,pl_action(a5)                  	; 2636a  state 48: keeper_dive_high
	move.w	#$1,pl_state(a5)                    	; 26370  state 1: keeper_guard
	clr.w	pl_frame(a5)                        	; 26376
	move.w	#$ffff,pl_half_heading(a5)          	; 2637a
	clr.w	pl_speed(a5)                        	; 26380
	jmp	keeper_dive_high_draw                           	; 26384

loc_2638a:
	move.w	#$25,pl_action(a5)                  	; 2638a  state 37: keeper_jump
	move.w	#$1,pl_state(a5)                    	; 26390  state 1: keeper_guard
	clr.w	pl_frame(a5)                        	; 26396
	move.w	#$ffff,pl_half_heading(a5)          	; 2639a
	clr.w	pl_speed(a5)                        	; 263a0
	jsr	face_ball                           	; 263a4
	jmp	keeper_jump_draw                           	; 263aa

loc_263b0:
	cmpi.l	#$1900,pl_ball_distance(a5)         	; 263b0
	blt.w	loc_2645a                           	; 263b8

loc_263bc:
	move.w	ball_line_x1,d0                        	; 263bc
	subi.w	#$1c8,d0                            	; 263c2
	bpl.w	loc_263cc                           	; 263c6
	neg.w	d0                                  	; 263ca

loc_263cc:
	move.w	ball_line_x2,d1                        	; 263cc
	subi.w	#$1c8,d1                            	; 263d2
	bpl.w	loc_263dc                           	; 263d6
	neg.w	d1                                  	; 263da

loc_263dc:
	move.w	ball_line_x3,d2                        	; 263dc
	subi.w	#$1c8,d2                            	; 263e2
	bpl.w	loc_263ec                           	; 263e6
	neg.w	d2                                  	; 263ea

loc_263ec:
	cmp.w	d1,d0                               	; 263ec
	blt.w	loc_263fc                           	; 263ee
	cmp.w	d2,d1                               	; 263f2
	blt.w	loc_2640c                           	; 263f4
	bra.w	loc_26416                           	; 263f8

loc_263fc:
	cmp.w	d0,d2                               	; 263fc
	blt.w	loc_26416                           	; 263fe
	move.w	ball_line_x1,d0                        	; 26402
	bra.w	loc_2641c                           	; 26408

loc_2640c:
	move.w	ball_line_x2,d0                        	; 2640c
	bra.w	loc_2641c                           	; 26412

loc_26416:
	move.w	ball_line_x3,d0                        	; 26416

loc_2641c:
	move.w	#$56a,d1                            	; 2641c
	tst.w	tm_end(a0)                          	; 26420
	bne.w	loc_2642c                           	; 26424
	move.w	#$6,d1                              	; 26428

loc_2642c:
	cmpi.w	#$198,d0                            	; 2642c
	bgt.w	loc_26438                           	; 26430
	move.w	#$198,d0                            	; 26434

loc_26438:
	cmpi.w	#$1f8,d0                            	; 26438
	blt.w	loc_26444                           	; 2643c
	move.w	#$1f8,d0                            	; 26440

loc_26444:
	jsr	run_to                              	; 26444
	jmp	keeper_run_draw                           	; 2644a
		; never reached
	dc.w	$426d,$000a                         	; 26450
	jmp	keeper_run_draw                           	; 26454

loc_2645a:
	tst.w	tm_end(a0)                          	; 2645a
	beq.w	loc_26476                           	; 2645e
	move.w	#$564,d1                            	; 26462
	cmpi.w	#$498,ball_y                        	; 26466
	blt.w	loc_263bc                           	; 2646e
	bra.w	loc_26486                           	; 26472

loc_26476:
	move.w	#$c,d1                              	; 26476
	cmpi.w	#$d8,ball_y                         	; 2647a
	bgt.w	loc_263bc                           	; 26482

loc_26486:
	cmpi.w	#$c0,ball_x                         	; 26486
	blt.w	loc_263bc                           	; 2648e
	cmpi.w	#$2d0,ball_x                        	; 26492
	bgt.w	loc_263bc                           	; 2649a
	clr.w	pl_speed(a5)                        	; 2649e
	cmpi.l	#$40,pl_ball_distance(a5)           	; 264a2
	bgt.w	loc_264f0                           	; 264aa
	cmpi.w	#$12,ball_z                         	; 264ae
	bgt.w	loc_264ea                           	; 264b6
	tst.w	pl_no_touch(a5)                     	; 264ba
	bgt.w	loc_264ea                           	; 264be
	jsr	note_ball_owner                     	; 264c2
	tst.w	ball_out_state                      	; 264c8
	bne.w	loc_264ea                           	; 264ce
	tst.w	foul_flag                           	; 264d2
	bne.w	loc_264ea                           	; 264d8
	jsr	keeper_has_ball(pc)                       	; 264dc
	move.w	#$2c,pl_state(a5)                   	; 264e0  state 44: keeper_hold_ball
	clr.w	pl_action(a5)                       	; 264e6

loc_264ea:
	jmp	keeper_run_draw                           	; 264ea

loc_264f0:
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 264f0
	jsr	run_at_ball                           	; 264f6
	jmp	keeper_run_draw                           	; 264fc

; State 2. To his kick-off place
keeper_our_kick_off:
	move.w	pl_our_kick_off_x(a5),d0            	; 26502
	move.w	pl_our_kick_off_y(a5),d1            	; 26506
	jsr	run_to                              	; 2650a
	jmp	keeper_run_draw                           	; 26510

; State 3. The same
keeper_their_kick_off:
	move.w	pl_their_kick_off_x(a5),d0          	; 26516
	move.w	pl_their_kick_off_y(a5),d1          	; 2651a
	jsr	run_to                              	; 2651e
	jmp	keeper_run_draw                           	; 26524

; State 4. Walks to the tunnel
keeper_walk_off:
	move.w	#$fe70,d0                           	; 2652a
	move.w	#$2a8,d1                            	; 2652e
	tst.w	tm_end(a0)                          	; 26532
	bne.w	loc_2653e                           	; 26536
	move.w	#$2c8,d1                            	; 2653a

loc_2653e:
	move.w	#$64,pl_speed(a5)                   	; 2653e
	jsr	run_to                              	; 26544
	jmp	keeper_run_draw                           	; 2654a

; State 5. Formation place during a throw-in
keeper_our_throw:
	jsr	run_to_formation_place                           	; 26550
	jmp	keeper_run_draw                           	; 26556

; State 6. The same
keeper_their_throw:
	jsr	run_to_formation_place                           	; 2655c
	jmp	keeper_run_draw                           	; 26562

; State 16. Our goal kick: waits first
keeper_goal_kick:
	move.w	#$64,keeper_timer                      	; 26568
	move.w	#$35,pl_state(a5)                   	; 26570  state 53: keeper_place_ball
	move.w	#$0,pl_action(a5)                   	; 26576  no action

; State 53. Walks to the ball and puts it on the corner of the goal area
keeper_place_ball:
	move.w	#$15c,d0                            	; 2657c
	cmpi.w	#$1c8,ball_x                        	; 26580
	blt.w	loc_26590                           	; 26588
	move.w	#$234,d0                            	; 2658c

loc_26590:
	move.w	#$c,d1                              	; 26590
	tst.w	tm_end(a0)                          	; 26594
	beq.w	loc_265a0                           	; 26598
	move.w	#$564,d1                            	; 2659c

loc_265a0:
	jsr	run_to                              	; 265a0
	bne.w	loc_26660                           	; 265a6
	subi.w	#$1,keeper_timer                       	; 265aa
	bgt.w	loc_26660                           	; 265b2
	move.w	#$15c,d0                            	; 265b6
	cmpi.w	#$1c8,ball_x                        	; 265ba
	blt.w	loc_265ca                           	; 265c2
	move.w	#$234,d0                            	; 265c6

loc_265ca:
	move.w	#$42,d1                             	; 265ca
	tst.w	tm_end(a0)                          	; 265ce
	beq.w	loc_265da                           	; 265d2
	move.w	#$52e,d1                            	; 265d6

loc_265da:
	move.w	d0,ball_x                           	; 265da
	move.w	d1,ball_y                           	; 265e0
	clr.l	ball_z                              	; 265e6
	clr.l	ball_vx                             	; 265ec
	clr.l	ball_vy                             	; 265f2
	clr.w	ball_vz                             	; 265f8
	jsr	ball_draw                           	; 265fe
	move.w	#$12,pl_state(a5)                   	; 26604  state 18: keeper_goal_kick_run
	clr.w	pl_action(a5)                       	; 2660a
	move.w	#$ffff,pl_half_heading(a5)          	; 2660e
	jsr	keeper_time_wasting                           	; 26614
	jsr	random                              	; 2661a
	move.w	rnd_seed,d0                         	; 26620
	andi.l	#$ffff,d0                           	; 26626
	divu.w	#$96,d0                             	; 2662c
	swap	d0                                  	; 26630
	addi.w	#$64,d0                             	; 26632
	sub.w	pl_speed(a5),d0                     	; 26636
	cmpi.w	#$19,d0                             	; 2663a
	bgt.w	loc_26646                           	; 2663e
	move.w	#$19,d0                             	; 26642

loc_26646:
	move.w	d0,keeper_timer                        	; 26646
	clr.w	pl_frame(a5)                        	; 2664c
	jsr	face_ball                           	; 26650
	clr.w	pl_speed(a5)                        	; 26656
	jmp	keeper_run_draw                           	; 2665a

loc_26660:
	jsr	keeper_time_wasting                           	; 26660
	jmp	keeper_run_draw                           	; 26666

; State 17. Stands
keeper_stand:
	clr.w	pl_speed(a5)                        	; 2666c
	jmp	keeper_run_draw                           	; 26670

; State 18. Runs up and kicks it far
keeper_goal_kick_run:
	subi.w	#$1,keeper_timer                       	; 26676
	bpl.w	loc_266d6                           	; 2667e
	move.w	ball_x,d0                           	; 26682
	move.w	ball_y,d1                           	; 26688
	jsr	run_to                              	; 2668e
	bne.w	loc_266d6                           	; 26694
	clr.l	tm_owner(a1)                        	; 26698
	clr.l	tm_owner(a0)                        	; 2669c
	jsr	note_ball_owner                     	; 266a0
	move.l	a5,last_kicker                        	; 266a6
	jsr	face_goal                           	; 266ac
	move.b	(a6),d0                             	; 266b2
	ext.w	d0                                  	; 266b4
	move.w	d0,pl_heading(a5)                   	; 266b6
	jsr	keeper_kick                         	; 266ba
	move.w	#$d00,pl_frame(a5)                  	; 266c0
	move.w	#$1,pl_state(a5)                    	; 266c6  state 1: keeper_guard
	clr.w	pl_action(a5)                       	; 266cc
	move.w	#$ffff,pl_half_heading(a5)          	; 266d0

loc_266d6:
	jmp	keeper_run_draw                           	; 266d6

; State 19. The throw is over: back to state 1
keeper_thrown:
	tst.w	pl_frame(a5)                        	; 266dc
	bpl.w	loc_26704                           	; 266e0
	move.w	#$1,pl_state(a5)                    	; 266e4  state 1: keeper_guard
	clr.w	pl_action(a5)                       	; 266ea
	clr.w	pl_frame(a5)                        	; 266ee
	move.w	#$ffff,pl_half_heading(a5)          	; 266f2
	jsr	ball_draw                           	; 266f8
	jmp	keeper_run_draw                           	; 266fe

loc_26704:
	jmp	keeper_throw_draw                           	; 26704

; State 20. Two strides, or as far as his place, then throws to a free man, else kicks
keeper_carry_ball:
	cmpi.w	#$2,keeper_steps                       	; 2670a
	blt.w	loc_2671e                           	; 26712
	clr.w	pl_speed(a5)                        	; 26716
	bra.w	loc_26738                           	; 2671a

loc_2671e:
	move.l	pl_x(a5),ball_x                     	; 2671e
	move.l	pl_y(a5),ball_y                     	; 26726
	jsr	run_to_own_target                           	; 2672e
	bne.w	loc_267ec                           	; 26734

loc_26738:
	jsr	face_goal                           	; 26738
	move.b	(a6),d0                             	; 2673e
	ext.w	d0                                  	; 26740
	move.w	d0,pl_heading(a5)                   	; 26742
	jsr	scan_neighbours                     	; 26746
	jsr	keeper_choose_throw                           	; 2674c
	cmpi.w	#$8,d5                              	; 26752
	blt.w	loc_267a0                           	; 26756
	jsr	keeper_kick                         	; 2675a
	move.w	#$d00,pl_frame(a5)                  	; 26760
	move.w	#$1,pl_state(a5)                    	; 26766  state 1: keeper_guard
	clr.w	pl_action(a5)                       	; 2676c
	move.w	#$ffff,pl_half_heading(a5)          	; 26770
	jsr	ball_draw                           	; 26776
	movea.l	a0,a2                               	; 2677c
	move.w	#$1,d0                              	; 2677e  state 1: player_play
	jsr	team_set_state                           	; 26782
	movea.l	a1,a2                               	; 26788
	move.w	#$1,d0                              	; 2678a  state 1: player_play
	jsr	team_set_state                           	; 2678e
	jsr	note_ball_owner                     	; 26794
	jmp	keeper_run_draw                           	; 2679a

loc_267a0:
	jsr	keeper_throw                        	; 267a0
	move.w	#$8,ball_z                          	; 267a6
	movea.l	a0,a2                               	; 267ae
	move.w	#$1,d0                              	; 267b0  state 1: player_play
	jsr	team_set_state                           	; 267b4
	movea.l	a1,a2                               	; 267ba
	move.w	#$1,d0                              	; 267bc  state 1: player_play
	jsr	team_set_state                           	; 267c0
	move.w	#$13,pl_state(a5)                   	; 267c6  state 19: keeper_thrown
	clr.w	pl_action(a5)                       	; 267cc
	move.w	#$ffff,pl_half_heading(a5)          	; 267d0
	clr.w	pl_frame(a5)                        	; 267d6
	jsr	note_ball_owner                     	; 267da
	move.l	a5,last_kicker                        	; 267e0
	jmp	keeper_throw_draw                           	; 267e6

loc_267ec:
	jsr	keeper_time_wasting                           	; 267ec
	jmp	keeper_carry_draw                           	; 267f2

; State 21. Formation place
keeper_our_corner:
	jsr	run_to_formation_place                           	; 267f8
	jmp	keeper_run_draw                           	; 267fe

; State 22. Formation place
keeper_their_corner:
	jsr	run_to_formation_place                           	; 26804
	jmp	keeper_run_draw                           	; 2680a

; State 26. Formation place
keeper_our_free_kick:
	jsr	run_to_formation_place                           	; 26810
	jmp	keeper_run_draw                           	; 26816

; State 27. Formation place
keeper_their_free_kick:
	jsr	run_to_formation_place                           	; 2681c
	jmp	keeper_run_draw                           	; 26822

; State 33. To his place in the line-up
keeper_line_up:
	move.w	pl_line_up_x(a5),d0                 	; 26828
	move.w	pl_line_up_y(a5),d1                 	; 2682c
	jsr	run_to                              	; 26830
	bne.w	loc_26852                           	; 26836
	clr.w	pl_speed(a5)                        	; 2683a
	move.w	#$4,pl_heading(a5)                  	; 2683e
	tst.w	tm_end(a0)                          	; 26844
	beq.w	loc_26852                           	; 26848
	move.w	#$0,pl_heading(a5)                  	; 2684c

loc_26852:
	tst.w	pl_speed(a5)                        	; 26852
	beq.w	loc_26860                           	; 26856
	move.w	#$a0,pl_speed(a5)                   	; 2685a

loc_26860:
	jmp	keeper_run_draw                           	; 26860

; State 37. Jumping: catches the ball between heights 10 and 32
keeper_jump:
	jsr	keeper_slide                           	; 26866
	move.w	pl_frame(a5),d0                     	; 2686c
	bmi.w	loc_268be                           	; 26870
	cmpi.l	#$40,pl_ball_distance(a5)           	; 26874
	bgt.w	loc_268d4                           	; 2687c
	cmpi.w	#$20,ball_z                         	; 26880
	bgt.w	loc_268d4                           	; 26888
	cmpi.w	#$a,ball_z                          	; 2688c
	blt.w	loc_268d4                           	; 26894
	jsr	keeper_save_roll(pc)                	; 26898
	bne.w	loc_268d4                           	; 2689c
	jsr	keeper_has_ball(pc)                       	; 268a0
	move.w	#$27,pl_state(a5)                   	; 268a4  state 39: keeper_land_ball
	clr.w	pl_action(a5)                       	; 268aa
	move.w	#$ffff,pl_half_heading(a5)          	; 268ae
	clr.w	pl_frame(a5)                        	; 268b4
	jmp	keeper_land_ball_draw                           	; 268b8

loc_268be:
	move.w	#$26,pl_action(a5)                  	; 268be  state 38: keeper_land
	move.w	#$ffff,pl_half_heading(a5)          	; 268c4
	clr.w	pl_frame(a5)                        	; 268ca
	jmp	keeper_land_draw                           	; 268ce

loc_268d4:
	jmp	keeper_jump_draw                           	; 268d4

; State 38. Coming down: may still catch it
keeper_land:
	jsr	keeper_slide                           	; 268da
	move.w	pl_frame(a5),d0                     	; 268e0
	bmi.w	loc_2692e                           	; 268e4
	cmpi.l	#$40,pl_ball_distance(a5)           	; 268e8
	bgt.w	loc_26942                           	; 268f0
	cmpi.w	#$20,ball_z                         	; 268f4
	bgt.w	loc_26942                           	; 268fc
	cmpi.w	#$a,ball_z                          	; 26900
	blt.w	loc_26942                           	; 26908
	jsr	keeper_save_roll(pc)                	; 2690c
	bne.w	loc_26942                           	; 26910
	jsr	keeper_has_ball(pc)                       	; 26914
	move.w	#$27,pl_state(a5)                   	; 26918  state 39: keeper_land_ball
	clr.w	pl_action(a5)                       	; 2691e
	move.w	#$ffff,pl_half_heading(a5)          	; 26922
	jmp	keeper_land_ball_draw                           	; 26928

loc_2692e:
	clr.w	pl_action(a5)                       	; 2692e
	move.w	#$ffff,pl_half_heading(a5)          	; 26932
	clr.w	pl_frame(a5)                        	; 26938
	jmp	keeper_run_draw                           	; 2693c

loc_26942:
	jmp	keeper_land_draw                           	; 26942

; State 39. Coming down with the ball
keeper_land_ball:
	jsr	keeper_slide                           	; 26948
	move.w	pl_frame(a5),d0                     	; 2694e
	bmi.w	loc_2696c                           	; 26952
	move.l	pl_x(a5),ball_x                     	; 26956
	move.l	pl_y(a5),ball_y                     	; 2695e
	jmp	keeper_land_ball_draw                           	; 26966

loc_2696c:
	clr.w	pl_action(a5)                       	; 2696c
	move.w	#$2c,pl_state(a5)                   	; 26970  state 44: keeper_hold_ball
	move.w	#$32,keeper_timer                      	; 26976
	move.w	#$ffff,pl_half_heading(a5)          	; 2697e
	clr.w	pl_frame(a5)                        	; 26984
	jmp	keeper_carry_draw                           	; 26988

; State 43. To the middle of his line
keeper_penalty_line:
	tst.w	tm_end(a0)                          	; 2698e
	bne.w	loc_269a2                           	; 26992
	move.w	#$1c8,d0                            	; 26996
	move.w	#$2,d1                              	; 2699a
	bra.w	loc_269aa                           	; 2699e

loc_269a2:
	move.w	#$1c8,d0                            	; 269a2
	move.w	#$56e,d1                            	; 269a6

loc_269aa:
	jsr	run_to                              	; 269aa
	bne.w	loc_269c4                           	; 269b0
	clr.w	pl_frame(a5)                        	; 269b4
	tst.l	tm_joystick(a0)                     	; 269b8
	beq.w	loc_269c4                           	; 269bc
	move.l	a5,tm_controlled(a0)                	; 269c0

loc_269c4:
	jmp	keeper_run_draw                           	; 269c4

; State 44. Holds it a moment, then state 20 to get rid of it
keeper_hold_ball:
	subi.w	#$1,keeper_timer                       	; 269ca
	bgt.w	loc_269ea                           	; 269d2
	tst.w	practice_penalties                           	; 269d6
	bne.w	loc_269ea                           	; 269dc
	move.w	#$14,pl_state(a5)                   	; 269e0  state 20: keeper_carry_ball
	clr.w	pl_action(a5)                       	; 269e6

loc_269ea:
	move.w	#$0,pl_heading(a5)                  	; 269ea
	tst.w	tm_end(a0)                          	; 269f0
	bne.w	loc_269fe                           	; 269f4
	move.w	#$4,pl_heading(a5)                  	; 269f8

loc_269fe:
	clr.w	pl_speed(a5)                        	; 269fe
	move.l	pl_x(a5),ball_x                     	; 26a02
	move.l	pl_y(a5),ball_y                     	; 26a0a
	jmp	keeper_carry_draw                           	; 26a12

; State 45. Diving low: catches the ball below height 18
keeper_dive_low:
	move.w	pl_frame(a5),d0                     	; 26a18
	bmi.w	loc_26a60                           	; 26a1c
	jsr	keeper_slide                           	; 26a20
	cmpi.l	#$40,pl_ball_distance(a5)           	; 26a26
	bgt.w	loc_26a5a                           	; 26a2e
	cmpi.w	#$12,ball_z                         	; 26a32
	bgt.w	loc_26a5a                           	; 26a3a
	jsr	keeper_save_roll(pc)                	; 26a3e
	bne.w	loc_26a5a                           	; 26a42
	jsr	keeper_has_ball(pc)                       	; 26a46
	move.w	#$2f,pl_state(a5)                   	; 26a4a  state 47: keeper_dive_low_ball
	clr.w	pl_action(a5)                       	; 26a50
	move.w	#$ffff,pl_half_heading(a5)          	; 26a54

loc_26a5a:
	jmp	keeper_dive_low_draw                           	; 26a5a

loc_26a60:
	move.w	#$2e,pl_action(a5)                  	; 26a60  state 46: keeper_lie
	move.w	#$19,keeper_timer                      	; 26a66
	jmp	keeper_dive_low_draw                           	; 26a6e

; State 46. On the ground after a dive
keeper_lie:
	jsr	keeper_slide                           	; 26a74
	cmpi.l	#$40,pl_ball_distance(a5)           	; 26a7a
	bgt.w	loc_26aae                           	; 26a82
	cmpi.w	#$8,ball_z                          	; 26a86
	bgt.w	loc_26aae                           	; 26a8e
	jsr	keeper_save_roll(pc)                	; 26a92
	bne.w	loc_26aae                           	; 26a96
	jsr	keeper_has_ball(pc)                       	; 26a9a
	move.w	#$32,pl_state(a5)                   	; 26a9e  state 50: keeper_lie_ball
	clr.w	pl_action(a5)                       	; 26aa4
	jmp	keeper_dive_low_ball_draw                           	; 26aa8

loc_26aae:
	subi.w	#$1,keeper_timer                       	; 26aae
	bgt.w	loc_26ad8                           	; 26ab6
	tst.w	practice_penalties                           	; 26aba
	bne.w	loc_26ad8                           	; 26ac0
	clr.w	pl_action(a5)                       	; 26ac4
	move.w	#$ffff,pl_half_heading(a5)          	; 26ac8
	clr.w	pl_frame(a5)                        	; 26ace
	jmp	keeper_run_draw                           	; 26ad2

loc_26ad8:
	jmp	keeper_dive_low_draw                           	; 26ad8

; State 47. Diving low with the ball
keeper_dive_low_ball:
	jsr	keeper_slide                           	; 26ade
	move.w	pl_frame(a5),d0                     	; 26ae4
	bmi.w	loc_26b02                           	; 26ae8
	move.l	pl_x(a5),ball_x                     	; 26aec
	move.l	pl_y(a5),ball_y                     	; 26af4
	jmp	keeper_dive_low_ball_draw                           	; 26afc

loc_26b02:
	move.w	#$32,pl_state(a5)                   	; 26b02  state 50: keeper_lie_ball
	clr.w	pl_action(a5)                       	; 26b08
	move.w	#$64,keeper_timer                      	; 26b0c
	jmp	keeper_dive_low_ball_draw                           	; 26b14

; State 48. Diving high: catches it between heights 10 and 32
keeper_dive_high:
	move.w	pl_frame(a5),d0                     	; 26b1a
	bmi.w	loc_26b72                           	; 26b1e
	move.l	keeper_slide_speed,d0                        	; 26b22
	add.l	d0,pl_x(a5)                         	; 26b28
	cmpi.l	#$40,pl_ball_distance(a5)           	; 26b2c
	bgt.w	loc_26b6c                           	; 26b34
	cmpi.w	#$20,ball_z                         	; 26b38
	bgt.w	loc_26b6c                           	; 26b40
	cmpi.w	#$a,ball_z                          	; 26b44
	blt.w	loc_26b6c                           	; 26b4c
	jsr	keeper_save_roll(pc)                	; 26b50
	bne.w	loc_26b6c                           	; 26b54
	jsr	keeper_has_ball(pc)                       	; 26b58
	move.w	#$31,pl_state(a5)                   	; 26b5c  state 49: keeper_dive_high_ball
	clr.w	pl_action(a5)                       	; 26b62
	move.w	#$ffff,pl_half_heading(a5)          	; 26b66

loc_26b6c:
	jmp	keeper_dive_high_draw                           	; 26b6c

loc_26b72:
	move.w	#$2e,pl_action(a5)                  	; 26b72  state 46: keeper_lie
	move.w	#$19,keeper_timer                      	; 26b78
	jmp	keeper_dive_high_draw                           	; 26b80

; State 49. Diving high with the ball
keeper_dive_high_ball:
	move.w	pl_frame(a5),d0                     	; 26b86
	bmi.w	loc_26bae                           	; 26b8a
	move.l	keeper_slide_speed,d0                        	; 26b8e
	add.l	d0,pl_x(a5)                         	; 26b94
	move.l	pl_x(a5),ball_x                     	; 26b98
	move.l	pl_y(a5),ball_y                     	; 26ba0
	jmp	keeper_dive_high_ball_draw                           	; 26ba8

loc_26bae:
	move.w	#$32,pl_state(a5)                   	; 26bae  state 50: keeper_lie_ball
	clr.w	pl_action(a5)                       	; 26bb4
	move.w	#$64,keeper_timer                      	; 26bb8
	jmp	keeper_dive_high_ball_draw                           	; 26bc0

; State 50. On the ground with the ball, then gets up
keeper_lie_ball:
	jsr	keeper_slide                           	; 26bc6
	subi.w	#$1,keeper_timer                       	; 26bcc
	bgt.w	loc_26bfa                           	; 26bd4
	move.w	#$2c,pl_state(a5)                   	; 26bd8  state 44: keeper_hold_ball
	clr.w	pl_action(a5)                       	; 26bde
	move.w	#$32,keeper_timer                      	; 26be2
	move.w	#$ffff,pl_half_heading(a5)          	; 26bea
	clr.w	pl_frame(a5)                        	; 26bf0
	jmp	keeper_carry_draw                           	; 26bf4

loc_26bfa:
	jmp	keeper_dive_low_ball_draw                           	; 26bfa

; State 51. Crouches for a ball straight at him
keeper_crouch:
	jsr	keeper_slide                           	; 26c00
	cmpi.l	#$40,pl_ball_distance(a5)           	; 26c06
	bgt.w	loc_26c42                           	; 26c0e
	cmpi.w	#$12,ball_z                         	; 26c12
	bgt.w	loc_26c42                           	; 26c1a
	jsr	keeper_save_roll(pc)                	; 26c1e
	bne.w	loc_26c42                           	; 26c22
	jsr	keeper_has_ball(pc)                       	; 26c26
	move.w	#$2c,pl_state(a5)                   	; 26c2a  state 44: keeper_hold_ball
	clr.w	pl_action(a5)                       	; 26c30
	move.w	#$64,keeper_timer                      	; 26c34
	jmp	keeper_carry_draw                           	; 26c3c

loc_26c42:
	jmp	keeper_run_draw                           	; 26c42

; Moves sideways by keeper_slide_speed, which loses 1/16 a frame
keeper_slide:
	move.l	keeper_slide_speed,d0                        	; 26c48
	add.l	d0,pl_x(a5)                         	; 26c4e
	asr.l	#$4,d0                              	; 26c52
	sub.l	d0,keeper_slide_speed                        	; 26c54
	rts	                                    	; 26c5a

; State 52. The computer picks one of six at random; a joystick keeper picks with stick and fire
keeper_penalty_guess:
	move.l	tm_joystick(a0),d2                  	; 26c5c
	beq.w	keeper_guess_random                           	; 26c60
	movea.l	d2,a2                               	; 26c64
	tst.w	js_fire(a2)                         	; 26c66
	bpl.w	loc_26c74                           	; 26c6a
	move.w	(a2),d0                             	; 26c6e
	bra.w	loc_26ca4                           	; 26c70

loc_26c74:
	clr.w	pl_speed(a5)                        	; 26c74
	jmp	keeper_run_draw                           	; 26c78

; The computer: one of six, all equally likely
keeper_guess_random:
	jsr	random                              	; 26c7e
	move.w	rnd_seed,d0                         	; 26c84
	andi.l	#$ffff,d0                           	; 26c8a
	divu.w	#$6,d0                              	; 26c90
	swap	d0                                  	; 26c94
	subq.w	#$1,d0                              	; 26c96
	cmpi.w	#$3,d0                              	; 26c98
	blt.w	loc_26ca4                           	; 26c9c
	addi.w	#$3,d0                              	; 26ca0

loc_26ca4:
	jmp	keeper_guess_dive                           	; 26ca4

; D0 = direction 0-7 or -1: starts the dive, jump or crouch for it
keeper_guess_dive:
	moveq	#0,d2                               	; 26caa
	move.w	d0,d1                               	; 26cac
	bmi.w	loc_26cce                           	; 26cae
	addq.w	#$1,d1                              	; 26cb2
	andi.w	#$7,d1                              	; 26cb4
	cmpi.w	#$3,d1                              	; 26cb8
	blt.w	keeper_guess_high                           	; 26cbc
	move.w	#$20,d2                             	; 26cc0
	btst	#$2,d0                              	; 26cc4
	beq.w	loc_26cce                           	; 26cc8
	neg.w	d2                                  	; 26ccc

loc_26cce:
	muls.w	#$1388,d2                           	; 26cce
	move.l	d2,keeper_slide_speed                        	; 26cd2
	move.w	keeper_slide_speed,d0                        	; 26cd8
	beq.w	keeper_guess_crouch                           	; 26cde
	bmi.w	loc_26cfe                           	; 26ce2
	move.w	#$1,pl_heading(a5)                  	; 26ce6
	tst.w	tm_end(a0)                          	; 26cec
	bne.w	loc_26d12                           	; 26cf0
	move.w	#$3,pl_heading(a5)                  	; 26cf4
	bra.w	loc_26d12                           	; 26cfa

loc_26cfe:
	move.w	#$7,pl_heading(a5)                  	; 26cfe
	tst.w	tm_end(a0)                          	; 26d04
	bne.w	loc_26d12                           	; 26d08
	move.w	#$5,pl_heading(a5)                  	; 26d0c

loc_26d12:
	move.w	#$2d,pl_action(a5)                  	; 26d12  state 45: keeper_dive_low
	move.w	#$1,pl_state(a5)                    	; 26d18  state 1: keeper_guard
	clr.w	pl_frame(a5)                        	; 26d1e
	move.w	#$ffff,pl_half_heading(a5)          	; 26d22
	clr.w	pl_speed(a5)                        	; 26d28
	jmp	keeper_dive_low_draw                           	; 26d2c

; Stays in the middle, low
keeper_guess_crouch:
	move.w	#$33,pl_state(a5)                   	; 26d32  state 51: keeper_crouch
	move.w	#$0,pl_action(a5)                   	; 26d38  no action
	clr.w	pl_frame(a5)                        	; 26d3e
	move.w	#$ffff,pl_half_heading(a5)          	; 26d42
	clr.w	pl_speed(a5)                        	; 26d48
	jsr	face_ball                           	; 26d4c
	jmp	keeper_run_draw                           	; 26d52

; Dives high
keeper_guess_high:
	moveq	#0,d2                               	; 26d58
	tst.w	d0                                  	; 26d5a
	beq.w	loc_26d6e                           	; 26d5c
	move.w	#$20,d2                             	; 26d60
	btst	#$2,d0                              	; 26d64
	beq.w	loc_26d6e                           	; 26d68
	neg.w	d2                                  	; 26d6c

loc_26d6e:
	muls.w	#$1388,d2                           	; 26d6e
	move.l	d2,keeper_slide_speed                        	; 26d72
	move.w	keeper_slide_speed,d0                        	; 26d78
	beq.w	keeper_guess_jump                           	; 26d7e
	bmi.w	loc_26d9e                           	; 26d82
	move.w	#$1,pl_heading(a5)                  	; 26d86
	tst.w	tm_end(a0)                          	; 26d8c
	bne.w	loc_26db2                           	; 26d90
	move.w	#$3,pl_heading(a5)                  	; 26d94
	bra.w	loc_26db2                           	; 26d9a

loc_26d9e:
	move.w	#$7,pl_heading(a5)                  	; 26d9e
	tst.w	tm_end(a0)                          	; 26da4
	bne.w	loc_26db2                           	; 26da8
	move.w	#$5,pl_heading(a5)                  	; 26dac

loc_26db2:
	move.w	#$30,pl_action(a5)                  	; 26db2  state 48: keeper_dive_high
	move.w	#$1,pl_state(a5)                    	; 26db8  state 1: keeper_guard
	clr.w	pl_frame(a5)                        	; 26dbe
	move.w	#$ffff,pl_half_heading(a5)          	; 26dc2
	clr.w	pl_speed(a5)                        	; 26dc8
	jmp	keeper_dive_high_draw                           	; 26dcc

; Stays in the middle, high
keeper_guess_jump:
	move.w	#$25,pl_action(a5)                  	; 26dd2  state 37: keeper_jump
	move.w	#$1,pl_state(a5)                    	; 26dd8  state 1: keeper_guard
	clr.w	pl_frame(a5)                        	; 26dde
	move.w	#$ffff,pl_half_heading(a5)          	; 26de2
	clr.w	pl_speed(a5)                        	; 26de8
	jsr	face_ball                           	; 26dec
	jmp	keeper_jump_draw                           	; 26df2
