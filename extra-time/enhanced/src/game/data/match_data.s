; match_data.s - file names, copper lists, animation, formation and sound tables

	dc.b	'5 MINUTI',0

; text 65
txt_it_conditions:
	dc.b	'CONDIZIONI',0

; text 66
txt_it_wind:
	dc.b	'VENTO',0

; text 67
txt_it_u:
	dc.b	'     u',0

; text 68
txt_it_d:
	dc.b	'     d',0

; text 69
txt_it_l:
	dc.b	'     l',0

; text 70
txt_it_r:
	dc.b	'     r',0

; text 71
txt_it_normal:
	dc.b	'NORMALE',0

; text 72
txt_it_artificial:
	dc.b	'SPECIALE',0

; text 73
txt_it_hard:
	dc.b	'DURO',0

; text 74
txt_it_wet:
	dc.b	'BAGNATO',0

; text 75
txt_it_soggy:
	dc.b	'FANGOSO',0

; text 76
txt_it_random:
	dc.b	'CASUALE',0

; text 77
txt_it_extra_time_disk:
	dc.b	'OPZIONI',0

; text 78
txt_it_wind_control:
	dc.b	'CONTROLLO VENTO',0

; text 79
txt_it_ball_control:
	dc.b	'CONTROLLO PALLA',0

; text 80
txt_it_league_level:
	dc.b	'LIVELLO CAMPIONATO',0

; text 81
txt_it_shot_power:
	dc.b	'POTENZA DI TIRO',0

; text 82
txt_it_after_touch:
	dc.b	'DIREZIONE - ALTEZZA',0

; text 83
txt_it_both:
	dc.b	'ENTRAMBI',0

; text 84
txt_it_off:
	dc.b	'SENZA VENTO',0

; text 85
txt_it_light:
	dc.b	'VENTO DEBOLE',0

; text 86
txt_it_medium:
	dc.b	'VENTO MEDIO',0

; text 87
txt_it_strong:
	dc.b	'VENTO FORTE',0

; text 88
txt_it_crazy:
	dc.b	'VENTO PAZZO',0

; text 89
txt_it_pitch_type:
	dc.b	'TIPO DI CAMPO',0

; text 90
txt_it_unused:
	dc.b	'NORMALE',0

; text 91
txt_it_wind_m_s:
	dc.b	'VENTO (M/S)',0

; text 92
txt_it_blitz:
	dc.b	'BLITZ',0

; text 93
txt_it_lockout:
	dc.b	'LOCKOUT',0

; text 94
txt_it_falcon:
	dc.b	'FALCON',0

; text 95
txt_it_criscros:
	dc.b	'CRISCROS',0

; text 96
txt_it_insert:
	dc.b	'INSERIRE',0

; text 97
txt_it_extra_time:
	dc.b	'EXTRA TIME',0
	dc.b	$00

; 16 x 16 tiles, 3 planes
file_pitch_tiles:
	dc.b	'FBGRAPH4.IFF',0

; The panel under the pitch, 4 planes
file_panel:
	dc.b	'PANEL.IFF',0

; Which tile goes where
file_pitch_map:
	dc.b	'PITCH.DAT',0
	dc.b	$00

; Long x, long y, in the form of camera_target
camera_centre_spot:
	dc.w	$01c8,$0000,$02b8,$0000,$0090,$0c02,$0567,$09a0
	dc.w	$05a0,$00b0,$0fff,$0080

; sprites (referee and linesmen) and the match copper list: read by DMA, so chip memory
	section	match_dma,data_c
; six sprites side by side, 25 or 40 lines: the goal net, in front of players and ball
net_sprite0:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$9111,$0000
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000
	dc.w	$aaaa,$0000,$c444,$0000,$aaaa,$0000,$9111,$0000
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000
	dc.w	$d555,$0000,$aaaa,$0000,$d555,$0000,$aaaa,$0000
	dc.w	$d555,$0000,$aaaa,$0000,$d555,$0000,$aaaa,$0000
	dc.w	$d555,$0000,$aaaa,$0000,$d555,$0000,$aaaa,$0000
	dc.w	$ffff,$0000,$0000,$0000

; The second 16 pixels of the net
net_sprite1:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$ffff,$0000,$0000,$0000

; The third
net_sprite2:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$ffff,$0000,$0000,$0000

; The fourth
net_sprite3:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$ffff,$0000,$0000,$0000

; The fifth
net_sprite4:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$4444,$0000,$aaaa,$0000,$1111,$0000
	dc.w	$aaaa,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$ffff,$0000,$0000,$0000

; The last. Its picture ends with a post
net_sprite5:
	dc.w	$0000,$0000,$ffff,$0000,$ffff,$0000,$1111,$0000
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000
	dc.w	$aaab,$0000,$4445,$0000,$aaab,$0000,$1111,$0000
	dc.w	$aaab,$0000,$ffff,$0000,$ffff,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$5555,$0000,$aaaa,$0000,$5555,$0000,$aaaa,$0000
	dc.w	$ffff,$0000,$0000,$0000

; For the sprites not in use
blank_sprite:
	dc.w	$0000,$0000

; Copper list of a match: dual playfield above, the panel below
match_copper:
	dc.w	$0100,$6600,$0104,$0064,$01a2,$0ccc,$01aa,$0ccc
	dc.w	$01b2,$0ccc,$01ba,$0ccc

; Eight sprite pointers. Set by sprite_set_pointer
copper_sprites:
	dc.w	$0120,$0000,$0122,$0000,$0124,$0000,$0126,$0000
	dc.w	$0128,$0000,$012a,$0000,$012c,$0000,$012e,$0000
	dc.w	$0130,$0000,$0132,$0000,$0134,$0000,$0136,$0000
	dc.w	$0138,$0000,$013a,$0000,$013c,$0000,$013e,$0000
	dc.w	$0096

; DMACON in the copper list: sprites on or off, the net
copper_dmacon:
	dc.w	$0000,$2a01,$ff00,$0108,$0054,$010a,$0054,$0102

; BPLCON1: fine scroll of the pitch. Set by scroll_fine
copper_scroll:
	dc.w	$0000,$00e0

; Bitplane pointers of the pitch, set every frame. The label is on the value, between two register numbers
copper_pitch_p1_high:
	dc.w	$0000,$00e2

; Plane 1, low word of the address
copper_pitch_p1_low:
	dc.w	$0000,$00e8

; Plane 2, high word of the address
copper_pitch_p2_high:
	dc.w	$0000,$00ea

; Plane 2, low word of the address
copper_pitch_p2_low:
	dc.w	$0000,$00f0

; Plane 3, high word of the address
copper_pitch_p3_high:
	dc.w	$0000,$00f2

; Plane 3, low word of the address
copper_pitch_p3_low:
	dc.w	$0000,$00e4

; Bitplane pointers of the players' layer
copper_players_p1_high:
	dc.w	$0000,$00e6

; Plane 1, low word of the address
copper_players_p1_low:
	dc.w	$0000,$00ec

; Plane 2, high word of the address
copper_players_p2_high:
	dc.w	$0000,$00ee

; Plane 2, low word of the address
copper_players_p2_low:
	dc.w	$0000,$00f4

; Plane 3, high word of the address
copper_players_p3_high:
	dc.w	$0000,$00f6

; Plane 3, low word of the address
copper_players_p3_low:
	dc.w	$0000,$0180

; Colours of the top part
copper_pitch_colours:
	dc.w	$0000,$0182,$0000,$0184,$0000,$0186,$0000,$0188
	dc.w	$0000,$018a,$0000,$018c,$0000,$018e,$0000,$0080

; COP1LC: the rest of the list, so COPJMP1 can skip the wrap
copper_next_high:
	dc.w	$0000,$0082

; See copper_next_high
copper_next_low:
	dc.w	$0000

; $88 = COPJMP1, skips the wrap; $86 = harmless write to COP2LCL
copper_jump_or_not:
	dc.w	$0086,$0000

; The line where the pitch buffer wraps round: from here on it is shown from its start again
copper_wrap_line:
	dc.b	$2c

; The other three bytes of the WAIT
copper_wrap_column:
	dc.b	$e1,$ff,$fe

; The same WAIT again
copper_wrap_line_2:
	dc.w	$0001,$bf00,$00e0

; Bitplane pointers after the wrap
copper_wrap_p1_high:
	dc.w	$0000,$00e2

; Plane 1, low word of the address
copper_wrap_p1_low:
	dc.w	$0000,$00e8

; Plane 2, high word of the address
copper_wrap_p2_high:
	dc.w	$0000,$00ea

; Plane 2, low word of the address
copper_wrap_p2_low:
	dc.w	$0000,$00f0

; Plane 3, high word of the address
copper_wrap_p3_high:
	dc.w	$0000,$00f2

; Plane 3, low word of the address
copper_wrap_p3_low:
	dc.w	$0000

; The line where the panel starts
copper_panel_line:
	dc.b	$0c

; The other three bytes of the WAIT
copper_panel_column:
	dc.b	$e1,$ff,$fe

; The same WAIT again
copper_panel_line_2:
	dc.w	$0001,$bf00,$00e0

; Bitplane pointers of the panel, 4 planes, single playfield
copper_panel_p1_high:
	dc.w	$0000,$00e2

; Plane 1, low word of the address
copper_panel_p1_low:
	dc.w	$0000,$00e4

; Plane 2, high word of the address
copper_panel_p2_high:
	dc.w	$0000,$00e6

; Plane 2, low word of the address
copper_panel_p2_low:
	dc.w	$0000,$00e8

; Plane 3, high word of the address
copper_panel_p3_high:
	dc.w	$0000,$00ea

; Plane 3, low word of the address
copper_panel_p3_low:
	dc.w	$0000,$00ec

; Plane 4, high word of the address
copper_panel_p4_high:
	dc.w	$0000,$00ee

; Plane 4, low word of the address
copper_panel_p4_low:
	dc.w	$0000,$0100,$4200,$0102,$0000,$0180

; Colours of the panel
copper_panel_colours:
	dc.w	$0000,$0182,$0000,$0184,$0000,$0186,$0000,$0188
	dc.w	$0000,$018a,$0000,$018c,$0000,$018e,$0000,$0108
	dc.w	$0076,$010a,$0076,$01a2,$0000,$01aa,$0000,$01b2
	dc.w	$0000,$01ba,$0000,$0104,$0000,$0080

; COP1LC back to the start for the next frame
copper_restart_high:
	dc.w	$0000,$0082

; See copper_restart_high. The end of the list follows
copper_restart_low:
	dc.w	$0000,$ffff,$fffe,$0000,$00ff,$ff00,$ff00,$a0a0
	dc.w	$5050,$0a0a,$0505,$0000

; angles for the goalposts: sin, cos * 10000
	section	program,code
; sin, cos x 10000 for nine places where the ball can meet a round post
post_angles:
	dc.w	$d8f0,$0000,$fb1e,$d93e,$1388,$de2c,$222e,$ed16
	dc.w	$2710,$0000,$222e,$12ea,$1388,$21d4,$fb1e,$26c2
	dc.w	$d8f0,$0000

; per surface: shifts for the speed lost at a bounce and while rolling (normal, artificial, hard, wet, soggy)
surface_ball:
	dc.w	$0002,$0005,$0006,$0008,$0004,$0007,$0002,$0006
	dc.w	$0001,$0002

; Scripts: words, ended by 0. See docs/AUDIO.md
sound_bounce:
	dc.w	$0001,$0000

; Off the post or the bar
sound_post:
	dc.w	$0009,$0000

; x, y of the 11 places in the tunnel, before the walk-on
line_up_positions:
	dc.w	$0050,$02a8,$0060,$02a8,$0070,$02a8,$0080,$02a8
	dc.w	$0090,$02a8,$00a0,$02a8,$00b0,$02a8,$00c0,$02a8
	dc.w	$00d0,$02a8,$00e0,$02a8,$00f0,$02a8

; Formations: 10 players x 20 places
file_tact424:
	dc.b	'4-2-4.tac',0

; As above
file_tact433:
	dc.b	'4-3-3.tac',0

; As above
file_tact442:
	dc.b	'4-4-2.tac',0

; As above
file_tac532:
	dc.b	'5-3-2.tac',0

; As above, new
file_blitz:
	dc.b	'BLITZ.tac',0

; As above, new
file_lockout:
	dc.b	'LOCKOUT.tac',0

; As above, new
file_wingplay:
	dc.b	'WINGPLAY.tac',0

; As above, new
file_criscros:
	dc.b	'CRISCROS.tac',0

; Addresses of the eight file names, in the order of menu_formation
tactic_files:
	dc.l	file_tact424
	dc.l	file_tact433
	dc.l	file_tact442
	dc.l	file_tac532
	dc.l	file_blitz
	dc.l	file_lockout
	dc.l	file_wingplay
	dc.l	file_criscros

; 16-pixel bar under the controlled player, for each of 16 shifts
marker_masks:
	dc.w	$ffff,$0000,$7fff,$8000,$3fff,$c000,$1fff,$e000
	dc.w	$0fff,$f000,$07ff,$f800,$03ff,$fc00,$01ff,$fe00
	dc.w	$00ff,$ff00,$007f,$ff80,$003f,$ffc0,$001f,$ffe0
	dc.w	$000f,$fff0,$0007,$fff8,$0003,$fffc,$0001,$fffe

; A penalty
sound_penalty_kick:
	dc.w	$0008,$0000,$0000,$0004,$0404,$0400

; per stick direction from the shot: direction to push the ball in (-1 none), change of vz. Both x 10
after_touch_table:
	dc.w	$ffff,$fda8,$0002,$fda8,$0002,$0000,$0002,$03e8
	dc.w	$ffff,$03e8,$0006,$03e8,$0006,$0000,$0006,$fda8

; x, y for each direction 0-7, length 1000. Speed x this = 16.16 movement
direction_vectors:
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; Long vz, long swerve for the nine corner types
corner_table:
	dc.w	$0001,$86a0,$0000,$0000,$0000,$c350,$0000,$0000
	dc.w	$0000,$c350,$0000,$1194,$0001,$86a0,$0000,$1194
	dc.w	$0002,$49f0,$0000,$1194,$0002,$49f0,$0000,$0000
	dc.w	$0002,$49f0,$ffff,$ee6c,$0001,$86a0,$ffff,$ee6c
	dc.w	$0000,$c350,$ffff,$ee6c

; x, y for each direction 0-7, length 1000
kick_vectors:
	dc.w	$0000,$fc18,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$0000,$03e8,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; The same for a throw from the left side line: up and down are turned into the pitch
throw_vectors_left:
	dc.w	$01f4,$fc9e,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$01f4,$0362,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; ... and from the right side line
throw_vectors_right:
	dc.w	$fe0c,$fc9e,$02c3,$fd3d,$03e8,$0000,$02c3,$02c3
	dc.w	$fe0c,$0362,$fd3d,$02c3,$fc18,$0000,$fd3d,$fd3d

; kick strength by what is left of the 15 frames in $1C
shot_power_table:
	dc.w	$0019,$0032,$0064,$0096,$00c8,$00fa,$012c,$0154
	dc.w	$017c,$019a,$01b8,$01d6,$01ea,$01f4,$0226,$0258

; Dribbles, passes, lobs and headers
sound_kick_soft:
	dc.w	$000a,$0000

; Shots, clearances, corners and tackles
sound_kick_hard:
	dc.w	$0008,$0000

; Lines across: x, y, x end. Then -1. Lines down: x, y, y end. Then -1
radar_lines:
	dc.w	$0000,$0000,$0390,$0000,$02b8,$0390,$0000,$0570
	dc.w	$0390,$0150,$0048,$0240,$00c0,$00d8,$02d0,$00c0
	dc.w	$0498,$02d0,$0150,$0528,$0240,$ffff,$0000,$0000
	dc.w	$0570,$0390,$0000,$0570,$00c0,$0000,$00d8,$0150
	dc.w	$0000,$0048,$0240,$0000,$0048,$02d0,$0000,$00d8
	dc.w	$02d0,$0498,$0570,$00c0,$0498,$0570,$0150,$0528
	dc.w	$0570,$0240,$0528,$0570,$ffff,$0000

; Corner choice for a corner on the left
file_cornsel1:
	dc.b	'CORNSEL1.IFF',0

; ... and on the right
file_cornsel2:
	dc.b	'CORNSEL2.IFF',0

; Where the cursor goes in the picture: stick centred, then directions 0-7
corner_cursor_offsets:
	dc.w	$0028,$0028,$0028,$0018,$0038,$0018,$0038,$0028
	dc.w	$0038,$0038,$0028,$0038,$0018,$0038,$0018,$0028
	dc.w	$0018,$0018,$0000

; For messages put together from pieces: GOAL! and the team, SCORER and the name
message_buffer:
	dcb.b	41,0
	dc.b	$92,$00,$06,$00,$00

; One blow
script_whistle:
	dc.w	$0010,$0010,$0000

; Two blows. Also for a goal
script_final_whistle:
	dc.w	$0011,$0011,$0000

; Crowd at the kick-off
script_kick_off:
	dc.w	$000f,$fffb,$000d,$000e,$0000

; Whistle and crowd at a penalty
script_penalty:
	dc.w	$000c,$0000

; Crowd at a penalty
script_penalty_crowd:
	dc.w	$0626,$0073,$0072,$0000

; Crowd after a foul
script_foul_crowd:
	dc.w	$045c,$0073,$0071,$0072,$0000

; Crowd after a goal
script_goal_crowd:
	dc.w	$0292,$0073,$fffc,$0071,$0072,$0000

; Whistle
script_red_card:
	dc.w	$0011,$0011,$0011,$0000

; Crowd
script_red_card_crowd:
	dc.w	$0541,$0071,$0072,$0000

; Whistle
script_yellow_card:
	dc.w	$0011,$0011,$0000

; Crowd
script_yellow_card_crowd:
	dc.w	$045c,$0071,$0072,$0000,$000c,$0000

; Whistle
script_foul:
	dc.w	$0011,$0011,$0007,$0000,$00d0

; 1 = no crowd noise
crowd_off:
	dc.w	$0000

; 38 steps per stride, indexed by the whole part of the animation counter
run_frames:
	dc.w	$0000,$0000,$0003,$0003,$0003,$0003,$0003,$0003
	dc.w	$0002,$0002,$0002,$0002,$0001,$0001,$0001,$0002
	dc.w	$0002,$0003,$0003,$0004,$0004,$0007,$0007,$0007
	dc.w	$0007,$0007,$0007,$0006,$0006,$0006,$0006,$0005
	dc.w	$0005,$0005,$0006,$0006,$0007,$0007

; 22 steps: which of 4 pictures
header_frames:
	dc.w	$0000,$0000,$0001,$0001,$0001,$0001,$0002,$0002
	dc.w	$0002,$0002,$0002,$0003,$0003,$0003,$0003,$0002
	dc.w	$0002,$0001,$0001,$0000,$0000,$0001

; ... and how high: negative = up
header_heights:
	dc.w	$0004,$0004,$0002,$0000,$fffe,$fffe,$fffc,$fffc
	dc.w	$fffa,$fffa,$fffa,$fffa,$fffc,$fffc,$fffe,$fffe
	dc.w	$0000,$0002,$0004,$0004,$0004,$0002

; Like run_frames, for the keeper's seven pictures
keeper_run_frames:
	dc.w	$0000,$0000,$0003,$0003,$0003,$0003,$0003,$0003
	dc.w	$0002,$0002,$0002,$0002,$0001,$0001,$0001,$0002
	dc.w	$0002,$0003,$0003,$0000,$0000,$0006,$0006,$0006
	dc.w	$0006,$0006,$0006,$0005,$0005,$0005,$0005,$0004
	dc.w	$0004,$0004,$0005,$0005,$0006,$0006

; 15 steps
keeper_jump_frames:
	dc.w	$0000,$0000,$0000,$0001,$0001,$0001,$0001,$0001
	dc.w	$0002,$0002,$0002,$0002,$0002,$0002,$0002

; ... and how high
keeper_jump_heights:
	dc.w	$0000,$fffe,$fffc,$fffc,$fffa,$fffa,$fff8,$fff8
	dc.w	$fff8,$fff6,$fff6,$fff6,$fff4,$fff4,$fff4

; 15 steps
keeper_land_frames:
	dc.w	$0002,$0002,$0002,$0002,$0002,$0002,$0002,$0001
	dc.w	$0001,$0001,$0001,$0001,$0000,$0000,$0000

; ... and how high
keeper_land_heights:
	dc.w	$fff4,$fff4,$fff4,$fff6,$fff6,$fff6,$fff8,$fff8
	dc.w	$fff8,$fffa,$fffa,$fffc,$fffc,$fffe,$0000

; 15 steps
keeper_land_ball_frames:
	dc.w	$0002,$0002,$0002,$0002,$0002,$0002,$0002,$0001
	dc.w	$0001,$0001,$0001,$0001,$0000,$0000,$0000

; ... and how high
keeper_land_ball_heights:
	dc.w	$fff4,$fff4,$fff4,$fff6,$fff6,$fff6,$fff8,$fff8
	dc.w	$fff8,$fffa,$fffa,$fffc,$fffc,$fffe,$0000

; 20 steps, for all four dives
keeper_dive_frames:
	dc.w	$0000,$0000,$0000,$0000,$0001,$0001,$0001,$0001
	dc.w	$0001,$0001,$0002,$0002,$0002,$0002,$0002,$0002
	dc.w	$0002,$0002,$0002,$0003

; How high, high dive
keeper_dive_high_heights:
	dc.w	$0000,$ffff,$fffd,$fffb,$fff9,$fff8,$fff7,$fff6
	dc.w	$fff5,$fff4,$fff5,$fff6,$fff7,$fff8,$fff9,$fffb
	dc.w	$fffd,$ffff,$0002,$0004

; How high, low dive
keeper_dive_low_heights:
	dc.w	$0000,$0000,$ffff,$fffe,$fffe,$fffd,$fffd,$fffd
	dc.w	$fffc,$fffc,$fffc,$fffd,$fffd,$fffd,$fffe,$fffe
	dc.w	$ffff,$0000,$0002,$0004

; [direction to the opponent][A5's heading], both relative to the opponent's heading: 0 nothing, 1 the opponent loses the ball, 2 the one nearer the ball wins, 3 A5 is checked, 4 A5 turns left, 5 A5 turns right
contest_table:
	dc.w	$0303,$0000,$0000,$0003,$0303,$0300,$0000,$0000
	dc.w	$0004,$0305,$0000,$0000,$0101,$0202,$0201,$0101
	dc.w	$0101,$0102,$0202,$0101,$0101,$0101,$0202,$0201
	dc.w	$0000,$0000,$0004,$0305,$0300,$0000,$0000,$0303

; The six outcomes of contest_table
animation_actions:
	dc.l	contest_nothing
	dc.l	contest_win
	dc.l	contest_nearest
	dc.l	contest_bounce
	dc.l	contest_turn_left
	dc.l	contest_turn_right

; Largest loss, ten equal chances
injury_table:
	dc.w	$0001,$000a,$0014,$001e,$0028,$0028,$0028,$0032
	dc.w	$003c,$00c8

; All samples in one file
file_sounds:
	dc.b	'SOUNDS',0
	dcb.b	201,0

; played on all four channels, each 19 frames later and quieter: an echo
script_intro:
	dc.w	$0005,$000d,$0011,$fff8,$000b,$0000

; The same, quieter
script_intro_echo1:
	dc.w	$009a,$0005,$000d,$0011,$0000

; Quieter still
script_intro_echo2:
	dc.w	$008e,$0005,$000d,$0011,$0000

; Hardly to be heard
script_intro_echo3:
	dc.w	$0088,$0005,$000d,$0011,$0000

; 1 = silent. Key Q
sound_off:
	dc.w	$0000

; The keeper pushes it away
sound_parry:
	dc.w	$0008,$0000

; ... or it goes past him
sound_beaten:
	dc.w	$000a,$0000

; Added to the ball's x and y speed for each stick position, centred first
keeper_kick_steer_up:
	dc.w	$0000,$0000,$0000,$fffe,$0002,$fffe,$0002,$0000
	dc.w	$0002,$0001,$0000,$0001,$fffe,$0001,$fffe,$0000
	dc.w	$fffe,$fffe

; The same when he kicks down the pitch
keeper_kick_steer_down:
	dc.w	$0000,$0000,$0000,$ffff,$0002,$ffff,$0002,$0000
	dc.w	$0002,$0002,$0000,$0002,$fffe,$0002,$fffe,$0000
	dc.w	$fffe,$ffff

; Not used here: belonged to the original's loader
dos_library_name:
	dc.b	'dos.library',0
	dc.b	$00

; Character for each raw key
key_table:
	dc.b	$00
	dc.b	'1234567890-=\',0
	dc.b	'0QWERTYUIOP[]',0
	dc.w	$3132,$3341,$5344,$4647,$484a,$4b4c,$3b22,$0d00
	dc.w	$3435,$3600
	dc.b	'ZXCVBNM,.?',0
	dc.b	$2e,$37,$38,$39,$20
