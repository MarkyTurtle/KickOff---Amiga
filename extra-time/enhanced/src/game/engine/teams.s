; teams.s - team set-up, formations, per-team update

player_init:
	clr.l	pl_blit(a5)
	move.w	d0,pl_number(a5)
	move.w	#$ffff,pl_half_heading(a5)
	clr.w	pl_heading(a5)
	clr.w	pl_frame(a5)
	clr.w	pl_unused_0e(a5)
	move.w	(a3)+,pl_x(a5)
	move.w	(a3)+,pl_y(a5)
	move.w	#$ffff,pl_radar_x(a5)
	move.w	#$0,pl_state(a5)
	move.w	#$0,pl_action(a5)
	clr.w	pl_times_tired(a5)
	clr.w	pl_speed_lost(a5)
	clr.w	pl_unused_34(a5)
	clr.w	pl_no_touch(a5)
	rts

; Start-up: A5 = free memory for the 22 players; moves it on behind them
teams_alloc:
	move.l	a5,team_a

; Clears all 22 players and gives them numbers, then teams_reset
teams_build:
	movea.l	team_a,a5
	lea.l	line_up_positions,a3
	moveq	#0,d0

loc_1fd9a:
	jsr	player_init(pc)
	adda.l	#pl_sizeof,a5
	addq.w	#$1,d0
	cmpi.w	#$b,d0
	bne.s	loc_1fd9a
	move.l	a5,team_b
	moveq	#0,d0

loc_1fdb4:
	jsr	player_init(pc)
	adda.l	#pl_sizeof,a5
	addq.w	#$1,d0
	cmpi.w	#$b,d0
	bne.s	loc_1fdb4
	jsr	teams_reset
	rts

; Nobody owns the ball, no nearest player, no formation loaded
teams_reset:
	lea.l	team_a,a2
	clr.l	tm_bar(a2)
	clr.l	tm_controlled(a2)
	clr.l	tm_joystick(a2)
	clr.l	tm_nearest(a2)
	clr.l	tm_second_nearest(a2)
	move.w	#$ffff,tm_formation(a2)
	lea.l	team_b,a2
	clr.l	tm_bar(a2)
	clr.l	tm_controlled(a2)
	clr.l	tm_joystick(a2)
	clr.l	tm_nearest(a2)
	clr.l	tm_second_nearest(a2)
	move.w	#$ffff,tm_formation(a2)
	clr.w	tired_player
	rts

; D1 = end, D2 = team, D3 = joystick, D4 = formation. Loads the formation, lines the players up in the tunnel, state 33
team_prepare_half:
	lea.l	team_a,a1
	tst.w	d2
	beq.w	loc_1fe28
	lea.l	team_b,a1

loc_1fe28:
	jsr	tactic_load
	movea.l	tm_players(a1),a5
	clr.l	tm_controlled(a1)
	move.l	d3,tm_joystick(a1)
	beq.w	loc_1fe4a
	movea.l	a5,a4
	adda.l	#pl_sizeof,a4
	move.l	a4,tm_controlled(a1)

loc_1fe4a:
	move.w	d1,tm_end(a1)
	clr.l	tm_owner(a1)
	clr.l	tm_bar(a1)
	lea.l	line_up_positions,a3
	move.w	#$a,d7

loc_1fe60:
	move.w	#$ffff,pl_half_heading(a5)
	move.w	pl_skill_speed(a5),pl_speed(a5)
	move.w	#$21,pl_state(a5)
	move.w	(a3)+,d1
	move.w	(a3)+,d2
	move.w	d1,d3
	subi.w	#$fa,d3
	tst.w	tm_end(a1)
	beq.w	loc_1fe8c
	move.w	#$570,d4
	sub.w	d2,d4
	move.w	d4,d2

loc_1fe8c:
	move.w	d1,pl_line_up_x(a5)
	move.w	d2,pl_line_up_y(a5)
	move.w	d3,pl_x(a5)
	move.w	d2,pl_y(a5)
	adda.l	#pl_sizeof,a5
	dbra	d7,loc_1fe60
	rts

; never called: would line a team up on the halfway line in state 4
team_halfway_line_up:
	lea.l	line_up_positions,a3
	move.w	#$a,d7

loc_1feb2:
	move.w	#$4,pl_state(a5)
	move.w	(a3)+,d1
	move.w	(a3)+,d2
	tst.w	tm_end(a1)
	beq.w	loc_1fecc
	move.w	#$570,d3
	sub.w	d2,d3
	move.w	d3,d2

loc_1fecc:
	move.w	d1,pl_target_x(a5)
	move.w	d2,pl_target_y(a5)
	adda.l	#pl_sizeof,a5
	dbra	d7,loc_1feb2
	rts

; Turns all 16 places of the 11 players of team A1 round, for the team that defends the other goal
tactic_mirror:
	movem.l	d0-d7/a0-a6,-(a7)
	movea.l	tm_players(a1),a5
	move.w	#$a,d7

loc_1feec:
	move.w	#$0,d6

loc_1fef0:
	move.w	#$570,d0
	sub.w	pl_place_y(a5,d6.w),d0
	move.w	d0,pl_place_y(a5,d6.w)
	move.w	#$390,d0
	sub.w	pl_place_x(a5,d6.w),d0
	move.w	d0,pl_place_x(a5,d6.w)
	addq.w	#$4,d6
	cmpi.w	#$40,d6
	bne.s	loc_1fef0
	adda.l	#pl_sizeof,a5
	dbra	d7,loc_1feec
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; TACTxxx.DAT and the new ones, from tactic_files: 10 outfield players, 80 bytes each = 20 (x, y) places
tactic_load:
	cmp.w	tm_formation(a1),d4
	beq.w	loc_1ffba
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	d4,d0
	lsl.w	#$2,d0
	lea.l	tactic_files,a2
	movea.l	(a2,d0.w),a2
	move.l	a2,d1
	move.l	#tactic_buffer,d2
	jsr	load_file
	movea.l	d2,a3
	movea.l	tm_players(a1),a5
	adda.l	#pl_sizeof,a5
	move.w	#$9,d7

loc_1ff5c:
	lea.l	pl_place_x(a5),a2
	moveq	#$4f,d3
.copy:
	move.b	(a3)+,(a2)+
	dbra	d3,.copy
	adda.l	#pl_sizeof,a5
	dbra	d7,loc_1ff5c
	move.w	d4,tm_formation(a1)
	move.w	#$46,d0
	movea.l	tm_players(a1),a5
	move.w	#$f,d1

loc_1ff9a:
	move.w	#$1c8,(a5,d0.w)
	move.w	#$12,pl_x_fraction(a5,d0.w)
	addq.l	#$4,d0
	dbra	d1,loc_1ff9a
	movem.l	(a7)+,d0-d7/a0-a6
	tst.w	d1
	beq.w	loc_1ffba
	jsr	tactic_mirror(pc)

loc_1ffba:
	rts

; Every frame: both teams, and which player tires this time
teams_update:
	subq.w	#$1,tired_player
	bge.w	loc_1ffce
	move.w	#$32,tired_player

loc_1ffce:
	lea.l	team_a,a0
	lea.l	team_b,a1
	move.w	#$0,kit_frame_offset
	move.w	#$4,radar_planes
	jsr	team_update
	lea.l	team_b,a0
	lea.l	team_a,a1
	move.w	#$2,radar_planes
	move.w	#$64,kit_frame_offset

; One team: tires the player whose turn it is, gives him his distance to the ball, runs his state, and finds the two nearest to the ball
team_update:
	movea.l	tm_players(a0),a5
	move.l	#$7fffffff,nearest_distance
	move.l	#$7fffffff,second_distance
	clr.w	tm_unused_3a(a0)
	move.w	#$a,d7

loc_2002c:
	tst.w	pl_state(a5)
	beq.w	loc_2009e
	move.w	match_clock_low,d0
	and.w	tiring_mask,d0
	addq.w	#$1,d0
	cmp.w	pl_number(a5),d0
	bne.w	loc_20092
	tst.w	clock_running
	beq.w	loc_20092
	move.l	#$ff37,d0
	move.w	pl_skill_stamina(a5),d1
	ext.l	d1
	lsl.l	#$1,d1
	add.l	d1,d0
	lsr.l	#$1,d0
	move.l	pl_skill_speed(a5),d1
	lsr.l	#$8,d1
	mulu.w	d1,d0
	lsr.l	#$7,d0
	cmpi.l	#$3c0000,d0
	blt.w	loc_2007e
	move.l	d0,pl_skill_speed(a5)

loc_2007e:
	tst.w	pl_speed_lost(a5)
	beq.w	loc_20092
	addi.w	#$1,pl_skill_speed(a5)
	subi.w	#$1,pl_speed_lost(a5)

loc_20092:
	jsr	player_update
	move.w	radar_planes,d6

loc_2009e:
	jsr	radar_player
	adda.l	#pl_sizeof,a5
	dbra	d7,loc_2002c
	tst.l	tm_bar(a0)
	beq.w	loc_200ee
	movea.l	tm_bar(a0),a2
	move.w	tm_bar_left(a0),d0
	eor.w	d0,(a2)
	move.w	tm_bar_right(a0),d0
	eor.w	d0,$2(a2)
	tst.w	ball_control
	beq.w	loc_200ea
	move.w	tm_bar_left_2(a0),d0
	eor.w	d0,$2a(a2)
	eor.w	d0,$54(a2)
	move.w	tm_bar_right_2(a0),d0
	eor.w	d0,$2c(a2)
	eor.w	d0,$56(a2)

loc_200ea:
	clr.l	tm_bar(a0)

loc_200ee:
	tst.l	tm_joystick(a0)
	beq.w	loc_2019c
	movea.l	tm_controlled(a0),a5
	tst.l	pl_blit(a5)
	beq.w	loc_2019c
	move.w	pl_x(a5),d0
	move.w	pl_y(a5),d1
	sub.w	draw_offset_x,d0
	sub.w	draw_offset_y,d1
	subi.w	#$8,d0
	addi.w	#$8,d1
	mulu.w	#$7e,d1
	ext.l	d0
	divu.w	#$10,d0
	lsl.w	#$1,d0
	add.w	d0,d1
	movea.l	players_layer,a2
	adda.l	d1,a2
	swap	d0
	move.l	a2,tm_bar(a0)
	move.w	d0,d2
	lsl.w	#$2,d0
	lea.l	marker_masks,a3
	move.w	(a3,d0.w),d1
	move.w	d1,tm_bar_left(a0)
	eor.w	d1,(a2)
	move.w	$2(a3,d0.w),d1
	move.w	d1,tm_bar_right(a0)
	eor.w	d1,$2(a2)
	tst.w	ball_control
	beq.w	loc_2019c
	moveq	#0,d1
	move.w	pl_no_touch(a5),d0
	beq.w	loc_20182
	andi.w	#$f,d0
	eori.w	#$f,d0
	addq.w	#$1,d0
	lsl.w	#$2,d0
	move.w	(a3,d0.w),d1
	swap	d1
	lsr.l	d2,d1

loc_20182:
	move.w	d1,tm_bar_right_2(a0)
	eor.w	d1,$2c(a2)
	eor.w	d1,$56(a2)
	swap	d1
	move.w	d1,tm_bar_left_2(a0)
	eor.w	d1,$2a(a2)
	eor.w	d1,$54(a2)

loc_2019c:
	move.l	nearest_player,tm_nearest(a0)
	move.l	second_player,tm_second_nearest(a0)
	jsr	choose_controlled_player
	rts

; No aiming cross on the screen
aim_reset:
	clr.w	aim_active
	clr.w	aim_power
	jsr	shot_reset
	rts

; Within 12 pixels of a side line: turns him to face the pitch
player_turn_at_side:
	cmpi.w	#$c,pl_x(a5)
	blt.w	loc_201e6
	cmpi.w	#$378,pl_x(a5)
	blt.w	loc_201ec
	move.w	#$6,pl_heading(a5)
	bra.w	loc_201ec

loc_201e6:
	move.w	#$2,pl_heading(a5)

loc_201ec:
	rts
