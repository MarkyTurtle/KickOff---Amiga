; teams.s - team set-up, formations, per-team update


player_init:
	clr.l	pl_blit(a5)                         	; 1f708
	move.w	d0,pl_number(a5)                    	; 1f70c
	move.w	#$ffff,pl_half_heading(a5)          	; 1f710
	clr.w	pl_heading(a5)                      	; 1f716
	clr.w	pl_frame(a5)                        	; 1f71a
	clr.w	pl_unused_0e(a5)                    	; 1f71e
	move.w	(a3)+,pl_x(a5)                      	; 1f722
	move.w	(a3)+,pl_y(a5)                      	; 1f726
	move.w	#$ffff,pl_radar_x(a5)               	; 1f72a
	move.w	#$0,pl_state(a5)                    	; 1f730  absent
	move.w	#$0,pl_action(a5)                   	; 1f736  no action
	clr.w	pl_times_tired(a5)                  	; 1f73c
	clr.w	pl_speed_lost(a5)                   	; 1f740
	clr.w	pl_unused_34(a5)                    	; 1f744
	clr.w	pl_no_touch(a5)                     	; 1f748
	rts	                                    	; 1f74c

; Start-up: A5 = free memory for the 22 players; moves it on behind them
teams_alloc:
	move.l	a5,team_a                           	; 1f74e

; Clears all 22 players and gives them numbers, then teams_reset
teams_build:
	movea.l	team_a,a5                           	; 1f754
	lea.l	line_up_positions,a3                        	; 1f75a
	moveq	#0,d0                               	; 1f760

loc_1f762:
	jsr	player_init(pc)                       	; 1f762
	adda.l	#pl_sizeof,a5                       	; 1f766
	addq.w	#$1,d0                              	; 1f76c
	cmpi.w	#$b,d0                              	; 1f76e
	bne.s	loc_1f762                           	; 1f772
	move.l	a5,team_b                           	; 1f774
	moveq	#0,d0                               	; 1f77a

loc_1f77c:
	jsr	player_init(pc)                       	; 1f77c
	adda.l	#pl_sizeof,a5                       	; 1f780
	addq.w	#$1,d0                              	; 1f786
	cmpi.w	#$b,d0                              	; 1f788
	bne.s	loc_1f77c                           	; 1f78c
	jsr	teams_reset                           	; 1f78e
	rts	                                    	; 1f794

; Nobody owns the ball, no nearest player, no formation loaded
teams_reset:
	lea.l	team_a,a2                           	; 1f796
	clr.l	tm_bar(a2)                          	; 1f79c
	clr.l	tm_controlled(a2)                   	; 1f7a0
	clr.l	tm_joystick(a2)                     	; 1f7a4
	clr.l	tm_nearest(a2)                      	; 1f7a8
	clr.l	tm_second_nearest(a2)               	; 1f7ac
	move.w	#$ffff,tm_formation(a2)             	; 1f7b0
	lea.l	team_b,a2                           	; 1f7b6
	clr.l	tm_bar(a2)                          	; 1f7bc
	clr.l	tm_controlled(a2)                   	; 1f7c0
	clr.l	tm_joystick(a2)                     	; 1f7c4
	clr.l	tm_nearest(a2)                      	; 1f7c8
	clr.l	tm_second_nearest(a2)               	; 1f7cc
	move.w	#$ffff,tm_formation(a2)             	; 1f7d0
	clr.w	tired_player                           	; 1f7d6
	rts	                                    	; 1f7dc

; D1 = end, D2 = team, D3 = joystick, D4 = formation. Loads the formation, lines the players up in the tunnel, state 33
team_prepare_half:
	lea.l	team_a,a1                           	; 1f7de
	tst.w	d2                                  	; 1f7e4
	beq.w	loc_1f7f0                           	; 1f7e6
	lea.l	team_b,a1                           	; 1f7ea

loc_1f7f0:
	jsr	tactic_load                         	; 1f7f0
	movea.l	tm_players(a1),a5                   	; 1f7f6
	clr.l	tm_controlled(a1)                   	; 1f7fa
	move.l	d3,tm_joystick(a1)                  	; 1f7fe
	beq.w	loc_1f812                           	; 1f802
	movea.l	a5,a4                               	; 1f806
	adda.l	#pl_sizeof,a4                       	; 1f808
	move.l	a4,tm_controlled(a1)                	; 1f80e

loc_1f812:
	move.w	d1,tm_end(a1)                       	; 1f812
	clr.l	tm_owner(a1)                        	; 1f816
	clr.l	tm_bar(a1)                          	; 1f81a
	lea.l	line_up_positions,a3                        	; 1f81e
	move.w	#$a,d7                              	; 1f824

loc_1f828:
	move.w	#$ffff,pl_half_heading(a5)          	; 1f828
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 1f82e
	move.w	#$21,pl_state(a5)                   	; 1f834  state 33: player_line_up
	move.w	(a3)+,d1                            	; 1f83a
	move.w	(a3)+,d2                            	; 1f83c
	move.w	d1,d3                               	; 1f83e
	subi.w	#$2ee,d3                            	; 1f840
	tst.w	tm_end(a1)                          	; 1f844
	beq.w	loc_1f854                           	; 1f848
	move.w	#$570,d4                            	; 1f84c
	sub.w	d2,d4                               	; 1f850
	move.w	d4,d2                               	; 1f852

loc_1f854:
	move.w	d1,pl_line_up_x(a5)                 	; 1f854
	move.w	d2,pl_line_up_y(a5)                 	; 1f858
	move.w	d3,pl_x(a5)                         	; 1f85c
	move.w	d2,pl_y(a5)                         	; 1f860
	adda.l	#pl_sizeof,a5                       	; 1f864
	dbra	d7,loc_1f828                        	; 1f86a
	rts	                                    	; 1f86e

; never called: would line a team up on the halfway line in state 4
team_halfway_line_up:
	lea.l	line_up_positions,a3                        	; 1f870
	move.w	#$a,d7                              	; 1f876

loc_1f87a:
	move.w	#$4,pl_state(a5)                    	; 1f87a  state 4: player_walk_off
	move.w	(a3)+,d1                            	; 1f880
	move.w	(a3)+,d2                            	; 1f882
	tst.w	tm_end(a1)                          	; 1f884
	beq.w	loc_1f894                           	; 1f888
	move.w	#$570,d3                            	; 1f88c
	sub.w	d2,d3                               	; 1f890
	move.w	d3,d2                               	; 1f892

loc_1f894:
	move.w	d1,pl_target_x(a5)                  	; 1f894
	move.w	d2,pl_target_y(a5)                  	; 1f898
	adda.l	#pl_sizeof,a5                       	; 1f89c
	dbra	d7,loc_1f87a                        	; 1f8a2
	rts	                                    	; 1f8a6

; Turns all 16 places of the 11 players of team A1 round, for the team that defends the other goal
tactic_mirror:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 1f8a8
	movea.l	tm_players(a1),a5                   	; 1f8ac
	move.w	#$a,d7                              	; 1f8b0

loc_1f8b4:
	move.w	#$0,d6                              	; 1f8b4

loc_1f8b8:
	move.w	#$570,d0                            	; 1f8b8
	sub.w	pl_place_y(a5,d6.w),d0              	; 1f8bc
	move.w	d0,pl_place_y(a5,d6.w)              	; 1f8c0
	move.w	#$390,d0                            	; 1f8c4
	sub.w	pl_place_x(a5,d6.w),d0              	; 1f8c8
	move.w	d0,pl_place_x(a5,d6.w)              	; 1f8cc
	addq.w	#$4,d6                              	; 1f8d0
	cmpi.w	#$40,d6                             	; 1f8d2
	bne.s	loc_1f8b8                           	; 1f8d6
	adda.l	#pl_sizeof,a5                       	; 1f8d8
	dbra	d7,loc_1f8b4                        	; 1f8de
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1f8e2
	rts	                                    	; 1f8e6

; TACTxxx.DAT: 10 outfield players, 64 bytes each = 16 (x,y) targets. Slots 0-11 = pitch zone of the ball, 12-15 = set pieces. Last 60 bytes of each file are never read
tactic_load:
	cmp.w	tm_formation(a1),d4                 	; 1f8e8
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
	lea.l	file_tact424,a2                        	; 1f918
	bra.w	loc_1f93c                           	; 1f91e

loc_1f922:
	lea.l	file_tact433,a2                        	; 1f922
	bra.w	loc_1f93c                           	; 1f928

loc_1f92c:
	lea.l	file_tact442,a2                        	; 1f92c
	bra.w	loc_1f93c                           	; 1f932

loc_1f936:
	lea.l	file_tact532,a2                        	; 1f936

loc_1f93c:
	move.l	a2,d1
	move.l	#tactic_buffer,d2
	jsr	load_file
	movea.l	d2,a3
	movea.l	tm_players(a1),a5
	adda.l	#pl_sizeof,a5
	move.w	#$9,d7

loc_1f95e:
	lea.l	pl_place_x(a5),a2
	moveq	#$3f,d3
.copy:
	move.b	(a3)+,(a2)+
	dbra	d3,.copy
	adda.l	#pl_sizeof,a5
	dbra	d7,loc_1f95e
	move.w	d4,tm_formation(a1)                 	; 1f98c
	move.w	#$46,d0                             	; 1f990
	movea.l	tm_players(a1),a5                   	; 1f994
	move.w	#$f,d1                              	; 1f998

loc_1f99c:
	move.w	#$1c8,(a5,d0.w)                     	; 1f99c
	move.w	#$12,pl_x_fraction(a5,d0.w)         	; 1f9a2
	addq.l	#$4,d0                              	; 1f9a8
	dbra	d1,loc_1f99c                        	; 1f9aa
	movem.l	(a7)+,d0-d7/a0-a6                   	; 1f9ae
	tst.w	d1                                  	; 1f9b2
	beq.w	loc_1f9bc                           	; 1f9b4
	jsr	tactic_mirror(pc)                   	; 1f9b8

loc_1f9bc:
	rts	                                    	; 1f9bc

; Every frame: both teams, and which player tires this time
teams_update:
	subq.w	#$1,tired_player                       	; 1f9be
	bge.w	loc_1f9d0                           	; 1f9c4
	move.w	#$32,tired_player                      	; 1f9c8

loc_1f9d0:
	lea.l	team_a,a0                           	; 1f9d0
	lea.l	team_b,a1                           	; 1f9d6
	move.w	#$0,kit_frame_offset                       	; 1f9dc
	move.w	#$4,radar_planes                       	; 1f9e4
	jsr	team_update                         	; 1f9ec
	lea.l	team_b,a0                           	; 1f9f2
	lea.l	team_a,a1                           	; 1f9f8
	move.w	#$2,radar_planes                       	; 1f9fe
	move.w	#$64,kit_frame_offset                      	; 1fa06

; One team: tires a player, gives him his distance to the ball, runs his state, and finds the two nearest to the ball
team_update:
	movea.l	tm_players(a0),a5                   	; 1fa0e
	move.l	#$7fffffff,nearest_distance                	; 1fa12
	move.l	#$7fffffff,second_distance                	; 1fa1c
	clr.w	tm_unused_36(a0)                    	; 1fa26
	move.w	#$a,d7                              	; 1fa2a

loc_1fa2e:
	tst.w	pl_state(a5)                        	; 1fa2e
	beq.w	loc_1fa86                           	; 1fa32
	move.w	tired_player,d0                        	; 1fa36
	cmp.w	pl_number(a5),d0                    	; 1fa3c
	bne.w	loc_1fa7a                           	; 1fa40
	tst.w	pl_number(a5)                       	; 1fa44
	beq.w	loc_1fa7a                           	; 1fa48
		; tiring: once every 51 frames speed -= speed / (stamina*80 + 2000)
	addq.w	#$1,pl_times_tired(a5)              	; 1fa4c
	move.w	pl_skill_stamina(a5),d0             	; 1fa50
	mulu.w	#$50,d0                             	; 1fa54
	addi.l	#$7d0,d0                            	; 1fa58
	move.l	pl_skill_speed(a5),d1               	; 1fa5e
	divu.w	d0,d1                               	; 1fa62
	ext.l	d1                                  	; 1fa64
	sub.l	d1,pl_skill_speed(a5)               	; 1fa66
	tst.w	pl_speed_lost(a5)                   	; 1fa6a
	beq.w	loc_1fa7a                           	; 1fa6e
	addq.w	#$1,pl_skill_speed(a5)              	; 1fa72
	subq.w	#$1,pl_speed_lost(a5)               	; 1fa76

loc_1fa7a:
	jsr	player_update                       	; 1fa7a
	move.w	radar_planes,d6                        	; 1fa80

loc_1fa86:
	jsr	radar_player                           	; 1fa86
	adda.l	#pl_sizeof,a5                       	; 1fa8c
	dbra	d7,loc_1fa2e                        	; 1fa92
	tst.l	tm_bar(a0)                          	; 1fa96
	beq.w	loc_1fab4                           	; 1fa9a
	movea.l	tm_bar(a0),a2                       	; 1fa9e
	move.w	tm_bar_left(a0),d0                  	; 1faa2
	eor.w	d0,(a2)                             	; 1faa6
	move.w	tm_bar_right(a0),d0                 	; 1faa8
	eor.w	d0,$2(a2)                           	; 1faac
	clr.l	tm_bar(a0)                          	; 1fab0

loc_1fab4:
	tst.l	tm_joystick(a0)                     	; 1fab4
	beq.w	loc_1fb1e                           	; 1fab8
	movea.l	tm_controlled(a0),a5                	; 1fabc
	tst.l	pl_blit(a5)                         	; 1fac0
	beq.w	loc_1fb1e                           	; 1fac4
	move.w	pl_x(a5),d0                         	; 1fac8
	move.w	pl_y(a5),d1                         	; 1facc
	sub.w	draw_offset_x,d0                        	; 1fad0
	sub.w	draw_offset_y,d1                        	; 1fad6
	subi.w	#$8,d0                              	; 1fadc
	addi.w	#$8,d1                              	; 1fae0
	mulu.w	#$7e,d1                             	; 1fae4
	ext.l	d0                                  	; 1fae8
	divu.w	#$10,d0                             	; 1faea
	lsl.w	#$1,d0                              	; 1faee
	add.w	d0,d1                               	; 1faf0
	movea.l	players_layer,a2                        	; 1faf2
	adda.l	d1,a2                               	; 1faf8
	swap	d0                                  	; 1fafa
	move.l	a2,tm_bar(a0)                       	; 1fafc
	lsl.w	#$2,d0                              	; 1fb00
	lea.l	marker_masks,a3                        	; 1fb02
	move.w	(a3,d0.w),d1                        	; 1fb08
	move.w	d1,tm_bar_left(a0)                  	; 1fb0c
	eor.w	d1,(a2)                             	; 1fb10
	move.w	$2(a3,d0.w),d1                      	; 1fb12
	move.w	d1,tm_bar_right(a0)                 	; 1fb16
	eor.w	d1,$2(a2)                           	; 1fb1a

loc_1fb1e:
	move.l	nearest_player,tm_nearest(a0)       	; 1fb1e
	move.l	second_player,tm_second_nearest(a0) 	; 1fb26
	jsr	choose_controlled_player            	; 1fb2e
	rts	                                    	; 1fb34
	dc.w	$0000                               	; 1fb36

; No aiming cross on the screen
aim_reset:
	clr.w	aim_active                           	; 1fb38
	clr.w	aim_power                           	; 1fb3e
	rts	                                    	; 1fb44

; Within 12 pixels of a side line: turns his heading round with turn_round_table
player_turn_at_side:
	cmpi.w	#$c,pl_x(a5)                        	; 1fb46
	blt.w	loc_1fb5a                           	; 1fb4c
	cmpi.w	#$378,pl_x(a5)                      	; 1fb50
	blt.w	loc_1fb6e                           	; 1fb56

loc_1fb5a:
	move.w	pl_heading(a5),d0                   	; 1fb5a
	lea.l	turn_round_table,a2                        	; 1fb5e
	move.b	(a2,d0.w),d0                        	; 1fb64
	ext.w	d0                                  	; 1fb68
	move.w	d0,pl_heading(a5)                   	; 1fb6a

loc_1fb6e:
	rts	                                    	; 1fb6e
