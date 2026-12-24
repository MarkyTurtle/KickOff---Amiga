; engine_vars.s - floppy variables, left-over data, shared game block

disk_unit:
	dc.w	$0000

disk_sectors_left:
	dc.w	$0000

disk_write_flag:
	dc.w	$0000

disk_sector_data:
	dc.w	$0000,$0000

disk_raw_track:
	dc.w	$0000,$0000

disk_track:
	dc.w	$0000

disk_first_sector:
	dc.w	$0000

; where each drive's head is, -1 = unknown
disk_unit_track:
	dc.w	$ffff,$ffff,$ffff,$ffff

league_file_name:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.b	'A:\*.LGE',0
	dc.b	$00

; A6 base shared by front end and match engine
game_block:
	dc.l	engine_load
	dc.l	match_run
	dc.l	fatal_exit

; called every frame with D0 = match phase, returns the phase to use. The front end installs a plain RTS
frame_hook:
	dc.w	$0000,$0000

players_layer:
	dc.w	$0000,$0000

practice_mode:
	dc.w	$0000

team_a:
	dcb.b	60,0

team_b:
	dcb.b	60,0

score_a:
	dc.w	$0000

score_b:
	dc.w	$0000

; -> joystick1 or joystick2, 0 = computer plays the team
joystick_a:
	dc.w	$0000,$0000

joystick_b:
	dc.w	$0000,$0000

formation_a:
	dc.w	$0000

formation_b:
	dc.w	$0000

colour_a:
	dc.w	$0000

colour_b:
	dc.w	$0000

; 0: team A defends the bottom goal (y = 1392) and attacks the top one. 1: the other way round
ends_swapped:
	dc.w	$0000

; 0 = team A, 1 = team B
kick_off_team:
	dc.w	$0000

match_clock:
	dc.w	$0000

match_clock_low:
	dc.w	$0000

match_end_time:
	dc.w	$0000,$0000

injury_time:
	dc.w	$0000,$0000

clock_running:
	dc.w	$0000

match_over:
	dc.w	$0000

last_team:
	dc.w	$0000,$0000

other_team:
	dc.w	$0000,$0000

last_player:
	dc.w	$0000,$0000

foul_flag:
	dc.w	$0000

foul_x:
	dc.w	$0000

foul_y:
	dc.w	$0000

fouled_team:
	dc.w	$0000,$0000

fouling_team:
	dc.w	$0000,$0000

fouled_player:
	dc.w	$0000,$0000

fouling_player:
	dc.w	$0000,$0000

player_palette:
	dcb.b	32,0

wind_x:
	dc.w	$0000,$0000

wind_y:
	dc.w	$0000,$0000

; credited with a goal; if he is on the other side it is an own goal and nobody celebrates
last_kicker:
	dc.w	$0000,$0000

practice_penalties:
	dc.w	$0000

surface:
	dc.w	$0000

ball_control:
	dc.b	$00

ball_control_bits:
	dc.b	$00

tiring_mask:
	dc.w	$0000,$0040,$0700,$0500,$0770,$0750,$0007,$0005
	dc.w	$0000,$0777,$0700,$0500,$0770,$0750,$0007,$0005
	dc.w	$0000,$0000,$0777,$0006,$0750,$0777,$0777,$0777
	dc.w	$0777,$0777,$0777,$0777,$0777,$0777,$0777,$0777
	dc.w	$0777,$0000,$0000,$0001,$ffff,$0000,$ffff,$ffff
	dc.w	$ffff,$0001,$0000,$0000,$0000,$ffff,$0000,$0001
	dc.w	$0001,$0000,$0001,$ffff,$0001

file_player_sheet1:
	dc.b	'FBGRAPH.NEW',0

file_player_sheet2:
	dc.b	'FBGRAPH2.NEW',0
	dc.b	$00,$00,$00

; characters after A-Z and 0-9, in the order of the font sheet
font_symbols:
	dc.b	$28
	dc.b	$29
	dc.b	$2d
	dc.b	$3e
	dc.b	$3c
	dc.b	$75
	dc.b	$64
	dc.b	$6c
	dc.b	$72
	dc.b	$7c
	dc.b	$60
	dc.b	$27
	dc.b	'/\=?_.*!: #',0

file_fonts:
	dc.b	'FONTS.BL3',0
