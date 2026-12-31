; kicks.s - directions, choosing and making passes, shots, throws, corners, player selection


team_set_state:
	movea.l	tm_players(a2),a2                   	; 214a8
	move.w	#$a,d1                              	; 214ac

loc_214b0:
	tst.w	pl_state(a2)                        	; 214b0
	beq.w	loc_214bc                           	; 214b4
	move.w	d0,pl_state(a2)                     	; 214b8

loc_214bc:
	adda.l	#pl_sizeof,a2                       	; 214bc
	dbra	d1,loc_214b0                        	; 214c2
	rts	                                    	; 214c6

; Turns A5 towards the ball
face_ball:
	move.w	ball_x,d0                           	; 214c8
	move.w	ball_y,d1                           	; 214ce

; like direction_to, and also works out one of 16 half-directions. Keeps the old direction until the new one is 2 half-steps away, so players do not flicker between two
goal_direction_zone:
	moveq	#0,d4                               	; 214d4
	moveq	#0,d5                               	; 214d6
	sub.w	pl_x(a5),d0                         	; 214d8
	sub.w	pl_y(a5),d1                         	; 214dc
	move.w	d0,d2                               	; 214e0
	move.w	d1,d3                               	; 214e2
	tst.w	d2                                  	; 214e4
	bpl.w	loc_214ec                           	; 214e6
	neg.w	d2                                  	; 214ea

loc_214ec:
	tst.w	d3                                  	; 214ec
	bpl.w	loc_214f4                           	; 214ee
	neg.w	d3                                  	; 214f2

loc_214f4:
	cmp.w	d3,d2                               	; 214f4
	ble.w	loc_214fc                           	; 214f6
	moveq	#1,d5                               	; 214fa

loc_214fc:
	tst.w	d0                                  	; 214fc
	bge.w	loc_21506                           	; 214fe
	eori.w	#$7,d5                              	; 21502

loc_21506:
	tst.w	d1                                  	; 21506
	ble.w	loc_21510                           	; 21508
	eori.w	#$3,d5                              	; 2150c

loc_21510:
	asl.w	#$1,d2                              	; 21510
	cmp.w	d3,d2                               	; 21512
	bge.w	loc_21526                           	; 21514
	tst.w	d1                                  	; 21518
	ble.w	loc_21554                           	; 2151a
	moveq	#4,d4                               	; 2151e
	jmp	loc_21554                           	; 21520

loc_21526:
	asr.w	#$1,d2                              	; 21526
	asl.w	#$1,d3                              	; 21528
	cmp.w	d2,d3                               	; 2152a
	bge.w	loc_21540                           	; 2152c
	moveq	#2,d4                               	; 21530
	tst.w	d0                                  	; 21532
	bge.w	loc_21554                           	; 21534
	moveq	#6,d4                               	; 21538
	jmp	loc_21554                           	; 2153a

loc_21540:
	moveq	#1,d4                               	; 21540
	tst.w	d0                                  	; 21542
	bge.w	loc_2154a                           	; 21544
	moveq	#7,d4                               	; 21548

loc_2154a:
	tst.w	d1                                  	; 2154a
	ble.w	loc_21554                           	; 2154c
	eori.w	#$2,d4                              	; 21550

loc_21554:
	move.w	d4,d2                               	; 21554
	move.w	d5,d3                               	; 21556
	sub.w	d3,d2                               	; 21558
	andi.w	#$7,d2                              	; 2155a
	lsl.w	#$1,d3                              	; 2155e
	add.w	d2,d3                               	; 21560
	move.w	d3,d2                               	; 21562
	tst.w	pl_half_heading(a5)                 	; 21564
	bmi.w	loc_21586                           	; 21568
	sub.w	pl_half_heading(a5),d2              	; 2156c
	cmpi.w	#$8,d2                              	; 21570
	blt.w	loc_2157a                           	; 21574
	neg.w	d2                                  	; 21578

loc_2157a:
	andi.w	#$f,d2                              	; 2157a
	cmpi.w	#$2,d2                              	; 2157e
	blt.w	loc_2158e                           	; 21582

loc_21586:
	move.w	d4,pl_heading(a5)                   	; 21586
	move.w	d3,pl_half_heading(a5)              	; 2158a

loc_2158e:
	rts	                                    	; 2158e

; D0,D1 = target -> D4 = compass direction 0-7
direction_to:
	move.w	d2,direction_save_d2                        	; 21590
	move.w	d3,direction_save_d3                        	; 21596
	moveq	#0,d4                               	; 2159c
	sub.w	pl_x(a5),d0                         	; 2159e
	sub.w	pl_y(a5),d1                         	; 215a2
	move.w	d0,d2                               	; 215a6
	move.w	d1,d3                               	; 215a8
	tst.w	d2                                  	; 215aa
	bpl.w	loc_215b2                           	; 215ac
	neg.w	d2                                  	; 215b0

loc_215b2:
	tst.w	d3                                  	; 215b2
	bpl.w	loc_215ba                           	; 215b4
	neg.w	d3                                  	; 215b8

loc_215ba:
	asl.w	#$1,d2                              	; 215ba
	cmp.w	d3,d2                               	; 215bc
	bge.w	loc_215d0                           	; 215be
	tst.w	d1                                  	; 215c2
	ble.w	loc_215fe                           	; 215c4
	moveq	#4,d4                               	; 215c8
	jmp	loc_215fe                           	; 215ca

loc_215d0:
	asr.w	#$1,d2                              	; 215d0
	asl.w	#$1,d3                              	; 215d2
	cmp.w	d2,d3                               	; 215d4
	bge.w	loc_215ea                           	; 215d6
	moveq	#2,d4                               	; 215da
	tst.w	d0                                  	; 215dc
	bge.w	loc_215fe                           	; 215de
	moveq	#6,d4                               	; 215e2
	jmp	loc_215fe                           	; 215e4

loc_215ea:
	moveq	#1,d4                               	; 215ea
	tst.w	d0                                  	; 215ec
	bge.w	loc_215f4                           	; 215ee
	moveq	#7,d4                               	; 215f2

loc_215f4:
	tst.w	d1                                  	; 215f4
	ble.w	loc_215fe                           	; 215f6
	eori.w	#$2,d4                              	; 215fa

loc_215fe:
	move.w	direction_save_d2,d2                        	; 215fe
	move.w	direction_save_d3,d3                        	; 21604
	rts	                                    	; 2160a

; D2 and D3 are saved here instead of on the stack
direction_save_d2:
	dc.w	$0000                               	; 2160c

; See direction_save_d2
direction_save_d3:
	dc.w	$0000                               	; 2160e

; D4 = direction from A5 to the ball
direction_to_ball:
	move.w	d2,ball_direction_save_d2                        	; 21610
	move.w	d3,ball_direction_save_d3                        	; 21616
	move.w	pl_x(a5),d0                         	; 2161c
	move.w	pl_y(a5),d1                         	; 21620
	moveq	#0,d4                               	; 21624
	sub.w	ball_x,d0                           	; 21626
	sub.w	ball_y,d1                           	; 2162c
	move.w	d0,d2                               	; 21632
	move.w	d1,d3                               	; 21634
	tst.w	d2                                  	; 21636
	bpl.w	loc_2163e                           	; 21638
	neg.w	d2                                  	; 2163c

loc_2163e:
	tst.w	d3                                  	; 2163e
	bpl.w	loc_21646                           	; 21640
	neg.w	d3                                  	; 21644

loc_21646:
	asl.w	#$1,d2                              	; 21646
	cmp.w	d3,d2                               	; 21648
	bge.w	loc_2165c                           	; 2164a
	tst.w	d1                                  	; 2164e
	ble.w	loc_2168a                           	; 21650
	moveq	#4,d4                               	; 21654
	jmp	loc_2168a                           	; 21656

loc_2165c:
	asr.w	#$1,d2                              	; 2165c
	asl.w	#$1,d3                              	; 2165e
	cmp.w	d2,d3                               	; 21660
	bge.w	loc_21676                           	; 21662
	moveq	#2,d4                               	; 21666
	tst.w	d0                                  	; 21668
	bge.w	loc_2168a                           	; 2166a
	moveq	#6,d4                               	; 2166e
	jmp	loc_2168a                           	; 21670

loc_21676:
	moveq	#1,d4                               	; 21676
	tst.w	d0                                  	; 21678
	bge.w	loc_21680                           	; 2167a
	moveq	#7,d4                               	; 2167e

loc_21680:
	tst.w	d1                                  	; 21680
	ble.w	loc_2168a                           	; 21682
	eori.w	#$2,d4                              	; 21686

loc_2168a:
	addq.w	#$4,d4                              	; 2168a
	andi.w	#$7,d4                              	; 2168c
	move.w	ball_direction_save_d2,d2                        	; 21690
	move.w	ball_direction_save_d3,d3                        	; 21696
	rts	                                    	; 2169c

; The same for direction_to_ball
ball_direction_save_d2:
	dc.w	$0000                               	; 2169e

; See ball_direction_save_d2
ball_direction_save_d3:
	dc.w	$0000                               	; 216a0

; steers ahead of a fast ball using intercept_table
run_at_ball:
	move.w	ball_x,d0                           	; 216a2
	move.w	ball_y,d1                           	; 216a8
	jsr	goal_direction_zone(pc)             	; 216ae
	cmpi.l	#$7530,ball_speed_sq                    	; 216b2
	ble.w	loc_216de                           	; 216bc
	cmpi.w	#$2,d2                              	; 216c0
	blt.w	loc_216de                           	; 216c4
	lsl.w	#$3,d3                              	; 216c8
	lea.l	intercept_table(pc,d3.w),a6               	; 216ca
	move.w	ball_direction,d0                        	; 216ce
	move.b	(a6,d0.w),d0                        	; 216d4
	ext.w	d0                                  	; 216d8
	move.w	d0,pl_heading(a5)                   	; 216da

loc_216de:
	rts	                                    	; 216de

; [half-direction to the ball][direction the ball moves] -> direction to run
intercept_table:
	dc.w	$0000,$0101,$0000,$0700,$0101,$0102,$0101,$0000	; 216e0
	dc.w	$0101,$0102,$0201,$0100,$0102,$0202,$0302,$0201	; 216f0
	dc.w	$0102,$0202,$0303,$0202,$0202,$0303,$0304,$0303	; 21700
	dc.w	$0302,$0303,$0304,$0403,$0403,$0304,$0404,$0504	; 21710
	dc.w	$0404,$0304,$0404,$0505,$0505,$0404,$0505,$0506	; 21720
	dc.w	$0605,$0504,$0505,$0506,$0706,$0605,$0506,$0606	; 21730
	dc.w	$0707,$0606,$0506,$0606,$0700,$0707,$0606,$0707	; 21740
	dc.w	$0700,$0007,$0706,$0707,$0000,$0100,$0007,$0700	; 21750

; rank_directions for the goal he attacks. A6 = directions, best first
face_goal:
	tst.w	tm_end(a0)                          	; 21760
	beq.w	loc_21774                           	; 21764
	move.w	#$1c8,d0                            	; 21768
	move.w	#$0,d1                              	; 2176c
	bra.w	rank_directions                           	; 21770

loc_21774:
	move.w	#$1c8,d0                            	; 21774
	move.w	#$570,d1                            	; 21778

; A6 = the eight directions, best first, for the half-direction to the target
rank_directions:
	jsr	goal_direction_zone(pc)             	; 2177c
	lsl.w	#$3,d3                              	; 21780
	lea.l	direction_ranking(pc,d3.w),a6               	; 21782
	rts	                                    	; 21786

; For each of 16 half-directions to the target, the eight directions from best to worst, 8 bytes
direction_ranking:
	dc.w	$0001,$0702,$0603,$0504,$0100,$0207,$0306,$0405	; 21788
	dc.w	$0102,$0003,$0704,$0605,$0201,$0300,$0407,$0506	; 21798
	dc.w	$0203,$0104,$0005,$0706,$0302,$0401,$0500,$0607	; 217a8
	dc.w	$0304,$0205,$0106,$0007,$0403,$0502,$0601,$0700	; 217b8
	dc.w	$0405,$0306,$0207,$0100,$0504,$0603,$0702,$0001	; 217c8
	dc.w	$0506,$0407,$0300,$0201,$0605,$0704,$0003,$0102	; 217d8
	dc.w	$0607,$0500,$0401,$0302,$0706,$0005,$0104,$0203	; 217e8
	dc.w	$0700,$0601,$0502,$0403,$0007,$0106,$0205,$0304	; 217f8

; D6 = directions that would take the ball off the pitch
blocked_directions:
	moveq	#0,d6                               	; 21808
	move.w	pl_x(a5),d0                         	; 2180a
	move.w	pl_y(a5),d1                         	; 2180e
	cmpi.w	#$64,d0                             	; 21812
	bgt.w	loc_21824                           	; 21816
	ori.b	#$e0,d6                             	; 2181a
	jmp	loc_21830                           	; 2181e

loc_21824:
	cmpi.w	#$32c,d0                            	; 21824
	blt.w	loc_21830                           	; 21828
	ori.b	#$7,d6                              	; 2182c

loc_21830:
	cmpi.w	#$5a,d1                             	; 21830
	bgt.w	loc_21842                           	; 21834
	ori.b	#$83,d6                             	; 21838
	jmp	loc_2184e                           	; 2183c

loc_21842:
	cmpi.w	#$516,d1                            	; 21842
	blt.w	loc_2184e                           	; 21846
	ori.b	#$38,d6                             	; 2184a

loc_2184e:
	rts	                                    	; 2184e

; nearest player of each team in each of the 8 directions round the ball carrier
scan_neighbours:
	movea.l	tm_players(a0),a4                   	; 21850
	lea.l	near_team_distance,a2                        	; 21854
	jsr	scan_team                           	; 2185a
	move.w	d3,d2                               	; 21860
	movea.l	tm_players(a1),a4                   	; 21862
	lea.l	near_other_distance,a2                        	; 21866

; One team for scan_neighbours. A4 = first player, A2 = table. D3 = one bit for each direction that has somebody nearer than 400 pixels
scan_team:
	movea.l	a2,a3                               	; 2186c
	move.w	#$7,d5                              	; 2186e

loc_21872:
	move.l	#$7fffffff,(a3)+                    	; 21872
	dbra	d5,loc_21872                        	; 21878
	moveq	#0,d3                               	; 2187c
	move.w	#$a,d5                              	; 2187e

loc_21882:
	tst.w	pl_state(a4)                        	; 21882
	beq.w	loc_218c0                           	; 21886
	cmpi.l	#$27100,pl_ball_distance(a4)        	; 2188a
	bgt.w	loc_218c0                           	; 21892
	cmpa.l	a4,a5                               	; 21896
	beq.w	loc_218c0                           	; 21898
	move.w	pl_x(a4),d0                         	; 2189c
	move.w	pl_y(a4),d1                         	; 218a0
	jsr	direction_to(pc)                    	; 218a4
	bset	d4,d3                               	; 218a8
	lsl.w	#$2,d4                              	; 218aa
	move.l	pl_ball_distance(a4),d0             	; 218ac
	cmp.l	(a2,d4.w),d0                        	; 218b0
	bgt.w	loc_218c0                           	; 218b4
	move.l	d0,(a2,d4.w)                        	; 218b8
	move.l	a4,$20(a2,d4.w)                     	; 218bc

loc_218c0:
	adda.l	#pl_sizeof,a4                       	; 218c0
	dbra	d5,loc_21882                        	; 218c6
	rts	                                    	; 218ca

; like scan_neighbours, but only players 50 to 900 pixels away
scan_for_pass:
	movea.l	tm_players(a0),a4                   	; 218cc
	lea.l	near_team_distance,a2                        	; 218d0
	jsr	scan_team_for_pass                           	; 218d6
	move.w	d3,d2                               	; 218dc
	movea.l	tm_players(a1),a4                   	; 218de
	lea.l	near_other_distance,a2                        	; 218e2

; The same for scan_for_pass
scan_team_for_pass:
	movea.l	a2,a3                               	; 218e8
	move.w	#$7,d5                              	; 218ea

loc_218ee:
	move.l	#$7fffffff,(a3)+                    	; 218ee
	dbra	d5,loc_218ee                        	; 218f4
	moveq	#0,d3                               	; 218f8
	move.w	#$a,d5                              	; 218fa

loc_218fe:
	tst.w	pl_state(a4)                        	; 218fe
	beq.w	loc_21948                           	; 21902
	cmpi.l	#$9c4,pl_ball_distance(a4)          	; 21906
	blt.w	loc_21948                           	; 2190e
	cmpi.l	#$c5c10,pl_ball_distance(a4)        	; 21912
	bgt.w	loc_21948                           	; 2191a
	cmpa.l	a4,a5                               	; 2191e
	beq.w	loc_21948                           	; 21920
	move.w	pl_x(a4),d0                         	; 21924
	move.w	pl_y(a4),d1                         	; 21928
	jsr	direction_to(pc)                    	; 2192c
	bset	d4,d3                               	; 21930
	lsl.w	#$2,d4                              	; 21932
	move.l	pl_ball_distance(a4),d0             	; 21934
	cmp.l	(a2,d4.w),d0                        	; 21938
	bgt.w	loc_21948                           	; 2193c
	move.l	d0,(a2,d4.w)                        	; 21940
	move.l	a4,$20(a2,d4.w)                     	; 21944

loc_21948:
	adda.l	#pl_sizeof,a4                       	; 21948
	dbra	d5,loc_218fe                        	; 2194e
	rts	                                    	; 21952

; The same for team A0, but seen from the ball
scan_from_ball:
	movea.l	tm_players(a0),a5                   	; 21954
	lea.l	near_team_distance,a2                        	; 21958
	movea.l	a2,a3                               	; 2195e
	move.w	#$7,d5                              	; 21960

loc_21964:
	move.l	#$7fffffff,(a3)+                    	; 21964
	dbra	d5,loc_21964                        	; 2196a
	moveq	#0,d3                               	; 2196e
	move.w	#$a,d5                              	; 21970

loc_21974:
	tst.w	pl_state(a5)                        	; 21974
	beq.w	loc_219a4                           	; 21978
	move.w	ball_x,d0                           	; 2197c
	move.w	ball_y,d1                           	; 21982
	jsr	direction_to(pc)                    	; 21988
	bset	d4,d3                               	; 2198c
	lsl.w	#$2,d4                              	; 2198e
	move.l	pl_ball_distance(a5),d0             	; 21990
	cmp.l	(a2,d4.w),d0                        	; 21994
	bgt.w	loc_219a4                           	; 21998
	move.l	d0,(a2,d4.w)                        	; 2199c
	move.l	a5,$20(a2,d4.w)                     	; 219a0

loc_219a4:
	adda.l	#pl_sizeof,a5                       	; 219a4
	dbra	d5,loc_21974                        	; 219aa
	move.w	d3,d2                               	; 219ae
	rts	                                    	; 219b0

; D0 = distance from A5 to the ball, squared
ball_distance_sq:
	move.w	ball_x,d0                           	; 219b2
	move.w	ball_y,d1                           	; 219b8

; D0 = distance from A5 to the point D0, D1, squared
distance_sq:
	sub.w	pl_x(a5),d0                         	; 219be
	sub.w	pl_y(a5),d1                         	; 219c2
	muls.w	d0,d0                               	; 219c6
	muls.w	d1,d1                               	; 219c8
	add.l	d1,d0                               	; 219ca
	rts	                                    	; 219cc

; Newton square root, about 1 DIVU per step
isqrt:
	movea.l	d2,a3                               	; 219ce
	move.l	#$ffff,d2                           	; 219d0

loc_219d6:
	move.l	d2,d1                               	; 219d6
	move.l	d0,d2                               	; 219d8
	divu.w	d1,d2                               	; 219da
	ext.l	d2                                  	; 219dc
	add.l	d1,d2                               	; 219de
	lsr.l	#$1,d2                              	; 219e0
	sub.l	d2,d1                               	; 219e2
	cmpi.w	#$ffff,d1                           	; 219e4
	blt.s	loc_219d6                           	; 219e8
	cmpi.w	#$1,d1                              	; 219ea
	bgt.s	loc_219d6                           	; 219ee
	move.l	d2,d0                               	; 219f0
	move.l	a3,d2                               	; 219f2
	rts	                                    	; 219f4

; Not used. Z set if A5 is one of his team's two players nearest the ball
is_one_of_nearest:
	cmpa.l	tm_nearest(a0),a5                   	; 219f6
	beq.w	loc_21a02                           	; 219fa
	cmpa.l	tm_second_nearest(a0),a5            	; 219fe

loc_21a02:
	rts	                                    	; 21a02

; first direction in A6 order with a team mate at least 70 away and nearer than any opponent. D5 = its rank, 8 = none
choose_pass_open_play:
	lea.l	near_team_distance,a2                        	; 21a04
	moveq	#0,d5                               	; 21a0a

loc_21a0c:
	move.b	(a6,d5.w),d0                        	; 21a0c
	ext.w	d0                                  	; 21a10
	btst	d0,d2                               	; 21a12
	beq.w	loc_21a34                           	; 21a14
	btst	d0,d3                               	; 21a18
	beq.w	loc_21a3e                           	; 21a1a
	move.w	d0,d1                               	; 21a1e
	lsl.w	#$2,d1                              	; 21a20
	lea.l	near_other_distance,a3                        	; 21a22
	move.l	(a2,d1.w),d4                        	; 21a28
	cmp.l	(a3,d1.w),d4                        	; 21a2c
	blt.w	loc_21a3e                           	; 21a30

loc_21a34:
	addq.w	#$1,d5                              	; 21a34
	cmpi.w	#$8,d5                              	; 21a36
	bne.s	loc_21a0c                           	; 21a3a
	rts	                                    	; 21a3c

loc_21a3e:
	move.w	d0,d1                               	; 21a3e
	lsl.w	#$2,d1                              	; 21a40
	cmpi.l	#$1324,(a2,d1.w)                    	; 21a42
	blt.s	loc_21a34                           	; 21a4a
	movea.l	$20(a2,d1.w),a4                     	; 21a4c
	move.w	d0,pl_heading(a5)                   	; 21a50
	rts	                                    	; 21a54

; the same, 20 to 200 away
choose_pass_kick_off:
	lea.l	near_team_distance,a2                        	; 21a56
	moveq	#0,d5                               	; 21a5c

loc_21a5e:
	move.b	(a6,d5.w),d0                        	; 21a5e
	ext.w	d0                                  	; 21a62
	btst	d0,d2                               	; 21a64
	beq.w	loc_21a86                           	; 21a66
	btst	d0,d3                               	; 21a6a
	beq.w	loc_21a90                           	; 21a6c
	move.w	d0,d1                               	; 21a70
	lsl.w	#$2,d1                              	; 21a72
	lea.l	near_other_distance,a3                        	; 21a74
	move.l	(a2,d1.w),d4                        	; 21a7a
	cmp.l	(a3,d1.w),d4                        	; 21a7e
	blt.w	loc_21a90                           	; 21a82

loc_21a86:
	addq.w	#$1,d5                              	; 21a86
	cmpi.w	#$8,d5                              	; 21a88
	bne.s	loc_21a5e                           	; 21a8c
	rts	                                    	; 21a8e

loc_21a90:
	move.w	d0,d1                               	; 21a90
	lsl.w	#$2,d1                              	; 21a92
	cmpi.l	#$190,(a2,d1.w)                     	; 21a94
	blt.s	loc_21a86                           	; 21a9c
	cmpi.l	#$9c40,(a2,d1.w)                    	; 21a9e
	bgt.s	loc_21a86                           	; 21aa6
	movea.l	$20(a2,d1.w),a4                     	; 21aa8
	move.w	d0,pl_heading(a5)                   	; 21aac
	rts	                                    	; 21ab0

; The first direction in A6 order with no opponent (D3) and not off the pitch (D6). D5 = its rank, 8 = none
choose_dribble:
	moveq	#0,d5                               	; 21ab2

loc_21ab4:
	move.b	(a6,d5.w),d0                        	; 21ab4
	btst	d0,d6                               	; 21ab8
	bne.w	loc_21ac4                           	; 21aba
	btst	d0,d3                               	; 21abe
	beq.w	loc_21ace                           	; 21ac0

loc_21ac4:
	addq.w	#$1,d5                              	; 21ac4
	cmpi.w	#$8,d5                              	; 21ac6
	bne.s	loc_21ab4                           	; 21aca
	rts	                                    	; 21acc

loc_21ace:
	ext.w	d0                                  	; 21ace
	move.w	d0,pl_heading(a5)                   	; 21ad0
	rts	                                    	; 21ad4

; speed comes from the distance (Newton square root); the receiver becomes the owner
pass_to_player:
	move.l	pl_ball_distance(a4),d0             	; 21ad6
	jsr	isqrt(pc)                           	; 21ada
	move.l	pl_x(a4),d1                         	; 21ade
	move.l	pl_y(a4),d2                         	; 21ae2
	sub.l	pl_x(a5),d1                         	; 21ae6
	sub.l	pl_y(a5),d2                         	; 21aea
	move.l	d1,d3                               	; 21aee
	move.l	d2,d4                               	; 21af0
	asr.l	#$4,d1                              	; 21af2
	asr.l	#$4,d2                              	; 21af4
	divs.w	d0,d1                               	; 21af6
	divs.w	d0,d2                               	; 21af8
	ext.l	d1                                  	; 21afa
	ext.l	d2                                  	; 21afc
	asl.l	#$6,d1                              	; 21afe
	asl.l	#$6,d2                              	; 21b00
	swap	d3                                  	; 21b02
	swap	d4                                  	; 21b04
	muls.w	#$1f4,d3                            	; 21b06
	muls.w	#$1f4,d4                            	; 21b0a
	add.l	d1,d3                               	; 21b0e
	add.l	d2,d4                               	; 21b10
	move.l	d3,ball_vx                          	; 21b12
	move.l	d4,ball_vy                          	; 21b18
	jsr	random                              	; 21b1e
	move.w	rnd_seed,d0                         	; 21b24
	andi.l	#$ffff,d0                           	; 21b2a
	divu.w	#$c8,d0                             	; 21b30
	swap	d0                                  	; 21b34
	addi.w	#$c8,d0                             	; 21b36
	muls.w	#$c8,d0                             	; 21b3a
	move.l	d0,ball_vz                          	; 21b3e
	move.l	a4,tm_owner(a0)                     	; 21b44
	clr.w	pl_speed(a5)                        	; 21b48
	move.w	#$f,pl_no_touch(a5)                 	; 21b4c
	move.w	#$1e,pl_state(a5)                   	; 21b52  state 30: player_kicked
	clr.w	pl_no_touch(a4)                     	; 21b58
	move.w	#$64,pl_hold(a4)                    	; 21b5c
	lea.l	sound_kick_soft,a2                        	; 21b62
	jsr	sfx_ch0_if_free                     	; 21b68
	rts	                                    	; 21b6e

; Passes to the player scan_neighbours found in direction D0
pass_in_direction:
	lea.l	near_team_player,a3                        	; 21b70
	lsl.w	#$2,d0                              	; 21b76
	movea.l	(a3,d0.w),a4                        	; 21b78
	jmp	pass_to_player(pc)                  	; 21b7c

; the same, 40 to 300 away
choose_pass:
	lea.l	near_team_distance,a2                        	; 21b80
	moveq	#0,d5                               	; 21b86

loc_21b88:
	move.b	(a6,d5.w),d0                        	; 21b88
	ext.w	d0                                  	; 21b8c
	btst	d0,d2                               	; 21b8e
	beq.w	loc_21bb0                           	; 21b90
	btst	d0,d3                               	; 21b94
	beq.w	loc_21bba                           	; 21b96
	move.w	d0,d1                               	; 21b9a
	lsl.w	#$2,d1                              	; 21b9c
	lea.l	near_other_distance,a3                        	; 21b9e
	move.l	(a2,d1.w),d4                        	; 21ba4
	cmp.l	(a3,d1.w),d4                        	; 21ba8
	blt.w	loc_21bba                           	; 21bac

loc_21bb0:
	addq.w	#$1,d5                              	; 21bb0
	cmpi.w	#$8,d5                              	; 21bb2
	bne.s	loc_21b88                           	; 21bb6
	rts	                                    	; 21bb8

loc_21bba:
	move.w	d0,d1                               	; 21bba
	lsl.w	#$2,d1                              	; 21bbc
	cmpi.l	#$640,(a2,d1.w)                     	; 21bbe
	blt.s	loc_21bb0                           	; 21bc6
	cmpi.l	#$15f90,(a2,d1.w)                   	; 21bc8
	bgt.s	loc_21bb0                           	; 21bd0
	movea.l	$20(a2,d1.w),a4                     	; 21bd2
	move.w	d0,pl_heading(a5)                   	; 21bd6
	rts	                                    	; 21bda

; choose_pass, but none if any opponent is within 200
keeper_choose_throw:
	jsr	choose_pass(pc)                     	; 21bdc
	move.w	#$0,d1                              	; 21be0
	lea.l	near_other_distance,a3                        	; 21be4

loc_21bea:
	cmpi.l	#$9c40,(a3,d1.w)                    	; 21bea
	blt.w	loc_21c00                           	; 21bf2
	addq.w	#$4,d1                              	; 21bf6
	cmpi.w	#$20,d1                             	; 21bf8
	bne.s	loc_21bea                           	; 21bfc
	rts	                                    	; 21bfe

loc_21c00:
	move.w	#$8,d5                              	; 21c00
	rts	                                    	; 21c04

; Throws to player A4, harder if he is further away. A4 becomes the owner
throw_in:
	move.l	pl_ball_distance(a4),d0             	; 21c06
	jsr	isqrt(pc)                           	; 21c0a
	addi.w	#$3c,d0                             	; 21c0e
	move.w	pl_heading(a5),d1                   	; 21c12
	lsl.w	#$2,d1                              	; 21c16
	ext.l	d1                                  	; 21c18
	lea.l	throw_vectors_left,a2                        	; 21c1a
	tst.w	pl_x(a5)                            	; 21c20
	ble.w	loc_21c2e                           	; 21c24
	lea.l	throw_vectors_right,a2                        	; 21c28

loc_21c2e:
	adda.l	d1,a2                               	; 21c2e
	move.w	0(a2),d1                            	; 21c30
	muls.w	d0,d1                               	; 21c34
	move.l	d1,ball_vx                          	; 21c36
	move.w	$2(a2),d1                           	; 21c3c
	muls.w	d0,d1                               	; 21c40
	move.l	d1,ball_vy                          	; 21c42
	move.l	#$7530,ball_vz                      	; 21c48
	move.w	#$f,ball_z                          	; 21c52
	asr.w	#$1,d0                              	; 21c5a
	move.w	d0,pl_speed(a5)                     	; 21c5c
	move.l	a4,tm_owner(a0)                     	; 21c60
	move.w	#$f,pl_no_touch(a5)                 	; 21c64
	clr.w	pl_no_touch(a4)                     	; 21c6a
	move.w	#$64,pl_hold(a4)                    	; 21c6e
	lea.l	sound_kick_soft,a2                        	; 21c74
	jsr	sfx_ch0_if_free                     	; 21c7a
	rts	                                    	; 21c80

; The keeper throws to A4, with a little chance in the direction
keeper_throw:
	move.l	pl_ball_distance(a4),d0             	; 21c82
	jsr	isqrt(pc)                           	; 21c86
	move.l	pl_x(a4),d1                         	; 21c8a
	move.l	pl_y(a4),d2                         	; 21c8e
	sub.l	pl_x(a5),d1                         	; 21c92
	sub.l	pl_y(a5),d2                         	; 21c96
	move.l	d1,d3                               	; 21c9a
	move.l	d2,d4                               	; 21c9c
	asr.l	#$4,d1                              	; 21c9e
	asr.l	#$4,d2                              	; 21ca0
	divs.w	d0,d1                               	; 21ca2
	divs.w	d0,d2                               	; 21ca4
	ext.l	d1                                  	; 21ca6
	ext.l	d2                                  	; 21ca8
	asl.l	#$6,d1                              	; 21caa
	asl.l	#$6,d2                              	; 21cac
	swap	d3                                  	; 21cae
	swap	d4                                  	; 21cb0
	muls.w	#$1f4,d3                            	; 21cb2
	muls.w	#$1f4,d4                            	; 21cb6
	add.l	d1,d3                               	; 21cba
	add.l	d2,d4                               	; 21cbc
	move.l	d3,ball_vx                          	; 21cbe
	move.l	d4,ball_vy                          	; 21cc4
	jsr	random                              	; 21cca
	move.w	rnd_seed,d0                         	; 21cd0
	andi.l	#$ffff,d0                           	; 21cd6
	divu.w	#$c8,d0                             	; 21cdc
	swap	d0                                  	; 21ce0
	addi.w	#$c8,d0                             	; 21ce2
	muls.w	#$c8,d0                             	; 21ce6
	move.l	d0,ball_vz                          	; 21cea
	move.l	a4,tm_owner(a0)                     	; 21cf0
	move.w	#$f,pl_no_touch(a5)                 	; 21cf4
	clr.w	pl_no_touch(a4)                     	; 21cfa
	move.w	#$64,pl_hold(a4)                    	; 21cfe
	rts	                                    	; 21d04

; The keeper kicks far up the pitch, with chance in the power and swerve
keeper_kick:
	tst.w	tm_end(a0)                          	; 21d06
	beq.w	loc_21d1c                           	; 21d0a
	move.w	#$1c8,d0                            	; 21d0e
	move.w	#$28,d1                             	; 21d12
	jmp	loc_21d24                           	; 21d16

loc_21d1c:
	move.w	#$1c8,d0                            	; 21d1c
	move.w	#$548,d1                            	; 21d20

loc_21d24:
	move.w	d0,long_kick_x                        	; 21d24
	move.w	d1,long_kick_y                        	; 21d2a
	jsr	direction_to(pc)                    	; 21d30
	move.w	d4,pl_heading(a5)                   	; 21d34
	move.w	long_kick_x,d0                        	; 21d38
	move.w	long_kick_y,d1                        	; 21d3e
	jsr	distance_sq(pc)                     	; 21d44
	jsr	isqrt(pc)                           	; 21d48
	asr.w	#$2,d0                              	; 21d4c
	addi.w	#$3c,d0                             	; 21d4e
	jsr	random                              	; 21d52
	move.w	rnd_seed,d1                         	; 21d58
	andi.l	#$ffff,d1                           	; 21d5e
	divu.w	#$64,d1                             	; 21d64
	swap	d1                                  	; 21d68
	add.w	d1,d0                               	; 21d6a
	lsl.w	#$2,d4                              	; 21d6c
	ext.l	d4                                  	; 21d6e
	lea.l	kick_vectors,a2                        	; 21d70
	adda.l	d4,a2                               	; 21d76
	move.w	0(a2),d1                            	; 21d78
	muls.w	d0,d1                               	; 21d7c
	move.l	d1,ball_vx                          	; 21d7e
	move.w	$2(a2),d1                           	; 21d84
	muls.w	d0,d1                               	; 21d88
	move.l	d1,ball_vy                          	; 21d8a
	muls.w	#$2bc,d0                            	; 21d90
	move.l	d0,ball_vz                          	; 21d94
	clr.l	tm_owner(a0)                        	; 21d9a
	move.w	#$f,pl_no_touch(a5)                 	; 21d9e
	lea.l	sound_kick_hard,a2                        	; 21da4
	jsr	sfx_ch0_if_free                     	; 21daa
	rts	                                    	; 21db0

; Where it is aimed
long_kick_x:
	dc.w	$0000                               	; 21db2

; See long_kick_x
long_kick_y:
	dc.w	$0000                               	; 21db4

; Kicks it high towards the other goal
clear_ball:
	tst.w	tm_end(a0)                          	; 21db6
	beq.w	loc_21dcc                           	; 21dba
	move.w	#$1c8,d0                            	; 21dbe
	move.w	#$28,d1                             	; 21dc2
	jmp	loc_21dd4                           	; 21dc6

loc_21dcc:
	move.w	#$1c8,d0                            	; 21dcc
	move.w	#$548,d1                            	; 21dd0

loc_21dd4:
	jsr	direction_to(pc)                    	; 21dd4

; The high kick itself, in direction D4. Nobody owns the ball
lob:
	move.w	d4,pl_heading(a5)                   	; 21dd8
	lsl.w	#$2,d4                              	; 21ddc
	ext.l	d4                                  	; 21dde
	lea.l	kick_vectors,a2                        	; 21de0
	adda.l	d4,a2                               	; 21de6
	move.w	0(a2),d1                            	; 21de8
	muls.w	#$15e,d1                            	; 21dec
	move.l	d1,ball_vx                          	; 21df0
	move.w	$2(a2),d1                           	; 21df6
	muls.w	#$15e,d1                            	; 21dfa
	move.l	d1,ball_vy                          	; 21dfe
	move.l	#$2bf20,ball_vz                     	; 21e04
	clr.l	tm_owner(a0)                        	; 21e0e
	move.w	#$f,pl_no_touch(a5)                 	; 21e12
	lea.l	sound_kick_soft,a2                        	; 21e18
	jsr	sfx_ch0_if_free                     	; 21e1e
	rts	                                    	; 21e24

; Pushes the ball ahead, a little faster than he runs
dribble:
	move.w	pl_heading(a5),d0                   	; 21e26
	lsl.w	#$2,d0                              	; 21e2a
	lea.l	kick_vectors,a2                        	; 21e2c
	move.w	pl_speed(a5),d3                     	; 21e32
	asr.w	#$3,d3                              	; 21e36
	add.w	pl_speed(a5),d3                     	; 21e38
	addi.w	#$1e,d3                             	; 21e3c
	move.w	(a2,d0.w),d1                        	; 21e40
	muls.w	d3,d1                               	; 21e44
	move.w	$2(a2,d0.w),d2                      	; 21e46
	muls.w	d3,d2                               	; 21e4a
	move.l	d1,ball_vx                          	; 21e4c
	move.l	d2,ball_vy                          	; 21e52
	move.l	#$9c40,ball_vz                      	; 21e58
	move.w	#$f,pl_no_touch(a5)                 	; 21e62
	lea.l	sound_kick_soft,a2                        	; 21e68
	jsr	sfx_ch0_if_free                     	; 21e6e
	rts	                                    	; 21e74

; A sliding tackle has reached the ball: knocks it on with his own speed. Nobody owns it
tackle_kick:
	move.w	pl_heading(a5),d0                   	; 21e76
	lsl.w	#$2,d0                              	; 21e7a
	lea.l	kick_vectors,a2                        	; 21e7c
	move.w	pl_speed(a5),d3                     	; 21e82
	move.w	(a2,d0.w),d1                        	; 21e86
	muls.w	d3,d1                               	; 21e8a
	move.w	$2(a2,d0.w),d2                      	; 21e8c
	muls.w	d3,d2                               	; 21e90
	move.l	d1,ball_vx                          	; 21e92
	move.l	d2,ball_vy                          	; 21e98
	move.l	#$13880,ball_vz                     	; 21e9e
	move.w	#$f,pl_no_touch(a5)                 	; 21ea8
	clr.l	tm_owner(a1)                        	; 21eae
	clr.l	tm_owner(a0)                        	; 21eb2
	lea.l	sound_kick_hard,a2                        	; 21eb6
	jsr	sfx_ch0_if_free                     	; 21ebc
	rts	                                    	; 21ec2

; Heads towards the other goal
head_at_goal:
	tst.w	tm_end(a0)                          	; 21ec4
	beq.w	loc_21eda                           	; 21ec8
	move.w	#$1c8,d0                            	; 21ecc
	move.w	#$28,d1                             	; 21ed0
	jmp	loc_21ee2                           	; 21ed4

loc_21eda:
	move.w	#$1c8,d0                            	; 21eda
	move.w	#$548,d1                            	; 21ede

loc_21ee2:
	jsr	direction_to(pc)                    	; 21ee2
	move.w	d4,d0                               	; 21ee6
	bra.w	loc_21ef0                           	; 21ee8

; Heads the way he faces
head_ball:
	move.w	pl_heading(a5),d0                   	; 21eec

loc_21ef0:
	lsl.w	#$2,d0                              	; 21ef0
	lea.l	kick_vectors,a2                        	; 21ef2
	move.w	pl_speed(a5),d3                     	; 21ef8
	move.w	(a2,d0.w),d1                        	; 21efc
	muls.w	d3,d1                               	; 21f00
	move.w	$2(a2,d0.w),d2                      	; 21f02
	muls.w	d3,d2                               	; 21f06
	move.l	d1,ball_vx                          	; 21f08
	move.l	d2,ball_vy                          	; 21f0e
	move.w	#$64,d3                             	; 21f14
	move.w	pl_heading(a5),d0                   	; 21f18
	lsl.w	#$2,d0                              	; 21f1c
	move.w	(a2,d0.w),d1                        	; 21f1e
	muls.w	d3,d1                               	; 21f22
	move.w	$2(a2,d0.w),d2                      	; 21f24
	muls.w	d3,d2                               	; 21f28
	add.l	d1,ball_vx                          	; 21f2a
	add.l	d2,ball_vy                          	; 21f30
	move.l	#$ea60,ball_vz                      	; 21f36
	move.w	#$f,pl_no_touch(a5)                 	; 21f40
	clr.l	tm_owner(a1)                        	; 21f46
	clr.l	tm_owner(a0)                        	; 21f4a
	lea.l	sound_kick_soft,a2                        	; 21f4e
	jsr	sfx_ch0_if_free                     	; 21f54
	rts	                                    	; 21f5a

; Shoots in the best of the eight directions for the target D0, D1
shoot_at_goal:
	jsr	rank_directions(pc)                       	; 21f5c
	move.b	(a6),d0                             	; 21f60
	ext.w	d0                                  	; 21f62

; sideways error = 4 random terms, range (110 - accuracy)
shoot:
	lsl.w	#$2,d0                              	; 21f64
	lea.l	kick_vectors,a2                        	; 21f66
	move.w	(a2,d0.w),d1                        	; 21f6c
	muls.w	#$1f4,d1                            	; 21f70
	move.w	$2(a2,d0.w),d2                      	; 21f74
	muls.w	#$1f4,d2                            	; 21f78
	addi.w	#$8,d0                              	; 21f7c
	andi.w	#$1c,d0                             	; 21f80
	move.w	#$6e,d5                             	; 21f84
	sub.w	pl_skill_accuracy(a5),d5            	; 21f88
	move.w	#$0,d4                              	; 21f8c
	jsr	random                              	; 21f90
	move.w	rnd_seed,d3                         	; 21f96
	andi.l	#$ffff,d3                           	; 21f9c
	divu.w	d5,d3                               	; 21fa2
	swap	d3                                  	; 21fa4
	add.w	d3,d4                               	; 21fa6
	jsr	random                              	; 21fa8
	move.w	rnd_seed,d3                         	; 21fae
	andi.l	#$ffff,d3                           	; 21fb4
	divu.w	d5,d3                               	; 21fba
	swap	d3                                  	; 21fbc
	sub.w	d3,d4                               	; 21fbe
	jsr	random                              	; 21fc0
	move.w	rnd_seed,d3                         	; 21fc6
	andi.l	#$ffff,d3                           	; 21fcc
	divu.w	d5,d3                               	; 21fd2
	swap	d3                                  	; 21fd4
	add.w	d3,d4                               	; 21fd6
	jsr	random                              	; 21fd8
	move.w	rnd_seed,d3                         	; 21fde
	andi.l	#$ffff,d3                           	; 21fe4
	divu.w	d5,d3                               	; 21fea
	swap	d3                                  	; 21fec
	sub.w	d3,d4                               	; 21fee
	asl.w	#$2,d4                              	; 21ff0
	move.w	d4,d5                               	; 21ff2
	muls.w	(a2,d0.w),d5                        	; 21ff4
	add.l	d5,d1                               	; 21ff8
	muls.w	$2(a2,d0.w),d4                      	; 21ffa
	add.l	d4,d2                               	; 21ffe
	move.l	d1,ball_vx                          	; 22000
	move.l	d2,ball_vy                          	; 22006
	move.w	#$65,d1                             	; 2200c
	sub.w	pl_skill_accuracy(a5),d1            	; 22010
	move.w	#$6c,d0                             	; 22014
	jsr	random                              	; 22018
	move.w	rnd_seed,d4                         	; 2201e
	andi.l	#$ffff,d4                           	; 22024
	divu.w	d1,d4                               	; 2202a
	swap	d4                                  	; 2202c
	add.w	d4,d0                               	; 2202e
	jsr	random                              	; 22030
	move.w	rnd_seed,d4                         	; 22036
	andi.l	#$ffff,d4                           	; 2203c
	divu.w	d1,d4                               	; 22042
	swap	d4                                  	; 22044
	sub.w	d4,d0                               	; 22046
	jsr	random                              	; 22048
	move.w	rnd_seed,d4                         	; 2204e
	andi.l	#$ffff,d4                           	; 22054
	divu.w	d1,d4                               	; 2205a
	swap	d4                                  	; 2205c
	add.w	d4,d0                               	; 2205e
	jsr	random                              	; 22060
	move.w	rnd_seed,d4                         	; 22066
	andi.l	#$ffff,d4                           	; 2206c
	divu.w	d1,d4                               	; 22072
	swap	d4                                  	; 22074
	sub.w	d4,d0                               	; 22076
	jsr	random                              	; 22078
	move.w	rnd_seed,d4                         	; 2207e
	andi.l	#$ffff,d4                           	; 22084
	divu.w	d1,d4                               	; 2208a
	swap	d4                                  	; 2208c
	add.w	d4,d0                               	; 2208e
	jsr	random                              	; 22090
	move.w	rnd_seed,d4                         	; 22096
	andi.l	#$ffff,d4                           	; 2209c
	divu.w	d1,d4                               	; 220a2
	swap	d4                                  	; 220a4
	sub.w	d4,d0                               	; 220a6
	muls.w	#$3e8,d0                            	; 220a8
	move.l	d0,ball_vz                          	; 220ac
	clr.l	tm_owner(a0)                        	; 220b2
	move.w	#$f,pl_no_touch(a5)                 	; 220b6
	move.w	#$1e,pl_state(a5)                   	; 220bc  state 30: player_kicked
	lea.l	sound_kick_hard,a2                        	; 220c2
	jsr	sfx_ch0_if_free                     	; 220c8
	rts	                                    	; 220ce

; sideways error: one random number, range 400 - accuracy
shoot_penalty:
	move.l	#$7a120,ball_vy                     	; 220d0
	tst.w	tm_end(a0)                          	; 220da
	beq.w	loc_220e8                           	; 220de
	neg.l	ball_vy                             	; 220e2

loc_220e8:
	move.w	#$190,d0                            	; 220e8
	sub.w	pl_skill_accuracy(a5),d0            	; 220ec
	jsr	random                              	; 220f0
	move.w	rnd_seed,d1                         	; 220f6
	andi.l	#$ffff,d1                           	; 220fc
	divu.w	d0,d1                               	; 22102
	swap	d1                                  	; 22104
	asr.w	#$1,d0                              	; 22106
	sub.w	d0,d1                               	; 22108
	muls.w	#$578,d1                            	; 2210a
	move.l	d1,ball_vx                          	; 2210e
	move.w	#$65,d1                             	; 22114
	sub.w	pl_skill_accuracy(a5),d1            	; 22118
	move.w	#$6c,d0                             	; 2211c
	jsr	random                              	; 22120
	move.w	rnd_seed,d4                         	; 22126
	andi.l	#$ffff,d4                           	; 2212c
	divu.w	d1,d4                               	; 22132
	swap	d4                                  	; 22134
	add.w	d4,d0                               	; 22136
	jsr	random                              	; 22138
	move.w	rnd_seed,d4                         	; 2213e
	andi.l	#$ffff,d4                           	; 22144
	divu.w	d1,d4                               	; 2214a
	swap	d4                                  	; 2214c
	sub.w	d4,d0                               	; 2214e
	jsr	random                              	; 22150
	move.w	rnd_seed,d4                         	; 22156
	andi.l	#$ffff,d4                           	; 2215c
	divu.w	d1,d4                               	; 22162
	swap	d4                                  	; 22164
	add.w	d4,d0                               	; 22166
	jsr	random                              	; 22168
	move.w	rnd_seed,d4                         	; 2216e
	andi.l	#$ffff,d4                           	; 22174
	divu.w	d1,d4                               	; 2217a
	swap	d4                                  	; 2217c
	sub.w	d4,d0                               	; 2217e
	jsr	random                              	; 22180
	move.w	rnd_seed,d4                         	; 22186
	andi.l	#$ffff,d4                           	; 2218c
	divu.w	d1,d4                               	; 22192
	swap	d4                                  	; 22194
	add.w	d4,d0                               	; 22196
	jsr	random                              	; 22198
	move.w	rnd_seed,d4                         	; 2219e
	andi.l	#$ffff,d4                           	; 221a4
	divu.w	d1,d4                               	; 221aa
	swap	d4                                  	; 221ac
	sub.w	d4,d0                               	; 221ae
	muls.w	#$3e8,d0                            	; 221b0
	move.l	d0,ball_vz                          	; 221b4
	clr.l	tm_owner(a0)                        	; 221ba
	move.w	#$f,pl_no_touch(a5)                 	; 221be
	move.w	#$1e,pl_state(a5)                   	; 221c4  state 30: player_kicked
	lea.l	sound_kick_hard,a2                        	; 221ca
	jsr	sfx_ch0_if_free                     	; 221d0
	rts	                                    	; 221d6

; five corner types from the table at $2226E: lift (vz) and swerve
corner_kick:
	cmpi.w	#$1c8,ball_x                        	; 221d8
	blt.w	loc_22202                           	; 221e0
	tst.w	d0                                  	; 221e4
	beq.w	loc_22202                           	; 221e6
	cmpi.w	#$1,d0                              	; 221ea
	beq.w	loc_22202                           	; 221ee
	cmpi.w	#$5,d0                              	; 221f2
	beq.w	loc_22202                           	; 221f6
	move.w	#$a,d1                              	; 221fa
	sub.w	d0,d1                               	; 221fe
	move.w	d1,d0                               	; 22200

loc_22202:
	lsl.w	#$3,d0                              	; 22202
	lea.l	corner_table,a2                        	; 22204
	move.l	(a2,d0.w),ball_vz                   	; 2220a
	move.l	$4(a2,d0.w),ball_swerve             	; 22212
	move.l	#$7a120,ball_vx                     	; 2221a
	move.l	#$10000,ball_vy                     	; 22224
	cmpi.w	#$1c8,ball_x                        	; 2222e
	blt.w	loc_22240                           	; 22236
	neg.l	ball_vx                             	; 2223a

loc_22240:
	cmpi.w	#$2b8,ball_y                        	; 22240
	blt.w	loc_22252                           	; 22248
	neg.l	ball_vy                             	; 2224c

loc_22252:
	clr.l	tm_owner(a0)                        	; 22252
	clr.l	tm_owner(a1)                        	; 22256
	move.w	#$f,pl_no_touch(a5)                 	; 2225a
	lea.l	sound_kick_hard,a2                        	; 22260
	jsr	sfx_ch0_if_free                     	; 22266
	rts	                                    	; 2226c

; Long vz, long swerve for the nine corner types
corner_table:
	dc.w	$0001,$86a0,$0000,$0000,$0000,$c350,$0000,$0000	; 2226e
	dc.w	$0000,$c350,$0000,$1194,$0001,$86a0,$0000,$1194	; 2227e
	dc.w	$0002,$49f0,$0000,$1194,$0002,$49f0,$0000,$0000	; 2228e
	dc.w	$0002,$49f0,$ffff,$ee6c,$0001,$86a0,$ffff,$ee6c	; 2229e
	dc.w	$0000,$c350,$ffff,$ee6c             	; 222ae

; target number = ball zone, or 11 - zone when the team plays the other way
run_to_formation_place:
	move.w	ball_zone,d2                        	; 222b6
	tst.w	tm_end(a0)                          	; 222bc
	beq.w	loc_222ce                           	; 222c0
	move.w	#$b,d2                              	; 222c4
	sub.w	ball_zone,d2                        	; 222c8

loc_222ce:
	lsl.w	#$2,d2                              	; 222ce
	move.w	pl_place_x(a5,d2.w),d0              	; 222d0
	move.w	pl_place_y(a5,d2.w),d1              	; 222d4
	jmp	run_to                              	; 222d8

; run_to pl_target_x, pl_target_y
run_to_own_target:
	move.w	pl_target_x(a5),d0                  	; 222de
	move.w	pl_target_y(a5),d1                  	; 222e2

; Runs A5 towards D0, D1. When there (4 pixels) he stops and faces the ball. Z set = there
run_to:
	move.w	d0,d2                               	; 222e6
	move.w	d1,d3                               	; 222e8
	jsr	distance_sq(pc)                     	; 222ea
	cmpi.l	#$10,d0                             	; 222ee
	ble.w	loc_2230a                           	; 222f4
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 222f8
	move.w	d2,d0                               	; 222fe
	move.w	d3,d1                               	; 22300
	jsr	goal_direction_zone(pc)             	; 22302
	moveq	#-1,d0                              	; 22306
	rts	                                    	; 22308

loc_2230a:
	clr.w	pl_speed(a5)                        	; 2230a
	jsr	direction_to_ball(pc)                       	; 2230e
	move.w	d4,pl_heading(a5)                   	; 22312
	move.w	#$ffff,pl_half_heading(a5)          	; 22316
	moveq	#0,d0                               	; 2231c
	rts	                                    	; 2231e

; To the routine in animate.s
chase_ball_jump:
	jmp	chase_ball                           	; 22320

; Which player the joystick controls: decides each frame whether to change
choose_controlled_player:
	tst.l	tm_joystick(a0)                     	; 22326
	beq.w	control_done                           	; 2232a
	movea.l	tm_controlled(a0),a5                	; 2232e
	tst.l	pl_blit(a5)                         	; 22332
	bne.w	control_shown                           	; 22336
	movea.l	tm_nearest(a0),a4                   	; 2233a
	tst.l	pl_blit(a4)                         	; 2233e
	bne.w	control_nearest                           	; 22342
	bra.w	control_by_stick                           	; 22346

; The present player is on the screen. Changes to the one nearest the ball if FIRE is down or the present one is within 24 pixels of the ball; by the stick if he faces away
control_shown:
	cmpa.l	tm_nearest(a0),a5                   	; 2234a
	beq.w	control_done                           	; 2234e
	movea.l	tm_nearest(a0),a4                   	; 22352
	cmpi.l	#$240,pl_ball_distance(a5)          	; 22356
	blt.w	control_nearest                           	; 2235e
	movea.l	tm_joystick(a0),a2                  	; 22362
	tst.w	js_fire(a2)                         	; 22366
	bmi.w	control_nearest                           	; 2236a
		; the original loads nothing: D0,D1 still hold the pattern of the bar under the player
	tst.w	feature_player_change
	beq.s	.as_1989
	move.w	ball_x,d0			; new: the ball, which was surely meant
	move.w	ball_y,d1
.as_1989:
	jsr	direction_to(pc)                    	; 2236e
	sub.w	pl_heading(a5),d4                   	; 22372
	bpl.w	loc_2237e                           	; 22376
	addi.w	#$8,d4                              	; 2237a

loc_2237e:
	subq.w	#$3,d4                              	; 2237e
	cmpi.w	#$3,d4                              	; 22380
	bcc.w	control_done                           	; 22384

; The player nearest the ball in the direction of the stick, or one step to the side
control_by_stick:
	jsr	scan_from_ball(pc)                       	; 22388
	movea.l	tm_joystick(a0),a2                  	; 2238c
	move.w	(a2),d6                             	; 22390
	bmi.w	control_nearest                           	; 22392
	btst	d6,d2                               	; 22396
	bne.w	loc_223b4                           	; 22398
	addq.w	#$1,d6                              	; 2239c
	andi.w	#$7,d6                              	; 2239e
	btst	d6,d2                               	; 223a2
	bne.w	loc_223b4                           	; 223a4
	subq.w	#$2,d6                              	; 223a8
	andi.w	#$7,d6                              	; 223aa
	btst	d6,d2                               	; 223ae
	beq.w	control_done                           	; 223b0

loc_223b4:
	lea.l	near_team_player,a3                        	; 223b4
	lsl.w	#$2,d6                              	; 223ba
	move.l	(a3,d6.w),d0                        	; 223bc
	bra.w	control_change                           	; 223c0

; The player nearest the ball
control_nearest:
	move.l	tm_nearest(a0),d0                   	; 223c4

; D0 = the new player. Never the goalkeeper or the one with the ball
control_change:
	movea.l	d0,a3                               	; 223c8
	beq.w	control_done                           	; 223ca
	cmpa.l	a3,a5                               	; 223ce
	beq.w	control_done                           	; 223d0
	tst.w	pl_number(a3)                       	; 223d4
	beq.w	control_done                           	; 223d8
	cmpa.l	tm_owner(a0),a3                     	; 223dc
	beq.w	control_done                           	; 223e0
	move.l	d0,tm_controlled(a0)                	; 223e4

; No change
control_done:
	rts	                                    	; 223e8

; the keeper walks slower the further his side is ahead, and runs in the last minute if behind
keeper_time_wasting:
	tst.w	pl_speed(a5)                        	; 223ea
	beq.w	loc_2244a                           	; 223ee
	move.w	pl_skill_speed(a5),pl_speed(a5)     	; 223f2
	move.w	score_a,d0                        	; 223f8
	sub.w	score_b,d0                        	; 223fe
	bne.w	loc_22410                           	; 22404
	subi.w	#$3c,pl_speed(a5)                   	; 22408
	rts	                                    	; 2240e

loc_22410:
	cmpa.l	team_b,a5                           	; 22410
	blt.w	loc_2241c                           	; 22416
	neg.w	d0                                  	; 2241a

loc_2241c:
	asl.w	#$3,d0                              	; 2241c
	bmi.w	loc_2242c                           	; 2241e
	addi.w	#$3c,d0                             	; 22422
	sub.w	d0,pl_speed(a5)                     	; 22426
	rts	                                    	; 2242a

loc_2242c:
	move.l	match_end_time,d1                        	; 2242c
	sub.l	match_clock,d1                      	; 22432
	cmpi.l	#$bb8,d1                            	; 22438
	blt.w	loc_2244a                           	; 2243e
	addi.w	#$1e,d0                             	; 22442
	sub.w	d0,pl_speed(a5)                     	; 22446

loc_2244a:
	rts	                                    	; 2244a
