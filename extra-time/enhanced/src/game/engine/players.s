; players.s - player state machine (44 states), computer and joystick control

player_update:
	tst.w	pl_number(a5)
	bne.w	loc_201fc
	jmp	keeper_update

loc_201fc:
	cmpa.l	tm_controlled(a0),a5
	beq.w	loc_2032a
	move.w	pl_state(a5),d0
	lea.l	state_table_other,a2
	lsl.w	#$2,d0
	movea.l	(a2,d0.w),a2
	jsr	(a2)
	jsr	ball_distance_sq
	move.l	d0,pl_ball_distance(a5)
	cmp.l	second_distance,d0
	bgt.w	loc_20266
	cmp.l	nearest_distance,d0
	bgt.w	loc_2025a
	move.l	nearest_distance,second_distance
	move.l	nearest_player,second_player
	move.l	d0,nearest_distance
	move.l	a5,nearest_player
	jmp	loc_20266

loc_2025a:
	move.l	d0,second_distance
	move.l	a5,second_player

loc_20266:
	tst.w	pl_no_touch(a5)
	ble.w	loc_20274
	subi.w	#$1,pl_no_touch(a5)

loc_20274:
	rts

; 45 states for players not under joystick control
state_table_other:
	dc.l	player_absent
	dc.l	player_play
	dc.l	player_our_kick_off
	dc.l	player_their_kick_off
	dc.l	player_walk_off
	dc.l	player_our_throw_far
	dc.l	player_their_throw_far
	dc.l	player_our_throw_near
	dc.l	player_their_throw_near
	dc.l	player_fetch_throw_in
	dc.l	throw_in_state
	dc.l	player_to_play
	dc.l	player_tackle
	dc.l	player_header
	dc.l	player_fall
	dc.l	player_get_up
	dc.l	player_our_goal_kick
	dc.l	player_their_goal_kick
	dc.l	player_bad_state
	dc.l	player_bad_state
	dc.l	player_bad_state
	dc.l	player_our_corner
	dc.l	player_their_corner
	dc.l	player_corner_run
	dc.l	player_corner_kick
	dc.l	player_corner_aim
	dc.l	player_our_free_kick
	dc.l	player_their_free_kick
	dc.l	player_free_kick_run
	dc.l	player_threw
	dc.l	player_kicked
	dc.l	player_kick_off
	dc.l	player_wait_touch
	dc.l	player_line_up
	dc.l	player_booked
	dc.l	player_celebrate_jump
	dc.l	player_celebrate_run
	dc.l	player_bad_state
	dc.l	player_bad_state
	dc.l	player_bad_state
	dc.l	player_return_to_pitch
	dc.l	player_penalty_wait
	dc.l	player_penalty_run
	dc.l	player_leave_area
	dc.l	player_shot_follow

loc_2032a:
	move.w	pl_state(a5),d0
	lea.l	state_table_controlled,a2
	lsl.w	#$2,d0
	movea.l	(a2,d0.w),a2
	jsr	(a2)
	jsr	ball_distance_sq
	move.l	d0,pl_ball_distance(a5)
	cmp.l	second_distance,d0
	bgt.w	loc_2038c
	cmp.l	nearest_distance,d0
	bgt.w	loc_20380
	move.l	nearest_distance,second_distance
	move.l	nearest_player,second_player
	move.l	d0,nearest_distance
	move.l	a5,nearest_player
	jmp	loc_2038c

loc_20380:
	move.l	d0,second_distance
	move.l	a5,second_player

loc_2038c:
	tst.w	pl_no_touch(a5)
	ble.w	loc_2039a
	subi.w	#$1,pl_no_touch(a5)

loc_2039a:
	rts

; The same 45 states for the joystick-controlled player
state_table_controlled:
	dc.l	player_absent
	dc.l	joystick_play
	dc.l	player_our_kick_off
	dc.l	player_their_kick_off
	dc.l	player_walk_off
	dc.l	player_our_throw_far
	dc.l	player_their_throw_far
	dc.l	player_our_throw_near
	dc.l	player_their_throw_near
	dc.l	player_fetch_throw_in
	dc.l	joystick_throw_in
	dc.l	joystick_trap
	dc.l	joystick_tackle
	dc.l	joystick_header
	dc.l	player_fall
	dc.l	player_get_up
	dc.l	player_our_goal_kick
	dc.l	player_their_goal_kick
	dc.l	joystick_bad_state
	dc.l	joystick_bad_state
	dc.l	joystick_bad_state
	dc.l	player_our_corner
	dc.l	player_their_corner
	dc.l	player_corner_run
	dc.l	player_corner_kick
	dc.l	player_corner_aim
	dc.l	player_our_free_kick
	dc.l	player_their_free_kick
	dc.l	player_free_kick_run
	dc.l	player_threw
	dc.l	player_kicked
	dc.l	player_kick_off
	dc.l	player_wait_touch
	dc.l	player_line_up
	dc.l	player_booked
	dc.l	player_celebrate_jump
	dc.l	player_celebrate_run
	dc.l	joystick_bad_state
	dc.l	joystick_bad_state
	dc.l	joystick_bad_state
	dc.l	player_return_to_pitch
	dc.l	player_penalty_wait
	dc.l	player_penalty_run
	dc.l	player_leave_area
	dc.l	player_shot_follow

; A state that only the other table has: stops the program
joystick_bad_state:
	jmp	fatal_exit

; The same for the computer's table
player_bad_state:
	jmp	fatal_exit

; State 0. Not on the pitch
player_absent:
	rts

; state 1, computer: 2% chance of heading a high ball, chase it if nearest, tackle, or go to the formation place for this zone. On the ball: shoot, pass, dribble or clear
player_play:
	cmpa.l	tm_owner(a0),a5
	beq.w	computer_owns_ball
	cmpi.w	#$10,ball_z
	ble.w	computer_near_ball_test
	cmpi.l	#$384,pl_ball_distance(a5)
	bgt.w	computer_near_ball_test
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$2710,d0
	swap	d0
	cmpi.w	#$c8,d0
	bgt.w	computer_near_ball_test
	move.w	#$d,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	move.w	pl_skill_speed(a5),pl_speed(a5)
	jmp	player_header_draw

; May he go for the ball? In front of a goal, within 100 pixels; elsewhere within 50, or if he is one of the nearest two
computer_near_ball_test:
	move.w	ball_zone,d2
	cmpi.w	#$4,d2
	beq.w	loc_204cc
	cmpi.w	#$7,d2
	bne.w	loc_204d8

loc_204cc:
	cmpi.l	#$2710,pl_ball_distance(a5)
	blt.w	computer_try_tackle

loc_204d8:
	cmpi.l	#$9c4,pl_ball_distance(a5)
	blt.w	computer_try_tackle
	cmpa.l	tm_nearest(a0),a5
	beq.w	computer_try_tackle
	cmpa.l	tm_second_nearest(a0),a5
	bne.w	computer_to_place
	movea.l	tm_nearest(a0),a4
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmpi.l	#$384,d0
	bgt.w	computer_try_tackle
	clr.w	pl_speed(a5)
	jmp	player_run_draw

; An opponent has it within 60: tackles, more often the more aggressive he is
computer_try_tackle:
	tst.l	tm_owner(a1)
	beq.w	computer_go_for_ball
	movea.l	tm_owner(a1),a4
	cmpi.l	#$e10,pl_ball_distance(a5)
	bgt.w	computer_go_for_ball
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$9c4,d0
	swap	d0
	move.w	pl_skill_aggression(a5),d1
	cmp.w	d1,d0
	bge.w	computer_go_for_ball
	move.w	pl_skill_aggression(a5),d1
	asr.w	#$2,d1
	cmp.w	d1,d0
	blt.w	computer_tackle
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	direction_to
	cmp.w	pl_heading(a5),d4
	bne.w	computer_tackle
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmp.l	pl_ball_distance(a5),d0
	ble.w	computer_go_for_ball

; Slides at twice his speed
computer_tackle:
	move.w	#$c,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	move.w	#$0,pl_target_x(a5)
	move.w	pl_skill_speed(a5),pl_speed(a5)
	asl.w	pl_speed(a5)
	jmp	player_tackle_draw

; Runs for the ball
computer_go_for_ball:
	jsr	chase_ball_jump
	jmp	player_run_draw

; Runs to his place in the formation
computer_to_place:
	jsr	run_to_formation_place
	jmp	player_run_draw

; He has the ball
computer_owns_ball:
	move.w	pl_skill_speed(a5),pl_speed(a5)
	tst.w	pl_no_touch(a5)
	bgt.w	computer_follow_ball
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	computer_follow_ball
	cmpi.w	#$c,ball_z
	ble.w	computer_on_ball
	clr.w	pl_speed(a5)

; ... but it is not at his feet: after it. Loses it when pl_hold has run out
computer_follow_ball:
	tst.w	pl_hold(a5)
	bpl.w	loc_205fc
	clr.l	tm_owner(a0)

loc_205fc:
	subi.w	#$1,pl_hold(a5)
	jsr	run_at_ball
	jmp	player_run_draw

; At his feet: stops it, then shoots, clears, passes or dribbles, by the distance to the goal
computer_on_ball:
	jsr	note_ball_owner
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	move.w	#$12c,pl_hold(a5)
	tst.l	tm_joystick(a0)
	beq.w	loc_2063e
	move.l	a5,tm_controlled(a0)
	jmp	player_run_draw

loc_2063e:
	tst.w	tm_end(a0)
	beq.w	loc_20652
	move.w	#$1c8,d2
	move.w	#$ffe8,d3
	bra.w	loc_2065a

loc_20652:
	move.w	#$1c8,d2
	move.w	#$588,d3

loc_2065a:
	move.w	d2,d0
	move.w	d3,d1
	jsr	distance_sq
	cmpi.l	#$11cc4,d0
	ble.w	computer_shoot
	cmpi.l	#$32c40,d0
	bgt.w	computer_clear_or_pass
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$64,d0
	swap	d0
	cmpi.w	#$1e,d0
	bgt.w	computer_clear_or_pass

; Always within 270 pixels of the goal, 31% of the time up to 456
computer_shoot:
	move.w	d2,d0
	move.w	d3,d1
	jsr	shoot_at_goal
	move.l	a5,last_kicker
	jmp	player_run_draw

; Close to a goal line: clears it
computer_clear_or_pass:
	cmpi.w	#$96,pl_y(a5)
	blt.w	loc_206c2
	cmpi.w	#$4da,pl_y(a5)
	blt.w	computer_pass_or_dribble

loc_206c2:
	move.w	d2,d0
	move.w	d3,d1
	jsr	clear_ball
	move.l	a5,last_kicker
	jmp	player_run_draw

; Passes if one of the three best directions is free, else dribbles, else a worse pass
computer_pass_or_dribble:
	move.w	d2,d0
	move.w	d3,d1
	jsr	rank_directions
	jsr	scan_neighbours
	jsr	blocked_directions
	jsr	choose_pass_open_play
	cmpi.w	#$3,d5
	bge.w	loc_2070e
	jsr	pass_to_player
	move.l	a5,last_kicker
	jmp	player_run_draw

loc_2070e:
	move.w	d5,pass_rank_found
	move.w	d0,pass_direction_found
	jsr	choose_dribble
	cmpi.w	#$3,d5
	blt.w	computer_dribble
	cmpi.w	#$5,pass_rank_found
	blt.w	computer_worse_pass
	cmpi.w	#$5,d5
	blt.w	computer_dribble
	cmpi.w	#$7,pass_rank_found
	blt.w	computer_worse_pass
	jsr	keeper_kick
	move.l	a5,last_kicker
	jmp	player_run_draw

; Pushes the ball on
computer_dribble:
	jsr	dribble
	move.l	a5,last_kicker
	jmp	player_run_draw

; The pass found before, although in a poor direction
computer_worse_pass:
	move.w	pass_direction_found,pl_heading(a5)
	jsr	pass_to_player
	move.l	a5,last_kicker
	jmp	player_run_draw

; State 2. To his kick-off place, we kick off
player_our_kick_off:
	move.w	pl_our_kick_off_x(a5),d0
	move.w	pl_our_kick_off_y(a5),d1
	jsr	run_to
	jmp	player_run_draw

; State 3. To his kick-off place, they kick off
player_their_kick_off:
	move.w	pl_their_kick_off_x(a5),d0
	move.w	pl_their_kick_off_y(a5),d1
	jsr	run_to
	jmp	player_run_draw

; State 4. Walks to the tunnel
player_walk_off:
	move.w	#$fe70,d0
	move.w	#$2a8,d1
	tst.w	tm_end(a0)
	bne.w	loc_207c2
	move.w	#$2c8,d1

loc_207c2:
	move.w	#$64,pl_speed(a5)
	jsr	run_to
	jmp	player_run_draw

; State 5. Our throw-in: in his formation place, but not nearer than 60 pixels
player_our_throw_far:
	jsr	run_to_formation_place
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	distance_sq
	cmpi.l	#$e10,d0
	blt.w	loc_20818
	cmpi.l	#$1440,d0
	bgt.w	loc_2083c
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_2083c

loc_20818:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_2083c:
	jsr	player_turn_at_side(pc)
	jmp	player_run_draw

; State 6. Their throw-in: in his formation place, but not nearer than 120 pixels
player_their_throw_far:
	jsr	run_to_formation_place
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	distance_sq
	cmpi.l	#$3840,d0
	blt.w	loc_2088a
	cmpi.l	#$5100,d0
	bgt.w	loc_208ae
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_208ae

loc_2088a:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_208ae:
	jsr	player_turn_at_side(pc)
	jmp	player_run_draw

; State 7. Our throw-in: runs up to stand 84 to 96 pixels away
player_our_throw_near:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	run_to
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	distance_sq
	cmpi.l	#$1b90,d0
	blt.w	loc_20908
	cmpi.l	#$2400,d0
	bgt.w	loc_2092c
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_2092c

loc_20908:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_2092c:
	jsr	player_turn_at_side(pc)
	jmp	player_run_draw

; State 8. Their throw-in: runs up to stand 120 to 144 pixels away
player_their_throw_near:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	run_to
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	distance_sq
	cmpi.l	#$3840,d0
	blt.w	loc_20986
	cmpi.l	#$5100,d0
	bgt.w	loc_209aa
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_209aa

loc_20986:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_209aa:
	jsr	player_turn_at_side(pc)
	jmp	player_run_draw

; State 9. Runs to where it went out and picks the ball up
player_fetch_throw_in:
	move.w	ball_out_x,d0
	bgt.w	loc_209c6
	subi.w	#$4,d0
	bra.w	loc_209ca

loc_209c6:
	addi.w	#$8,d0

loc_209ca:
	move.w	ball_out_y,d1
	jsr	run_to
	bne.w	loc_20a50
	move.w	pl_x(a5),ball_x
	move.w	pl_y(a5),ball_y
	move.w	#$0,ball_z
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	pl_frame(a5)
	move.w	#$a,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jsr	note_ball_owner
	move.l	a5,last_kicker
	move.l	a5,tm_owner(a0)
	clr.l	tm_owner(a1)
	jsr	ball_hide
	move.w	#$2,pl_heading(a5)
	tst.w	pl_x(a5)
	blt.w	loc_20a42
	move.w	#$6,pl_heading(a5)

loc_20a42:
	move.w	#$32,throw_in_timer
	jmp	player_throw_draw

loc_20a50:
	jmp	player_run_draw

; State 10. Looks for a free team mate, then throws
throw_in_state:
	subi.w	#$1,throw_in_timer
	bgt.w	loc_20aae
	bne.w	loc_20a94
	jsr	face_goal
	jsr	scan_neighbours
	jsr	choose_pass
	cmpi.w	#$8,d5
	blt.w	loc_20a8e
	move.w	#$19,throw_in_timer
	jmp	player_throw_draw

loc_20a8e:
	jsr	throw_in

loc_20a94:
	tst.w	pl_frame(a5)
	bpl.w	loc_20aae
	jsr	ball_draw
	move.w	#$1d,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_20aae:
	jmp	player_throw_draw

; State 11. Back to state 1
player_to_play:
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	player_run_draw

; State 12. Slides and slows down. Foul if he reaches the man first, a kick if he reaches the ball
player_tackle:
	move.w	pl_speed(a5),d0
	asr.w	#$5,d0
	sub.w	d0,pl_speed(a5)
	cmpi.w	#$20,pl_speed(a5)
	bgt.w	loc_20af8
	clr.w	pl_speed(a5)
	clr.w	pl_frame(a5)
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	player_run_draw

loc_20af8:
	cmpi.w	#$46,pl_speed(a5)
	blt.w	loc_20b2c
	tst.l	tm_owner(a1)
	beq.w	loc_20b2c
	movea.l	tm_owner(a1),a4
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmpi.l	#$64,d0
	bgt.w	loc_20b2c
	jsr	foul_check

loc_20b2c:
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	loc_20b64
	cmpi.w	#$c,ball_z
	bgt.w	loc_20b64
	tst.w	pl_no_touch(a5)
	bgt.w	loc_20b64
	jsr	note_ball_owner
	move.l	a5,last_kicker
	move.w	#$1,pl_target_x(a5)
	jsr	tackle_kick

loc_20b64:
	jmp	player_tackle_draw

; State 13. In the air: heads at goal if the ball is there
player_header:
	move.w	pl_frame(a5),d0
	bmi.w	loc_20baa
	cmpi.l	#$24,pl_ball_distance(a5)
	bgt.w	loc_20bc4
	cmpi.w	#$18,ball_z
	bgt.w	loc_20bc4
	tst.w	pl_no_touch(a5)
	bgt.w	loc_20bc4
	jsr	note_ball_owner
	move.l	a5,last_kicker
	jsr	head_at_goal
	jmp	player_header_draw

loc_20baa:
	clr.w	pl_speed(a5)
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	player_run_draw

loc_20bc4:
	jmp	player_header_draw

; State 14. Falls and slides on
player_fall:
	tst.w	pl_frame(a5)
	bmi.w	loc_20bf0
	move.w	pl_speed(a5),d0
	asr.w	#$4,d0
	sub.w	d0,pl_speed(a5)
	cmpi.w	#$10,pl_speed(a5)
	bgt.w	loc_20bea
	clr.w	pl_speed(a5)

loc_20bea:
	jmp	player_fall_draw

loc_20bf0:
	clr.w	pl_frame(a5)
	move.w	#$f,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	player_get_up_draw

; State 15. Gets up, then state 1
player_get_up:
	tst.w	pl_frame(a5)
	bmi.w	loc_20c18
	clr.w	pl_speed(a5)
	jmp	player_get_up_draw

loc_20c18:
	clr.w	pl_frame(a5)
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	player_run_draw

; State 16. To his place for our goal kick
player_our_goal_kick:
	move.w	pl_our_goal_kick_x(a5),d0
	move.w	pl_our_goal_kick_y(a5),d1
	jsr	run_to
	jmp	player_run_draw

; State 17. To his place for theirs
player_their_goal_kick:
	move.w	pl_their_goal_kick_x(a5),d0
	move.w	pl_their_goal_kick_y(a5),d1
	jsr	run_to
	jmp	player_run_draw

; State 21. Our corner: in his formation place, but not nearer than 60 pixels
player_our_corner:
	jsr	run_to_formation_place
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	distance_sq
	cmpi.l	#$e10,d0
	blt.w	loc_20c9a
	cmpi.l	#$1440,d0
	bgt.w	loc_20cbe
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_20cbe

loc_20c9a:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_20cbe:
	jmp	player_run_draw

; State 22. Their corner: in his formation place, but not nearer than 120 pixels
player_their_corner:
	jsr	run_to_formation_place
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	distance_sq
	cmpi.l	#$3840,d0
	blt.w	loc_20d08
	cmpi.l	#$5100,d0
	bgt.w	loc_20d2c
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_20d2c

loc_20d08:
	move.w	ball_out_x,d0
	move.w	ball_out_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_20d2c:
	jmp	player_run_draw

; State 23. Runs to the corner flag and puts the ball down
player_corner_run:
	move.w	pl_target_x(a5),d0
	move.w	pl_target_y(a5),d1
	jsr	run_to
	bne.w	loc_20dea
	move.w	#$18,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	tst.l	tm_joystick(a0)
	beq.w	loc_20d64
	move.w	#$19,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_20d64:
	move.w	#$96,corner_timer
	clr.l	tm_owner(a0)
	clr.l	tm_owner(a1)
	cmpi.w	#$1c8,ball_out_x
	bge.w	loc_20d8c
	move.w	#$8,ball_x
	bra.w	loc_20d94

loc_20d8c:
	move.w	#$388,ball_x

loc_20d94:
	tst.w	ball_out_y
	bgt.w	loc_20daa
	move.w	#$8,ball_y
	bra.w	loc_20db2

loc_20daa:
	move.w	#$568,ball_y

loc_20db2:
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.l	ball_z
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	tst.w	ball_visible
	bne.w	loc_20dea
	jsr	ball_draw

loc_20dea:
	jmp	player_run_draw

; State 24. Computer: waits 3 seconds, then one of the nine corners at random
player_corner_kick:
	subi.w	#$1,corner_timer
	bgt.w	loc_20e34
	jsr	chase_ball_jump
	cmpa.l	tm_owner(a0),a5
	bne.w	loc_20e34
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$9,d0
	swap	d0
	jsr	corner_kick
	jsr	note_ball_owner
	move.l	a5,last_kicker

loc_20e34:
	jmp	player_run_draw

; State 26. Our free kick: the two nearest run up, the others go to their places, none nearer than 60 pixels
player_our_free_kick:
	cmpi.w	#$390,pl_x(a5)
	bcs.w	loc_20e5e
	move.l	#$e10,pl_timer(a5)
	move.w	#$28,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	player_run_draw

loc_20e5e:
	cmpa.l	tm_second_nearest(a0),a5
	beq.w	loc_20e78
	cmpa.l	tm_nearest(a0),a5
	beq.w	loc_20e78
	jsr	run_to_formation_place
	bra.w	loc_20e8a

loc_20e78:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	run_to

loc_20e8a:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	distance_sq
	cmpi.l	#$e10,d0
	blt.w	loc_20ec8
	cmpi.l	#$1440,d0
	bgt.w	loc_20eec
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_20eec

loc_20ec8:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_20eec:
	jmp	player_run_draw

; State 27. Their free kick: the two nearest run up, the others go to their places, none nearer than 120 pixels
player_their_free_kick:
	cmpi.w	#$390,pl_x(a5)
	bcs.w	loc_20f16
	move.l	#$e10,pl_timer(a5)
	move.w	#$28,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	player_run_draw

loc_20f16:
	cmpa.l	tm_second_nearest(a0),a5
	beq.w	loc_20f30
	cmpa.l	tm_nearest(a0),a5
	beq.w	loc_20f30
	jsr	run_to_formation_place
	bra.w	loc_20f42

loc_20f30:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	run_to

loc_20f42:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	distance_sq
	cmpi.l	#$3840,d0
	blt.w	loc_20f80
	cmpi.l	#$5100,d0
	bgt.w	loc_20fa4
	clr.w	pl_speed(a5)
	jsr	direction_to_ball
	move.w	d4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	bra.w	loc_20fa4

loc_20f80:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	direction_to
	addi.w	#$4,d4
	andi.w	#$7,d4
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d4,pl_heading(a5)

loc_20fa4:
	jmp	player_run_draw

; State 28. Runs to the ball
player_free_kick_run:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	run_to
	bne.w	loc_20fcc
	move.w	#$1f,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_20fcc:
	jmp	player_run_draw

; State 29. Has thrown: stands until somebody else touches it
player_threw:
	clr.w	pl_speed(a5)
	cmpa.l	last_player,a5
	beq.w	loc_20ff6
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	jmp	player_run_draw

loc_20ff6:
	jmp	player_throw_draw

; State 30. Stands until he may touch the ball again
player_kicked:
	clr.w	pl_speed(a5)
	tst.w	pl_no_touch(a5)
	bgt.w	loc_21018
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)

loc_21018:
	jsr	face_ball
	jmp	player_run_draw

; State 31. Runs to the ball and passes it
player_kick_off:
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	run_to
	bne.w	loc_21086
	jsr	note_ball_owner
	move.l	a5,last_kicker
	move.l	a5,tm_owner(a0)
	clr.l	tm_owner(a1)
	jsr	face_goal
	jsr	scan_neighbours
	jsr	choose_pass_kick_off
	cmpi.w	#$8,d5
	bge.w	loc_21086
	jsr	pass_to_player
	move.w	#$20,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	player_run_draw
	jmp	fatal_exit

loc_21086:
	jmp	player_run_draw

; State 32. Has taken a kick: stands until somebody else touches it
player_wait_touch:
	clr.w	pl_speed(a5)
	cmpa.l	last_player,a5
	beq.w	loc_210aa
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)

loc_210aa:
	jmp	player_run_draw

; State 33. Walks to his place in the line-up, then faces the other goal
player_line_up:
	move.w	pl_line_up_x(a5),d0
	move.w	pl_line_up_y(a5),d1
	move.w	#$64,pl_speed(a5)
	jsr	run_to
	bne.w	loc_210e0
	clr.w	pl_speed(a5)
	move.w	#$4,pl_heading(a5)
	tst.w	tm_end(a0)
	beq.w	loc_210e0
	move.w	#$0,pl_heading(a5)

loc_210e0:
	jmp	player_run_draw

; State 34. Flashes while the card is shown
player_booked:
	clr.w	pl_speed(a5)
	addi.w	#$1,card_flash_timer
	bpl.w	loc_210fe
	move.w	#$0,card_flash_timer

loc_210fe:
	cmpi.w	#$18,card_flash_timer
	blt.w	loc_21112
	move.w	#$0,card_flash_timer

loc_21112:
	cmpi.w	#$12,card_flash_timer
	blt.w	loc_21126
	jsr	player_flash_off
	rts

loc_21126:
	jsr	player_run_draw
	rts

; State 35. Jumps, then runs for a second or two
player_celebrate_jump:
	move.w	pl_frame(a5),d0
	bmi.w	loc_2113c
	jmp	player_celebrate_draw

loc_2113c:
	clr.w	pl_frame(a5)
	jsr	random
	move.w	rnd_seed,d0
	andi.l	#$ffff,d0
	divu.w	#$32,d0
	swap	d0
	addi.w	#$32,d0
	move.w	d0,pl_target_x(a5)
	move.w	#$24,pl_state(a5)
	move.w	pl_their_kick_off_x(a5),d0
	move.w	pl_their_kick_off_y(a5),d1
	jsr	run_to
	jmp	player_run_draw

; State 36. Runs towards his own half, then jumps again
player_celebrate_run:
	subi.w	#$1,pl_target_x(a5)
	ble.w	loc_21198
	move.w	pl_their_kick_off_x(a5),d0
	move.w	pl_their_kick_off_y(a5),d1
	jsr	run_to
	jmp	player_run_draw

loc_21198:
	clr.w	pl_frame(a5)
	move.w	#$23,pl_state(a5)
	jmp	player_celebrate_draw

; State 40. Off the pitch, or too near the free kick: walks back in
player_return_to_pitch:
	move.w	foul_x,d0
	move.w	foul_y,d1
	jsr	distance_sq
	cmp.l	pl_timer(a5),d0
	blt.w	loc_211d6
	cmpi.w	#$390,pl_x(a5)
	bcc.w	loc_211d6
	clr.w	pl_speed(a5)
	jmp	player_run_draw

loc_211d6:
	move.w	#$2,pl_heading(a5)
	cmpi.w	#$1c8,pl_x(a5)
	blt.w	loc_211ec
	move.w	#$6,pl_heading(a5)

loc_211ec:
	move.w	pl_skill_speed(a5),pl_speed(a5)
	jmp	player_run_draw

; State 41. Stands behind the ball
player_penalty_wait:
	move.w	ball_x,d0
	move.w	ball_y,d1
	cmpi.w	#$2b8,d1
	blt.w	loc_21214
	subi.w	#$18,d1
	bra.w	loc_21218

loc_21214:
	addi.w	#$18,d1

loc_21218:
	jsr	run_to
	jmp	player_run_draw

; State 42. Takes the penalty. Joystick: aims with the moving cross, FIRE shoots, longer is harder
player_penalty_run:
	tst.l	tm_joystick(a0)
	bne.w	loc_21284
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	run_to
	bne.w	loc_2127e
	jsr	note_ball_owner
	move.l	a5,last_kicker
	move.w	#$1,d0
	movea.l	a0,a2
	jsr	team_set_state
	move.w	#$1,d0
	movea.l	a1,a2
	jsr	team_set_state
	movea.l	tm_players(a1),a2
	move.w	#$34,pl_state(a2)
	jsr	shoot_penalty
	clr.w	tm_owner(a0)
	clr.w	tm_owner(a1)

loc_2127e:
	jmp	player_run_draw

loc_21284:
	tst.w	aim_power
	bne.w	loc_212a2
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	loc_21376
	move.w	#$1,aim_power

loc_212a2:
	move.w	ball_x,d0
	move.w	ball_y,d1
	jsr	run_to
	move.w	#$96,pl_speed(a5)
	tst.w	d0
	bne.w	loc_21362
	jsr	note_ball_owner
	move.l	a5,last_kicker
	move.w	#$1,d0
	movea.l	a0,a2
	jsr	team_set_state
	move.w	#$1,d0
	movea.l	a1,a2
	jsr	team_set_state
	movea.l	tm_players(a1),a2
	move.w	#$34,pl_state(a2)
	lea.l	aim_blit,a3
	jsr	xor_erase
	move.w	aim_x,d0
	move.w	aim_y,d1
	sub.w	ball_x,d0
	sub.w	ball_y,d1
	muls.w	#$2ee0,d0
	muls.w	#$2ee0,d1
	move.l	d0,ball_vx
	move.l	d1,ball_vy
	move.w	aim_power,d2
	mulu.w	#$4e20,d2
	move.l	d2,ball_vz
	clr.w	tm_owner(a0)
	clr.w	tm_owner(a1)
	clr.w	aim_power
	clr.w	aim_active
	move.w	#$f,pl_no_touch(a5)
	lea.l	sound_penalty_kick,a2
	jsr	sfx_ch0_if_free
	jmp	player_run_draw

loc_21362:
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	loc_21376
	addi.w	#$1,aim_power

loc_21376:
	jsr	penalty_aim_draw
	jmp	player_run_draw

; Draws and moves the aiming cross
penalty_aim_draw:
	tst.w	aim_active
	bne.w	loc_213d6
	move.w	#$1,aim_active
	move.w	ball_x,aim_x
	move.w	ball_y,aim_y
	cmpi.w	#$2b8,aim_y
	bgt.w	loc_213c0
	subi.w	#$32,aim_y
	bra.w	loc_213c8

loc_213c0:
	addi.w	#$32,aim_y

loc_213c8:
	clr.l	aim_blit
	move.w	#$3,aim_step

loc_213d6:
	lea.l	aim_blit,a3
	move.w	aim_x,d0
	move.w	aim_y,d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	subi.w	#$8,d1
	move.w	#$60,d3
	cmpi.w	#$2b8,ball_y
	blt.w	loc_21410
	addi.w	#$64,d3

loc_21410:
	jsr	player_draw_xor
	move.w	aim_step,d4
	add.w	d4,aim_x
	cmpi.w	#$1fa,aim_x
	bgt.w	loc_2143a
	cmpi.w	#$196,aim_x
	bgt.w	loc_21440

loc_2143a:
	neg.w	aim_step

loc_21440:
	rts

; State 43. Stays outside the penalty area and 120 to 125 pixels from the spot
player_leave_area:
	cmpi.w	#$2b8,ball_y
	bgt.w	loc_214b0
	cmpi.l	#$3840,pl_ball_distance(a5)
	blt.w	loc_2148c
	cmpi.l	#$3d09,pl_ball_distance(a5)
	bge.w	loc_21474
	cmpi.w	#$d8,pl_y(a5)
	blt.w	loc_2148c
	bra.w	loc_21512

loc_21474:
	cmpi.w	#$d8,pl_y(a5)
	blt.w	loc_2148c
	cmpi.w	#$e8,pl_y(a5)
	blt.w	loc_21512
	bge.w	loc_214a4

loc_2148c:
	move.w	#$4,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	move.w	pl_skill_speed(a5),pl_speed(a5)
	jmp	player_run_draw

loc_214a4:
	jsr	run_to_formation_place
	jmp	player_run_draw

loc_214b0:
	cmpi.l	#$3840,pl_ball_distance(a5)
	blt.w	loc_214ee
	cmpi.l	#$3d09,pl_ball_distance(a5)
	bge.w	loc_214d6
	cmpi.w	#$498,pl_y(a5)
	bgt.w	loc_214ee
	bra.w	loc_21512

loc_214d6:
	cmpi.w	#$498,pl_y(a5)
	bgt.w	loc_214ee
	cmpi.w	#$488,pl_y(a5)
	bgt.w	loc_21512
	ble.w	loc_21506

loc_214ee:
	move.w	#$0,pl_heading(a5)
	move.w	#$ffff,pl_half_heading(a5)
	move.w	pl_skill_speed(a5),pl_speed(a5)
	jmp	player_run_draw

loc_21506:
	jsr	run_to_formation_place
	jmp	player_run_draw

loc_21512:
	clr.w	pl_speed(a5)
	jsr	face_ball
	jmp	player_run_draw
	dc.w	$0000

; No shot to bend
shot_reset:
	clr.l	shot_player
	rts

; state 1 under the joystick: run, dribble by touching the ball ahead, FIRE = tackle, header, trap or shot depending on where the ball is
joystick_play:
	move.w	#$ffff,pl_half_heading(a5)
	movea.l	tm_joystick(a0),a2
	tst.w	pl_number(a5)
	beq.w	loc_21c08
	cmpa.l	tm_owner(a0),a5
	beq.w	joystick_owns_ball
	tst.l	tm_owner(a1)
	beq.w	joystick_loose_ball
	movea.l	tm_owner(a1),a4
	tst.w	pl_number(a4)
	bne.w	joystick_opponent_owns
	jsr	joystick_run
	jmp	player_run_draw

; An opponent has the ball
joystick_opponent_owns:
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmpi.l	#$90,d0
	bgt.w	loc_21590
	jsr	joystick_run
	jsr	contest_ball
	jmp	player_run_draw

loc_21590:
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	loc_215ea
	cmpi.w	#$c,ball_z
	bgt.w	loc_215ea
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	joystick_win_ball
	jsr	take_ball
	move.w	#$b,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	jmp	player_run_draw

; Takes it from him
joystick_win_ball:
	jsr	take_ball
	jmp	player_run_draw

loc_215ea:
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	loc_2164e
	tst.w	js_fire_used(a2)
	bmi.w	loc_2164e
	cmpi.w	#$10,ball_z
	ble.w	joystick_start_slide
	move.w	#$d,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,js_fire_used(a2)
	jmp	player_header_draw

; FIRE, ball low: sliding tackle. This press of FIRE is then used up
joystick_start_slide:
	move.w	#$c,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	move.w	#$0,pl_target_x(a5)
	move.w	pl_skill_speed(a5),pl_speed(a5)
	asl.w	pl_speed(a5)
	move.w	#$ffff,js_fire_used(a2)
	jmp	player_tackle_draw

loc_2164e:
	jsr	joystick_run
	jmp	player_run_draw

; Nobody has the ball
joystick_loose_ball:
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	joystick_ball_away
	cmpi.w	#$c,ball_z
	bgt.w	joystick_ball_away
	tst.w	pl_no_touch(a5)
	ble.w	loc_21686
	jsr	joystick_run
	jmp	player_run_draw

loc_21686:
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	loc_216bc
	jsr	take_ball
	move.w	#$b,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	jmp	player_run_draw

loc_216bc:
	jsr	take_ball
	jmp	player_run_draw

; ... and it is out of reach. FIRE and high: header
joystick_ball_away:
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	loc_21710
	tst.w	js_fire_used(a2)
	bmi.w	loc_21704
	cmpi.w	#$10,ball_z
	ble.w	loc_21704
	move.w	#$d,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)
	move.w	#$ffff,js_fire_used(a2)
	jmp	player_header_draw

loc_21704:
	jsr	joystick_run
	jmp	player_run_draw

loc_21710:
	jsr	joystick_run
	jmp	player_run_draw

; He has the ball. FIRE just after a touch: shoots, then state 44 so the stick can bend it
joystick_owns_ball:
	tst.w	pl_no_touch(a5)
	ble.w	joystick_dribble_test
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	joystick_chip_test
	cmpi.l	#$100,pl_ball_distance(a5)
	bgt.w	loc_217be
	move.w	#$ffff,js_fire_used(a2)
	move.w	pl_heading(a5),d0
	jsr	shoot
	move.l	a5,last_kicker
	move.l	a5,shot_player
	move.w	pl_heading(a5),shot_direction
	move.w	#$2c,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_speed(a5)
	jmp	player_run_draw

; The stick pulled right back just after a touch: a lob
joystick_chip_test:
	move.w	(a2),d6
	bmi.w	loc_217be
	move.w	pl_heading(a5),d0
	sub.w	d6,d0
	bpl.w	loc_21788
	neg.w	d0

loc_21788:
	cmpi.w	#$4,d0
	blt.w	loc_21798
	move.w	#$8,d1
	sub.w	d0,d1
	move.w	d1,d0

loc_21798:
	cmpi.w	#$3,d0
	blt.w	loc_217b6
	move.w	pl_heading(a5),d4
	jsr	chip
	move.l	a5,last_kicker
	jmp	player_run_draw

loc_217b6:
	cmp.w	pl_heading(a5),d6
	bne.w	joystick_dribble_test

loc_217be:
	jsr	joystick_run
	jmp	player_run_draw

; The ball is at his feet. FIRE: traps it
joystick_dribble_test:
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	joystick_losing_ball
	cmpi.w	#$c,ball_z
	bgt.w	joystick_losing_ball
	move.w	#$12c,pl_hold(a5)
	jsr	note_ball_owner
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	joystick_knock_on
	move.w	#$b,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.l	ball_vx
	clr.l	ball_vy
	clr.l	ball_vz
	clr.w	pl_speed(a5)
	jmp	player_run_draw

; Pushes it on in the direction of the stick
joystick_knock_on:
	move.w	(a2),d6
	bmi.w	joystick_stand_still
	move.l	a5,last_player
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	d6,pl_heading(a5)
	jsr	dribble
	move.l	a5,last_kicker
	jmp	player_run_draw

; Stick centred: stops
joystick_stand_still:
	jsr	player_stop
	jmp	player_run_draw

; The ball is out of reach. Loses it when pl_hold has run out
joystick_losing_ball:
	subi.w	#$1,pl_hold(a5)
	bge.w	loc_21864
	clr.l	tm_owner(a0)

loc_21864:
	jsr	joystick_run
	jmp	player_run_draw

; State 10. Takes control of the second nearest player while the thrower throws
joystick_throw_in:
	move.w	#$ffff,pl_half_heading(a5)
	move.l	tm_second_nearest(a0),tm_controlled(a0)
	jmp	throw_in_state

; state 11: ball held still while FIRE is down. Released with a direction = pass that way, or shoot if nobody is there; released without = play on
joystick_trap:
	move.w	#$ffff,pl_half_heading(a5)
	cmpa.l	tm_owner(a0),a5
	bne.w	loc_21970
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bpl.w	loc_218cc
	move.l	pl_x(a5),ball_x
	move.l	pl_y(a5),ball_y
	move.w	(a2),d6
	bpl.w	loc_218be
	jsr	player_stop
	jmp	player_run_draw

loc_218be:
	move.w	d6,pl_heading(a5)
	clr.w	pl_speed(a5)
	jmp	player_run_draw

loc_218cc:
	move.w	(a2),d6
	bmi.w	loc_21970
	jsr	scan_for_pass
	move.w	pl_heading(a5),d0
	btst	d0,d2
	bne.w	loc_21938
	move.w	d0,d1
	addi.w	#$1,d0
	andi.w	#$7,d0
	btst	d0,d2
	beq.w	loc_21928
	subi.w	#$1,d1
	andi.w	#$7,d1
	btst	d1,d2
	beq.w	loc_21938
	lea.l	near_team_player,a3
	move.w	d0,d4
	lsl.w	#$2,d4
	movea.l	(a3,d4.w),a4
	move.l	pl_ball_distance(a4),d5
	move.w	d1,d4
	lsl.w	#$2,d4
	movea.l	(a3,d4.w),a4
	cmp.l	pl_ball_distance(a4),d5
	blt.w	loc_21938
	move.w	d1,d0
	bra.w	loc_21938

loc_21928:
	subi.w	#$1,d1
	andi.w	#$7,d1
	btst	d1,d2
	beq.w	loc_2194a
	move.w	d1,d0

loc_21938:
	jsr	pass_in_direction
	move.l	a5,last_kicker
	jmp	player_run_draw

loc_2194a:
	move.w	pl_skill_speed(a5),pl_speed(a5)
	movea.l	tm_joystick(a0),a2
	move.w	d6,pl_heading(a5)
	move.w	d6,d0
	jsr	shoot
	move.l	a5,last_kicker
	clr.l	tm_owner(a0)
	jmp	player_run_draw

loc_21970:
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	jmp	player_run_draw

; State 12. As player_tackle. Stays down while FIRE is held
joystick_tackle:
	move.w	#$ffff,pl_half_heading(a5)
	move.w	pl_speed(a5),d0
	asr.w	#$5,d0
	sub.w	d0,pl_speed(a5)
	cmpi.w	#$20,pl_speed(a5)
	bgt.w	loc_219c2
	clr.w	pl_speed(a5)
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bmi.w	loc_219bc
	clr.w	pl_frame(a5)
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_219bc:
	jmp	player_run_draw

loc_219c2:
	tst.l	tm_owner(a1)
	beq.w	loc_219ec
	movea.l	tm_owner(a1),a4
	move.w	pl_x(a4),d0
	move.w	pl_y(a4),d1
	jsr	distance_sq
	cmpi.l	#$64,d0
	bgt.w	loc_219ec
	jsr	foul_check

loc_219ec:
	cmpi.l	#$40,pl_ball_distance(a5)
	bgt.w	loc_21a24
	cmpi.w	#$c,ball_z
	bgt.w	loc_21a24
	tst.w	pl_no_touch(a5)
	bgt.w	loc_21a24
	jsr	note_ball_owner
	move.l	a5,last_kicker
	move.w	#$1,pl_target_x(a5)
	jsr	tackle_kick

loc_21a24:
	jmp	player_tackle_draw

; State 13. As player_header, but the stick gives the direction
joystick_header:
	move.w	#$ffff,pl_half_heading(a5)
	move.w	pl_frame(a5),d0
	bmi.w	loc_21a7e
	cmpi.l	#$24,pl_ball_distance(a5)
	bgt.w	loc_21a9e
	cmpi.w	#$18,ball_z
	bgt.w	loc_21a9e
	tst.w	pl_no_touch(a5)
	bgt.w	loc_21a66
	movea.l	tm_joystick(a0),a2
	move.w	(a2),d0
	bmi.w	loc_21a66
	move.w	d0,pl_heading(a5)

loc_21a66:
	jsr	note_ball_owner
	move.l	a5,last_kicker
	jsr	head_ball
	jmp	player_header_draw

loc_21a7e:
	clr.w	pl_speed(a5)
	movea.l	tm_joystick(a0),a2
	tst.w	js_fire(a2)
	bmi.w	loc_21a9e
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_frame(a5)

loc_21a9e:
	jmp	player_header_draw

; State 25. Shows the choice of nine corners, then kicks
player_corner_aim:
	move.w	#$ffff,pl_half_heading(a5)
	subi.w	#$1,corner_timer
	cmpi.w	#$32,corner_timer
	bne.w	loc_21aca
	jsr	corner_selector_run
	move.w	d0,corner_type

loc_21aca:
	tst.w	corner_timer
	bgt.w	loc_21b1c
	jsr	chase_ball_jump
	cmpa.l	tm_owner(a0),a5
	bne.w	loc_21b1c
	move.w	corner_type,d0
	jsr	corner_kick
	move.w	#$1,d0
	movea.l	a0,a2
	jsr	team_set_state
	tst.w	practice_mode
	bne.w	loc_21b0c
	movea.l	a1,a2
	jsr	team_set_state

loc_21b0c:
	jsr	note_ball_owner
	move.l	a5,last_kicker
	clr.w	pl_frame(a5)

loc_21b1c:
	jmp	player_run_draw

; new, state 44: after a shot, for as long as $1C runs, the stick bends the ball (after touch)
player_shot_follow:
	btst	#$1,ball_control_bits
	beq.w	loc_21ba4
	cmpa.l	tm_controlled(a0),a5
	bne.w	loc_21ba4
	tst.w	pl_no_touch(a5)
	ble.w	loc_21ba4
	movea.l	tm_joystick(a0),a2
	move.w	(a2),d0
	bmi.w	loc_21bb0
	sub.w	shot_direction,d0
	andi.w	#$7,d0
	lea.l	after_touch_table,a3
	move.w	d0,d1
	lsl.w	#$2,d1
	move.w	(a3,d1.w),d2
	bmi.w	loc_21b92
	add.w	shot_direction,d2
	andi.w	#$7,d2
	lea.l	direction_vectors,a4
	lsl.w	#$2,d2
	move.w	(a4,d2.w),d3
	muls.w	#$a,d3
	add.l	d3,ball_vx
	move.w	$2(a4,d2.w),d3
	muls.w	#$a,d3
	add.l	d3,ball_vy

loc_21b92:
	move.w	$2(a3,d1.w),d3
	muls.w	#$a,d3
	add.l	d3,ball_vz
	bra.w	loc_21bb0

loc_21ba4:
	move.w	#$1,pl_state(a5)
	move.w	#$ffff,pl_half_heading(a5)

loc_21bb0:
	jmp	player_run_draw
	jmp	fatal_exit

; A5 becomes the owner
take_ball:
	move.l	a5,tm_owner(a0)
	clr.l	tm_owner(a1)
	move.w	#$c8,pl_hold(a5)
	jsr	note_ball_owner
	rts

; Runs the way of the stick, a little faster than his skill: + 20. A2 = joystick
joystick_run:
	move.w	(a2),d6
	bmi.w	loc_21bea
	move.w	d6,pl_heading(a5)
	move.w	pl_skill_speed(a5),pl_speed(a5)
	addi.w	#$14,pl_speed(a5)
	rts

loc_21bea:
	clr.w	pl_speed(a5)
	rts

; Speed 0
player_stop:
	clr.w	pl_speed(a5)
	rts
	dc.w	$3b52,$0008,$3b6d,$0024,$000a,$066d,$0014,$000a
	dc.w	$4e75

loc_21c08:
	jmp	fatal_exit
	dc.w	$0000
