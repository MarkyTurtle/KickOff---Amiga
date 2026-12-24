; match_data.s - file names, copper lists, animation, formation and sound tables

	dc.b	'5 MINUTI',0                        	; 2a2b0
	dc.b	$00,$00,$00                         	; 2a2b9

file_pitch_tiles:
	dc.b	'FBGRAPH4.IFF',0                    	; 2a2bc

file_panel:
	dc.b	'PANEL.IFF',0                       	; 2a2c9

file_pitch_map:
	dc.b	'PITCH.DAT',0                       	; 2a2d3
	dc.b	$00                                 	; 2a2dd

camera_centre_spot:
	dc.w	$01c8,$0000,$02b8,$0000,$0090,$0c02,$0567,$09a0	; 2a2de
	dc.w	$05a0,$00b0,$0fff,$0080             	; 2a2ee

; sprites (referee and linesmen) and the match copper list: read by DMA, so chip memory
	section	match_dma,data_c
; six sprites side by side, 25 or 40 lines: the goal net, in front of players and ball
net_sprite0:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$9111,$0000	; 2a2f6
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000	; 2a306
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000	; 2a316
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000	; 2a326
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000	; 2a336
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000	; 2a346
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000	; 2a356
	dc.w	$d555,$0000,$aaaa,$0000,$d555,$0000,$aaaa,$0000	; 2a366
	dc.w	$d555,$0000,$aaaa,$0000,$d555,$0000,$aaaa,$0000	; 2a376
	dc.w	$d555,$0000,$aaaa,$0000,$d555,$0000,$aaaa,$0000	; 2a386
	dc.w	$ffff,$0000,$0000,$0000             	; 2a396

net_sprite1:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000	; 2a39e
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a3ae
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a3be
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a3ce
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a3de
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a3ee
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000	; 2a3fe
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a40e
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a41e
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a42e
	dc.w	$ffff,$0000,$0000,$0000             	; 2a43e

net_sprite2:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000	; 2a446
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a456
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a466
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a476
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a486
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a496
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000	; 2a4a6
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a4b6
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a4c6
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a4d6
	dc.w	$ffff,$0000,$0000,$0000             	; 2a4e6

net_sprite3:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000	; 2a4ee
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a4fe
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a50e
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a51e
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a52e
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a53e
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000	; 2a54e
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a55e
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a56e
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a57e
	dc.w	$ffff,$0000,$0000,$0000             	; 2a58e

net_sprite4:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000	; 2a596
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a5a6
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a5b6
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a5c6
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a5d6
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000	; 2a5e6
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000	; 2a5f6
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a606
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a616
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a626
	dc.w	$ffff,$0000,$0000,$0000             	; 2a636

net_sprite5:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000	; 2a63e
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000	; 2a64e
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000	; 2a65e
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000	; 2a66e
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000	; 2a67e
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000	; 2a68e
	dc.w	$aaab,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000	; 2a69e
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a6ae
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a6be
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000	; 2a6ce
	dc.w	$ffff,$0000,$0000,$0000             	; 2a6de

blank_sprite:
	dc.w	$0000,$0000                         	; 2a6e6

match_copper:
	dc.w	$0100,$6600,$0104,$0064,$01a2,$0ccc,$01aa,$0ccc	; 2a6ea
	dc.w	$01b2,$0ccc,$01ba,$0ccc             	; 2a6fa

copper_sprites:
	dc.w	$0120,$0000,$0122,$0000,$0124,$0000,$0126,$0000	; 2a702
	dc.w	$0128,$0000,$012a,$0000,$012c,$0000,$012e,$0000	; 2a712
	dc.w	$0130,$0000,$0132,$0000,$0134,$0000,$0136,$0000	; 2a722
	dc.w	$0138,$0000,$013a,$0000,$013c,$0000,$013e,$0000	; 2a732
	dc.w	$2a01,$ff00,$0108,$0054,$010a,$0054,$0102	; 2a742

copper_scroll:
	dc.w	$0000,$00e0                         	; 2a750

copper_pitch_p1_high:
	dc.w	$0000,$00e2                         	; 2a754

copper_pitch_p1_low:
	dc.w	$0000,$00e8                         	; 2a758

copper_pitch_p2_high:
	dc.w	$0000,$00ea                         	; 2a75c

copper_pitch_p2_low:
	dc.w	$0000,$00f0                         	; 2a760

copper_pitch_p3_high:
	dc.w	$0000,$00f2                         	; 2a764

copper_pitch_p3_low:
	dc.w	$0000,$00e4                         	; 2a768

copper_players_p1_high:
	dc.w	$0000,$00e6                         	; 2a76c

copper_players_p1_low:
	dc.w	$0000,$00ec                         	; 2a770

copper_players_p2_high:
	dc.w	$0000,$00ee                         	; 2a774

copper_players_p2_low:
	dc.w	$0000,$00f4                         	; 2a778

copper_players_p3_high:
	dc.w	$0000,$00f6                         	; 2a77c

copper_players_p3_low:
	dc.w	$0000,$0180                         	; 2a780

copper_pitch_colours:
	dc.w	$0000,$0182,$0000,$0184,$0000,$0186,$0000,$0188	; 2a784
	dc.w	$0000,$018a,$0000,$018c,$0000,$018e,$0000,$0080	; 2a794

copper_next_high:
	dc.w	$0000,$0082                         	; 2a7a4

copper_next_low:
	dc.w	$0000                               	; 2a7a8

; $88 = COPJMP1, skips the wrap; $86 = harmless write to COP2LCL
copper_jump_or_not:
	dc.w	$0086,$0000                         	; 2a7aa

copper_wrap_line:
	dc.b	$2c                                 	; 2a7ae

copper_wrap_column:
	dc.b	$e1,$ff,$fe                         	; 2a7af

copper_wrap_line_2:
	dc.w	$0001,$bf00,$00e0                   	; 2a7b2

copper_wrap_p1_high:
	dc.w	$0000,$00e2                         	; 2a7b8

copper_wrap_p1_low:
	dc.w	$0000,$00e8                         	; 2a7bc

copper_wrap_p2_high:
	dc.w	$0000,$00ea                         	; 2a7c0

copper_wrap_p2_low:
	dc.w	$0000,$00f0                         	; 2a7c4

copper_wrap_p3_high:
	dc.w	$0000,$00f2                         	; 2a7c8

copper_wrap_p3_low:
	dc.w	$0000                               	; 2a7cc

copper_panel_line:
	dc.b	$0c                                 	; 2a7ce

copper_panel_column:
	dc.b	$e1,$ff,$fe                         	; 2a7cf

copper_panel_line_2:
	dc.w	$0001,$bf00,$00e0                   	; 2a7d2

copper_panel_p1_high:
	dc.w	$0000,$00e2                         	; 2a7d8

copper_panel_p1_low:
	dc.w	$0000,$00e4                         	; 2a7dc

copper_panel_p2_high:
	dc.w	$0000,$00e6                         	; 2a7e0

copper_panel_p2_low:
	dc.w	$0000,$00e8                         	; 2a7e4

copper_panel_p3_high:
	dc.w	$0000,$00ea                         	; 2a7e8

copper_panel_p3_low:
	dc.w	$0000,$00ec                         	; 2a7ec

copper_panel_p4_high:
	dc.w	$0000,$00ee                         	; 2a7f0

copper_panel_p4_low:
	dc.w	$0000,$0100,$4200,$0102,$0000,$0180 	; 2a7f4

copper_panel_colours:
	dc.w	$0000,$0182,$0000,$0184,$0000,$0186,$0000,$0188	; 2a800
	dc.w	$0000,$018a,$0000,$018c,$0000,$018e,$0000,$0108	; 2a810
	dc.w	$0076,$010a,$0076,$0104,$0040,$01a2,$0000,$01aa	; 2a820
	dc.w	$0000,$01b2,$0000,$01ba,$0000,$0080 	; 2a830

copper_restart_high:
	dc.w	$0000,$0082                         	; 2a83c

copper_restart_low:
	dc.w	$0000,$ffff,$fffe,$0000,$00ff,$ff00,$ff00,$a0a0	; 2a840
	dc.w	$5050,$0a0a,$0505,$0000             	; 2a850

; angles for the goalposts: sin, cos * 10000
	section	program,code
post_angles:
	dc.w	$d8f0,$0000,$fb1e,$d93e,$1388,$de2c,$222e,$ed16	; 2a858
	dc.w	$2710,$0000,$222e,$12ea,$1388,$21d4,$fb1e,$26c2	; 2a868
	dc.w	$d8f0,$0000                         	; 2a878

sound_bounce:
	dc.w	$0001,$0000                         	; 2a87c

sound_post:
	dc.w	$0009,$0000                         	; 2a880

line_up_positions:
	dc.w	$0050,$02a8,$0060,$02a8,$0070,$02a8,$0080,$02a8	; 2a884
	dc.w	$0090,$02a8,$00a0,$02a8,$00b0,$02a8,$00c0,$02a8	; 2a894
	dc.w	$00d0,$02a8,$00e0,$02a8,$00f0,$02a8 	; 2a8a4

file_tact424:
	dc.b	'TACT424.DAT',0                     	; 2a8b0

file_tact433:
	dc.b	'TACT433.DAT',0                     	; 2a8bc

file_tact442:
	dc.b	'TACT442.DAT',0                     	; 2a8c8

file_tact532:
	dc.b	'TACT532.DAT',0                     	; 2a8d4

; 16-pixel bar under the controlled player, for each of 16 shifts
marker_masks:
	dc.w	$ffff,$0000,$7fff,$8000,$3fff,$c000,$1fff,$e000	; 2a8e0
	dc.w	$0fff,$f000,$07ff,$f800,$03ff,$fc00,$01ff,$fe00	; 2a8f0
	dc.w	$00ff,$ff00,$007f,$ff80,$003f,$ffc0,$001f,$ffe0	; 2a900
	dc.w	$000f,$fff0,$0007,$fff8,$0003,$fffc,$0001,$fffe	; 2a910
	dc.w	$ffff                               	; 2a920

turn_round_table:
	dc.w	$0000,$0004,$0404,$0400,$0000,$ffff 	; 2a922

kick_vectors:
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3	; 2a92e
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d	; 2a93e

throw_vectors_left:
	dc.w	$00fa,$fc38,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3	; 2a94e
	dc.w	$00fa,$03c8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d	; 2a95e

throw_vectors_right:
	dc.w	$ff06,$fc38,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3	; 2a96e
	dc.w	$ff06,$03c8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d	; 2a97e

sound_kick_soft:
	dc.w	$000a,$0000                         	; 2a98e

sound_kick_hard:
	dc.w	$0008,$0000,$0000                   	; 2a992

radar_lines:
	dc.w	$0000,$0000,$0390,$0000,$02b8,$0390,$0000,$0570	; 2a998
	dc.w	$0390,$0150,$0048,$0240,$00c0,$00d8,$02d0,$00c0	; 2a9a8
	dc.w	$0498,$02d0,$0150,$0528,$0240,$ffff,$0000,$0000	; 2a9b8
	dc.w	$0570,$0390,$0000,$0570,$00c0,$0000,$00d8,$0150	; 2a9c8
	dc.w	$0000,$0048,$0240,$0000,$0048,$02d0,$0000,$00d8	; 2a9d8
	dc.w	$02d0,$0498,$0570,$00c0,$0498,$0570,$0150,$0528	; 2a9e8
	dc.w	$0570,$0240,$0528,$0570,$ffff,$0000 	; 2a9f8

file_cornsel1:
	dc.b	'CORNSEL1.IFF',0                    	; 2aa04

file_cornsel2:
	dc.b	'CORNSEL2.IFF',0                    	; 2aa11

corner_cursor_offsets:
	dc.w	$0028,$0028,$0028,$0018,$0038,$0018,$0038,$0028	; 2aa1e
	dc.w	$0038,$0038,$0028,$0038,$0018,$0038,$0018,$0028	; 2aa2e
	dc.w	$0018,$0018,$0000                   	; 2aa3e

message_buffer:
	dcb.b	41,0                                	; 2aa44
	dc.b	$92,$00,$06,$00,$00                 	; 2aa6d

script_whistle:
	dc.w	$0010,$0010,$0000                   	; 2aa72

script_final_whistle:
	dc.w	$0011,$0011,$0000                   	; 2aa78

script_kick_off:
	dc.w	$000f,$fffb,$000d,$000e,$0000       	; 2aa7e

script_penalty:
	dc.w	$000c,$0000                         	; 2aa88

script_penalty_crowd:
	dc.w	$0626,$0073,$0072,$0000             	; 2aa8c

script_foul_crowd:
	dc.w	$045c,$0073,$0071,$0072,$0000       	; 2aa94

script_goal_crowd:
	dc.w	$0292,$0073,$fffc,$0071,$0072,$0000 	; 2aa9e

script_red_card:
	dc.w	$0011,$0011,$0011,$0000             	; 2aaaa

script_red_card_crowd:
	dc.w	$0541,$0071,$0072,$0000             	; 2aab2

script_yellow_card:
	dc.w	$0011,$0011,$0000                   	; 2aaba

script_yellow_card_crowd:
	dc.w	$045c,$0071,$0072,$0000,$000c,$0000 	; 2aac0

script_foul:
	dc.w	$0011,$0011,$0007,$0000,$00d0       	; 2aacc

crowd_off:
	dc.w	$0000                               	; 2aad6

direction_vectors:
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3	; 2aad8
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d	; 2aae8

; 38 steps per stride, indexed by the whole part of the animation counter
run_frames:
	dc.w	$0000,$0000,$0003,$0003,$0003,$0003,$0003,$0003	; 2aaf8
	dc.w	$0002,$0002,$0002,$0002,$0001,$0001,$0001,$0002	; 2ab08
	dc.w	$0002,$0003,$0003,$0004,$0004,$0007,$0007,$0007	; 2ab18
	dc.w	$0007,$0007,$0007,$0006,$0006,$0006,$0006,$0005	; 2ab28
	dc.w	$0005,$0005,$0006,$0006,$0007,$0007 	; 2ab38

header_frames:
	dc.w	$0000,$0000,$0001,$0001,$0001,$0001,$0002,$0002	; 2ab44
	dc.w	$0002,$0002,$0002,$0003,$0003,$0003,$0003,$0002	; 2ab54
	dc.w	$0002,$0001,$0001,$0000,$0000,$0001 	; 2ab64

header_heights:
	dc.w	$0004,$0004,$0002,$0000,$fffe,$fffe,$fffc,$fffc	; 2ab70
	dc.w	$fffa,$fffa,$fffa,$fffa,$fffc,$fffc,$fffe,$fffe	; 2ab80
	dc.w	$0000,$0002,$0004,$0004,$0004,$0002 	; 2ab90

keeper_run_frames:
	dc.w	$0000,$0000,$0003,$0003,$0003,$0003,$0003,$0003	; 2ab9c
	dc.w	$0002,$0002,$0002,$0002,$0001,$0001,$0001,$0002	; 2abac
	dc.w	$0002,$0003,$0003,$0000,$0000,$0006,$0006,$0006	; 2abbc
	dc.w	$0006,$0006,$0006,$0005,$0005,$0005,$0005,$0004	; 2abcc
	dc.w	$0004,$0004,$0005,$0005,$0006,$0006 	; 2abdc

keeper_jump_frames:
	dc.w	$0000,$0000,$0000,$0001,$0001,$0001,$0001,$0001	; 2abe8
	dc.w	$0002,$0002,$0002,$0002,$0002,$0002,$0002	; 2abf8

keeper_jump_heights:
	dc.w	$0000,$fffe,$fffc,$fffc,$fffa,$fffa,$fff8,$fff8	; 2ac06
	dc.w	$fff8,$fff6,$fff6,$fff6,$fff4,$fff4,$fff4	; 2ac16

keeper_land_frames:
	dc.w	$0002,$0002,$0002,$0002,$0002,$0002,$0002,$0001	; 2ac24
	dc.w	$0001,$0001,$0001,$0001,$0000,$0000,$0000	; 2ac34

keeper_land_heights:
	dc.w	$fff4,$fff4,$fff4,$fff6,$fff6,$fff6,$fff8,$fff8	; 2ac42
	dc.w	$fff8,$fffa,$fffa,$fffc,$fffc,$fffe,$0000	; 2ac52

keeper_land_ball_frames:
	dc.w	$0002,$0002,$0002,$0002,$0002,$0002,$0002,$0001	; 2ac60
	dc.w	$0001,$0001,$0001,$0001,$0000,$0000,$0000	; 2ac70

keeper_land_ball_heights:
	dc.w	$fff4,$fff4,$fff4,$fff6,$fff6,$fff6,$fff8,$fff8	; 2ac7e
	dc.w	$fff8,$fffa,$fffa,$fffc,$fffc,$fffe,$0000	; 2ac8e

keeper_dive_frames:
	dc.w	$0000,$0000,$0000,$0000,$0001,$0001,$0001,$0001	; 2ac9c
	dc.w	$0001,$0001,$0002,$0002,$0002,$0002,$0002,$0002	; 2acac
	dc.w	$0002,$0002,$0002,$0003             	; 2acbc

keeper_dive_high_heights:
	dc.w	$0000,$ffff,$fffd,$fffb,$fff9,$fff8,$fff7,$fff6	; 2acc4
	dc.w	$fff5,$fff4,$fff5,$fff6,$fff7,$fff8,$fff9,$fffb	; 2acd4
	dc.w	$fffd,$ffff,$0002,$0004             	; 2ace4

keeper_dive_low_heights:
	dc.w	$0000,$0000,$ffff,$fffe,$fffe,$fffd,$fffd,$fffd	; 2acec
	dc.w	$fffc,$fffc,$fffc,$fffd,$fffd,$fffd,$fffe,$fffe	; 2acfc
	dc.w	$ffff,$0000,$0002,$0004             	; 2ad0c

; [direction to the opponent][A5's heading], both relative to the opponent's heading: 0 nothing, 1 the opponent loses the ball, 2 the one nearer the ball wins, 3 A5 is checked, 4 A5 turns left, 5 A5 turns right
contest_table:
	dc.w	$0303,$0000,$0000,$0003,$0303,$0300,$0000,$0000	; 2ad14
	dc.w	$0004,$0305,$0000,$0000,$0101,$0202,$0201,$0101	; 2ad24
	dc.w	$0101,$0102,$0202,$0101,$0101,$0101,$0202,$0201	; 2ad34
	dc.w	$0000,$0000,$0004,$0305,$0300,$0000,$0000,$0303	; 2ad44

animation_actions:
	dc.l	contest_nothing                           	; 2ad54
	dc.l	contest_win                           	; 2ad58
	dc.l	contest_nearest                           	; 2ad5c
	dc.l	contest_bounce                           	; 2ad60
	dc.l	contest_turn_left                           	; 2ad64
	dc.l	contest_turn_right                           	; 2ad68
	dc.w	$ffff,$0000                         	; 2ad6c

file_sounds:
	dc.b	'SOUNDS',0                          	; 2ad70
	dcb.b	201,0                               	; 2ad77

; played on all four channels, each 19 frames later and quieter: an echo
script_intro:
	dc.w	$0005,$000d,$0011,$fff8,$000b,$0000 	; 2ae40

script_intro_echo1:
	dc.w	$009a,$0005,$000d,$0011,$0000       	; 2ae4c

script_intro_echo2:
	dc.w	$008e,$0005,$000d,$0011,$0000       	; 2ae56

script_intro_echo3:
	dc.w	$0088,$0005,$000d,$0011,$0000       	; 2ae60

sound_off:
	dc.w	$0000                               	; 2ae6a

sound_parry:
	dc.w	$0008,$0000                         	; 2ae6c

sound_beaten:
	dc.w	$000a,$0000                         	; 2ae70

dos_library_name:
	dc.b	'dos.library',0                     	; 2ae74
	dc.b	$00                                 	; 2ae80

key_table:
	dc.b	$00                                 	; 2ae81
	dc.b	'1234567890-=\',0                   	; 2ae82
	dc.b	'0QWERTYUIOP[]',0                   	; 2ae90
	dc.w	$3132,$3341,$5344,$4647,$484a,$4b4c,$3b22,$0d00	; 2ae9e
	dc.w	$3435,$3600                         	; 2aeae
	dc.b	'ZXCVBNM,.?',0                      	; 2aeb2
	dc.b	$2e,$37,$38                         	; 2aebd
