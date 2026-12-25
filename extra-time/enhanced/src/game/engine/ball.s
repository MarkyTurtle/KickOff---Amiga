; ball.s - ball physics, posts, goal and out-of-play detection

; To the centre spot, with a tiny random push. Sets how the ball bounces and rolls on this surface
ball_reset:
	move.w	#$0,ball_visible
	move.l	#$0,ball_vx
	move.l	#$0,ball_vy
	move.l	#$0,ball_vz
	move.l	#$1c80000,ball_x
	move.l	#$2b80000,ball_y
	move.l	#$0,ball_z
	move.l	#$0,ball_blit
	move.l	#$0,shadow_blit
	move.w	#$0,ball_out_state
	clr.l	ball_swerve
	move.w	#$ffff,in_goal_timer
	move.w	surface,d0
	lea.l	surface_ball,a0
	lsl.w	#$2,d0
	move.w	(a0,d0.w),surface_bounce
	move.w	$2(a0,d0.w),surface_roll
	rts

; ball drawn at y - z/2, shadow offset right by z/2; larger frames when high
ball_draw:
	move.w	#$ffff,ball_visible
	lea.l	ball_blit,a3
	jsr	xor_erase
	lea.l	shadow_blit,a3
	jsr	xor_erase
	move.l	ball_x,d0
	move.l	ball_y,d1
	move.l	draw_offset_x,d3
	andi.l	#$ffff0000,d3
	sub.l	d3,d0
	swap	d0
	move.w	d0,d4
	move.l	draw_offset_y,d3
	andi.l	#$ffff0000,d3
	sub.l	d3,d1
	swap	d1
	move.w	d1,d5
	move.l	ball_z,d3
	asr.l	#$8,d3
	asr.l	#$8,d3
	asr.l	#$1,d3
	add.w	d3,d0
	move.w	ball_z,d3
	asr.w	#$1,d3
	sub.w	d3,d1
	move.w	d0,d6
	sub.w	d4,d6
	cmpi.w	#$4,d6
	blt.w	loc_1f4d8
	move.w	#$d0,d3
	subi.w	#$8,d0
	subi.w	#$8,d1
	jsr	ball_draw_xor
	lea.l	ball_blit,a3
	move.w	d4,d0
	move.w	d5,d1
	move.w	ball_z,d3
	asr.w	#$1,d3
	sub.w	d3,d1
	asr.w	#$4,d3
	cmpi.w	#$4,d3
	blt.w	loc_1f4c4
	moveq	#3,d3

loc_1f4c4:
	addi.w	#$cc,d3
	subi.w	#$8,d0
	subi.w	#$8,d1
	jsr	ball_draw_xor
	rts

loc_1f4d8:
	clr.l	(a3)
	lea.l	ball_blit,a3
	move.w	d4,d0
	move.w	d5,d1
	move.w	ball_z,d3
	asr.w	#$1,d3
	sub.w	d3,d1
	move.w	#$c8,d3
	add.w	d6,d3
	subi.w	#$8,d0
	subi.w	#$8,d1
	jsr	ball_draw_xor
	rts

; Removes the ball and its shadow, and stops drawing them
ball_hide:
	lea.l	ball_blit,a3
	jsr	xor_erase
	lea.l	shadow_blit,a3
	jsr	xor_erase
	clr.w	ball_visible
	clr.l	ball_blit
	clr.l	shadow_blit
	rts

; Swerve added to vy and decays 1/16 per frame; gravity $D84; drag 1/128 towards wind (airborne), or by surface_roll (on the ground)
ball_move:
	tst.l	ball_swerve
	beq.w	loc_1f558
	move.l	ball_swerve,d0
	add.l	d0,ball_vy
	asr.l	#$4,d0
	sub.l	d0,ball_swerve
	subi.l	#$1,ball_swerve

loc_1f558:
	subi.l	#$d84,ball_vz
	move.l	ball_vx,d0
	move.l	ball_vy,d1
	move.l	ball_vz,d2
	move.l	wind_x,d4
	move.l	wind_y,d5
	cmpi.w	#$4,ball_z
	bgt.w	loc_1f590
	clr.l	d4
	clr.l	d5

loc_1f590:
	move.l	d4,d3
	sub.l	d0,d3
	asr.l	#$7,d3
	add.l	d3,d0
	move.l	d5,d3
	sub.l	d1,d3
	asr.l	#$7,d3
	add.l	d3,d1
	move.l	#$0,d3
	sub.l	d2,d3
	asr.l	#$7,d3
	add.l	d3,d2
	add.l	d2,ball_z
	bpl.w	ball_move_x
		; bounce: vz = -vz * 3/4, vx and vy lose 1/32
	neg.l	d2
	move.l	d2,d3
	asl.l	#$1,d3
	swap	d3
	tst.w	d3
	beq.w	loc_1f5e2
	lea.l	sound_bounce,a2
	cmpi.w	#$4,d3
	blt.w	loc_1f5d4
	moveq	#3,d3

loc_1f5d4:
	addq.w	#$1,d3
	move.w	d3,sound_bounce
	jsr	sfx_ch0_if_free

loc_1f5e2:
	add.l	d2,ball_z
	move.l	d2,d3
	move.w	surface_bounce,d6
	asr.l	d6,d3
	sub.l	d3,d2
	move.l	d0,d3
	move.w	surface_roll,d6
	asr.l	d6,d3
	sub.l	d3,d0
	move.l	d1,d3
	move.w	surface_roll,d6
	asr.l	d6,d3
	sub.l	d3,d1

; Sideways, and out over a side line
ball_move_x:
	add.l	d0,ball_x
	cmpi.w	#$390,ball_x
	bcs.w	loc_1f64a
	tst.w	ball_out_state
	bne.w	ball_move_y
	move.w	#$1,ball_out_state
	move.w	ball_x,ball_out_x
	move.w	ball_y,ball_out_y
	jmp	ball_move_y

loc_1f64a:
	cmpi.w	#$1,ball_out_state
	bne.w	ball_move_y
	clr.w	ball_out_state

; Lengthways, and over a goal line: goal, frame of the goal, net, or out
ball_move_y:
	add.l	d1,ball_y
	cmpi.w	#$570,ball_y
	bcs.w	loc_1f930
	cmpi.w	#$3,ball_out_state
	beq.w	ball_in_net
	cmpi.w	#$4,ball_out_state
	beq.w	ball_in_net
	cmpi.w	#$2,ball_out_state
	beq.w	ball_behind_goal
	tst.w	in_goal_timer
	ble.w	loc_1f6a8
	subi.w	#$1,in_goal_timer
	bra.w	ball_store_speed

loc_1f6a8:
	cmpi.w	#$194,ball_x
	blt.w	ball_over_goal_line
	cmpi.w	#$1fc,ball_x
	bgt.w	ball_over_goal_line
	cmpi.w	#$24,ball_z
	bgt.w	ball_over_goal_line
	tst.w	ball_y
	bmi.w	loc_1f6f0
	cmpi.w	#$58c,ball_y
	bgt.w	ball_over_goal_line
	tst.w	in_goal_timer
	bmi.w	ball_hit_frame
	bra.w	loc_1f706

loc_1f6f0:
	cmpi.w	#$ffe4,ball_y
	blt.w	ball_over_goal_line
	tst.w	in_goal_timer
	bmi.w	ball_hit_frame

loc_1f706:
	cmpi.w	#$19c,ball_x
	ble.w	loc_1f73c
	cmpi.w	#$1f4,ball_x
	bge.w	loc_1f73c
	cmpi.w	#$1c,ball_z
	bge.w	loc_1f72e
	bra.w	ball_goal

loc_1f72e:
	neg.l	d2
	add.l	d2,ball_z
	asr.l	#$1,d2
	bra.w	ball_over_goal_line

loc_1f73c:
	neg.l	d0
	add.l	d0,ball_x
	asr.l	#$1,d0
	bra.w	ball_over_goal_line

; post and bar: reflect using the angle table at $2A858 (sin,cos * 10000), then halve all speeds
ball_hit_frame:
	move.w	#$5,in_goal_timer
	cmpi.w	#$1c,ball_z
	bgt.w	ball_hit_bar
	cmpi.w	#$19c,ball_x
	ble.w	loc_1f784
	cmpi.w	#$1f4,ball_x
	blt.w	ball_hit_bar
	move.w	ball_x,d3
	subi.w	#$1f4,d3
	bra.w	loc_1f78e

loc_1f784:
	move.w	ball_x,d3
	subi.w	#$194,d3

loc_1f78e:
	lea.l	sound_post,a2
	jsr	sfx_ch0_if_free
	lea.l	post_angles,a2
	lsl.w	#$2,d3
	move.l	d0,d4
	asr.l	#$6,d4
	muls.w	(a2,d3.w),d4
	move.l	d1,d5
	asr.l	#$6,d5
	muls.w	$2(a2,d3.w),d5
	add.l	d4,d5
	divs.w	#$2710,d5
	ext.l	d5
	asl.l	#$6,d5
	move.l	d5,d0
	move.l	d1,d4
	asr.l	#$6,d4
	muls.w	(a2,d3.w),d4
	move.l	d0,d5
	asr.l	#$6,d5
	muls.w	$2(a2,d3.w),d5
	sub.l	d4,d5
	divs.w	#$2710,d5
	ext.l	d5
	asl.l	#$6,d5
	move.l	d5,d1
	tst.w	ball_y
	bpl.w	loc_1f7e6
	neg.l	d0

loc_1f7e6:
	move.l	d0,d3
	asr.l	#$1,d3
	sub.l	d3,d0
	move.l	d1,d3
	asr.l	#$1,d3
	sub.l	d3,d1
	move.l	d2,d3
	asr.l	#$1,d3
	sub.l	d3,d2
	bra.w	ball_store_speed

; Between height 28 and 36: off the bar. The angle comes from post_angles by the height
ball_hit_bar:
	cmpi.w	#$1c,ball_z
	blt.w	ball_goal
	move.w	ball_z,d3
	subi.w	#$1c,d3
	lea.l	sound_post,a2
	jsr	sfx_ch0_if_free
	lea.l	post_angles,a2
	lsl.w	#$2,d3
	move.l	d2,d4
	asr.l	#$6,d4
	muls.w	(a2,d3.w),d4
	move.l	d1,d5
	asr.l	#$6,d5
	muls.w	$2(a2,d3.w),d5
	add.l	d4,d5
	divs.w	#$2710,d5
	ext.l	d5
	asl.l	#$6,d5
	move.l	d5,d2
	move.l	d1,d4
	asr.l	#$6,d4
	muls.w	(a2,d3.w),d4
	move.l	d2,d5
	asr.l	#$6,d5
	muls.w	$2(a2,d3.w),d5
	sub.l	d4,d5
	divs.w	#$2710,d5
	ext.l	d5
	asl.l	#$6,d5
	move.l	d5,d1
	tst.w	ball_y
	bpl.w	loc_1f86a
	neg.l	d2

loc_1f86a:
	move.l	d0,d3
	asr.l	#$1,d3
	sub.l	d3,d0
	move.l	d1,d3
	asr.l	#$1,d3
	sub.l	d3,d1
	move.l	d2,d3
	asr.l	#$1,d3
	sub.l	d3,d2
	bra.w	ball_store_speed

; ball over the line between posts and under the bar = goal
ball_goal:
	tst.w	ball_y
	bpl.w	loc_1f896
	move.w	#$3,ball_out_state
	bra.w	loc_1f89e

loc_1f896:
	move.w	#$4,ball_out_state

loc_1f89e:
	tst.w	ends_swapped
	beq.w	ball_store_speed
	eori.w	#$7,ball_out_state
	bra.w	ball_store_speed

; Out for a goal kick or a corner. Notes where
ball_over_goal_line:
	tst.w	ball_out_state
	bne.w	ball_store_speed
	move.w	#$2,ball_out_state
	move.w	ball_x,ball_out_x
	move.w	ball_y,ball_out_y
	bra.w	ball_store_speed

; After a goal: the net slows and stops it
ball_in_net:
	cmpi.w	#$ffec,ball_y
	bgt.w	loc_1f8f2
	asr.l	#$1,d0
	clr.l	d1
	bra.w	loc_1f902

loc_1f8f2:
	cmpi.w	#$582,ball_y
	blt.w	loc_1f902
	asr.l	#$1,d0
	clr.l	d1

loc_1f902:
	cmpi.w	#$19c,ball_x
	blt.w	loc_1f91a
	cmpi.w	#$1f4,ball_x
	blt.w	loc_1f91e

loc_1f91a:
	clr.l	d0
	asr.l	#$1,d1

loc_1f91e:
	cmpi.w	#$1c,ball_z
	blt.w	ball_store_speed
	neg.l	d2
	bra.w	ball_store_speed

loc_1f930:
	move.w	#$ffff,in_goal_timer
	cmpi.w	#$2,ball_out_state
	bne.w	ball_store_speed
	clr.w	ball_out_state
	bra.w	ball_store_speed

; Out, and behind the goal: may land on the net from outside
ball_behind_goal:
	cmpi.w	#$ffe8,ball_y
	blt.w	ball_store_speed
	cmpi.w	#$588,ball_y
	bgt.w	ball_store_speed
	cmpi.w	#$194,ball_x
	blt.w	ball_store_speed
	cmpi.w	#$1fc,ball_x
	bgt.w	ball_store_speed
	cmpi.w	#$24,ball_z
	bgt.w	ball_store_speed
	cmpi.w	#$20,ball_z
	bgt.w	loc_1f9ae
	cmpi.w	#$19c,ball_x
	blt.w	loc_1f9d8
	cmpi.w	#$1f4,ball_x
	bgt.w	loc_1f9d8

loc_1f9ae:
	sub.l	d2,ball_z
	neg.l	d2
	asr.l	#$2,d2
	cmpi.w	#$2b8,ball_y
	bgt.w	loc_1f9ce
	subi.l	#$4e20,d1
	bra.w	ball_store_speed

loc_1f9ce:
	addi.l	#$4e20,d1
	bra.w	ball_store_speed

loc_1f9d8:
	sub.l	d0,ball_x
	neg.l	d0
	asr.l	#$2,d0

; Stores the new speed, draws the ball, then checks the boards
ball_store_speed:
	move.l	d0,ball_vx
	move.l	d1,ball_vy
	move.l	d2,ball_vz
	tst.w	ball_visible
	beq.w	ball_find_zone
	jsr	ball_draw(pc)
	jsr	ball_hit_boards

; direction and speed, then the pitch zone: x/304 * 4 + y/348, 3 columns by 4 rows
ball_find_zone:
	moveq	#0,d4
	move.w	ball_vx,d2
	move.w	ball_vy,d3
	move.w	d2,d0
	move.w	d3,d1
	tst.w	d2
	bpl.w	loc_1fa22
	neg.w	d2

loc_1fa22:
	tst.w	d3
	bpl.w	loc_1fa2a
	neg.w	d3

loc_1fa2a:
	asl.w	#$1,d2
	cmp.w	d3,d2
	bge.w	loc_1fa40
	tst.w	d1
	ble.w	loc_1fa6e
	moveq	#4,d4
	jmp	loc_1fa6e

loc_1fa40:
	asr.w	#$1,d2
	asl.w	#$1,d3
	cmp.w	d2,d3
	bge.w	loc_1fa5a
	moveq	#2,d4
	tst.w	d0
	bge.w	loc_1fa6e
	moveq	#6,d4
	jmp	loc_1fa6e

loc_1fa5a:
	moveq	#1,d4
	tst.w	d0
	bge.w	loc_1fa64
	moveq	#7,d4

loc_1fa64:
	tst.w	d1
	ble.w	loc_1fa6e
	eori.w	#$2,d4

loc_1fa6e:
	move.w	d4,ball_direction
	move.l	ball_vx,d0
	asr.l	#$8,d0
	move.l	ball_vy,d1
	asr.l	#$8,d1
	muls.w	d0,d0
	muls.w	d1,d1
	add.l	d0,d1
	move.l	d1,ball_speed_sq
	move.w	ball_x,d0
	ext.l	d0
	divs.w	#$130,d0
	tst.w	d0
	bge.w	loc_1faa4
	moveq	#0,d0

loc_1faa4:
	cmpi.w	#$3,d0
	blt.w	loc_1faae
	moveq	#2,d0

loc_1faae:
	asl.w	#$2,d0
	move.w	ball_y,d1
	ext.l	d1
	divs.w	#$15c,d1
	tst.w	d1
	bge.w	loc_1fac4
	moveq	#0,d1

loc_1fac4:
	cmpi.w	#$4,d1
	blt.w	loc_1face
	moveq	#3,d1

loc_1face:
	add.w	d1,d0
	move.w	d0,ball_zone
	moveq	#0,d2
	move.w	ball_x,d0
	move.w	d0,ball_line_x2
	move.w	ball_y,d1
	cmpi.w	#$2b8,d1
	blt.w	loc_1fafc
	move.w	#$570,d1
	sub.w	ball_y,d1

loc_1fafc:
	add.w	d1,d0
	move.w	d0,ball_line_x1
	sub.w	d1,d0
	sub.w	d1,d0
	move.w	d0,ball_line_x3
	rts

; advertising boards and stand behind the pitch
ball_hit_boards:
	move.w	ball_x,d2
	move.w	ball_y,d3
	cmpi.w	#$8,ball_z
	bgt.w	loc_1fbd8
	cmpi.w	#$ffcc,d2
	bgt.w	loc_1fb5c
	cmpi.w	#$ffbc,d2
	blt.w	loc_1fbd0
	cmpi.w	#$fff2,d3
	blt.w	loc_1fbc8
	cmpi.w	#$580,d3
	bgt.w	loc_1fbc8
	cmpi.w	#$2a4,d3
	blt.w	board_left
	cmpi.w	#$2cc,d3
	bgt.w	board_left
	bra.w	loc_1fbc8

loc_1fb5c:
	cmpi.w	#$3d0,d2
	blt.w	loc_1fb80
	cmpi.w	#$3e0,d2
	bgt.w	loc_1fbd0
	cmpi.w	#$fff2,d3
	blt.w	loc_1fbc8
	cmpi.w	#$580,d3
	bgt.w	loc_1fbc8
	bra.w	board_right

loc_1fb80:
	cmpi.w	#$ffd2,d3
	bgt.w	loc_1fba4
	cmpi.w	#$ffc2,d3
	blt.w	loc_1fbec
	cmpi.w	#$ffec,d2
	blt.w	loc_1fbc8
	cmpi.w	#$3b0,d2
	bgt.w	loc_1fbc8
	bra.w	board_top

loc_1fba4:
	cmpi.w	#$5a0,d3
	blt.w	loc_1fbc8
	cmpi.w	#$5b0,d3
	bgt.w	loc_1fbec
	cmpi.w	#$ffec,d2
	blt.w	loc_1fbc8
	cmpi.w	#$3b0,d2
	bgt.w	loc_1fbc8
	bra.w	board_bottom

loc_1fbc8:
	clr.w	hit_board
	rts

loc_1fbd0:
	move.w	#$ffff,hit_board

loc_1fbd8:
	cmpi.w	#$ff94,d2
	blt.w	wall_side
	cmpi.w	#$40c,d2
	bgt.w	wall_side
	bra.w	loc_1fbf2

loc_1fbec:
	clr.w	hit_board

loc_1fbf2:
	cmpi.w	#$ffc6,d3
	blt.w	wall_end
	cmpi.w	#$5be,d3
	bgt.w	wall_end
	clr.w	hit_outer_wall
	rts

; Advertising boards. The first touch takes half the speed and turns it into height; later ones push it back a little
board_left:
	addi.l	#$fa0,ball_vx
	tst.w	hit_board
	bmi.w	ball_stop
	bne.w	loc_1fc42
	addq.w	#$1,hit_board
	move.l	ball_vx,d0
	asr.l	#$1,d0
	sub.l	d0,ball_vx
	bpl.w	loc_1fc3c
	neg.l	d0

loc_1fc3c:
	add.l	d0,ball_vz

loc_1fc42:
	rts

; The same on the right
board_right:
	subi.l	#$fa0,ball_vx
	tst.w	hit_board
	bmi.w	ball_stop
	bne.w	loc_1fc7c
	addq.w	#$1,hit_board
	move.l	ball_vx,d0
	asr.l	#$1,d0
	sub.l	d0,ball_vx
	bpl.w	loc_1fc76
	neg.l	d0

loc_1fc76:
	add.l	d0,ball_vz

loc_1fc7c:
	rts

; Behind the top goal
board_top:
	addi.l	#$fa0,ball_vy
	tst.w	hit_board
	bne.w	loc_1fcb2
	addq.w	#$1,hit_board
	move.l	ball_vy,d0
	asr.l	#$1,d0
	sub.l	d0,ball_vy
	bpl.w	loc_1fcac
	neg.l	d0

loc_1fcac:
	add.l	d0,ball_vz

loc_1fcb2:
	rts

; Behind the bottom goal
board_bottom:
	subi.l	#$fa0,ball_vy
	tst.w	hit_board
	bne.w	loc_1fce8
	addq.w	#$1,hit_board
	move.l	ball_vy,d0
	asr.l	#$1,d0
	sub.l	d0,ball_vy
	bpl.w	loc_1fce2
	neg.l	d0

loc_1fce2:
	add.l	d0,ball_vz

loc_1fce8:
	rts

; Stands still
ball_stop:
	clr.l	ball_vx
	clr.l	ball_vy
	rts

; The wall behind the boards: a quarter of the speed, the other way, once
wall_side:
	tst.w	hit_outer_wall
	bne.w	loc_1fd18
	addq.w	#$1,hit_outer_wall
	move.l	ball_vx,d0
	asr.l	#$2,d0
	neg.l	d0
	move.l	d0,ball_vx

loc_1fd18:
	rts

; The wall behind the goals: stops it
wall_end:
	tst.w	hit_outer_wall
	bne.w	loc_1fd3c
	addq.w	#$1,hit_outer_wall
	move.l	ball_vx,d0
	clr.l	ball_vy
	clr.l	ball_vx

loc_1fd3c:
	rts
	dc.w	$0000
