; engine_vars.s - floppy variables, left-over data, shared game block

; Not used here: belonged to the original's loader
disk_unit:
	dc.w	$0000

; Not used here: belonged to the original's loader
disk_sectors_left:
	dc.w	$0000

; Not used here: belonged to the original's loader
disk_write_flag:
	dc.w	$0000

; Not used here: belonged to the original's loader
disk_sector_data:
	dc.w	$0000,$0000

; Not used here: belonged to the original's loader
disk_raw_track:
	dc.w	$0000,$0000

; Not used here: belonged to the original's loader
disk_track:
	dc.w	$0000

; Not used here: belonged to the original's loader
disk_first_sector:
	dc.w	$0000

; Not used here: belonged to the original's loader
disk_unit_track:
	dc.w	$ffff,$ffff,$ffff,$ffff

; Name typed at LOAD and SAVE LEAGUE, up to 15 letters and a 0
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

; Address of the bitmap that is drawn into now
players_layer:
	dc.w	$0000,$0000

; 1 = PRACTICE SKILLS: one team, no whistle, no crowd
practice_mode:
	dc.w	$0000

; Team record, 60 bytes: see structs.i
team_a:
	dcb.b	60,0

; The same for the other team
team_b:
	dcb.b	60,0

; Goals of team A
score_a:
	dc.w	$0000

; Goals of team B
score_b:
	dc.w	$0000

; -> joystick1 or joystick2, 0 = computer plays the team
joystick_a:
	dc.w	$0000,$0000

; The same for team B
joystick_b:
	dc.w	$0000,$0000

; 0 = 4-2-4, 1 = 4-3-3, 2 = 4-4-2, 3 = 5-3-2
formation_a:
	dc.w	$0000

; The same for team B
formation_b:
	dc.w	$0000

; Shirt colour, $RGB
colour_a:
	dc.w	$0000

; Shirt colour of team B
colour_b:
	dc.w	$0000

; 0: team A defends the bottom goal (y = 1392) and attacks the top one. 1: the other way round
ends_swapped:
	dc.w	$0000

; 0 = team A, 1 = team B
kick_off_team:
	dc.w	$0000

; Frames played, counting on through the second half
match_clock:
	dc.w	$0000

; Low word, for team_update
match_clock_low:
	dc.w	$0000

; match_clock at which this half ends
match_end_time:
	dc.w	$0000,$0000

; Frames lost to free kicks, added at the end of the half
injury_time:
	dc.w	$0000,$0000

; 0 = the clock stands still
clock_running:
	dc.w	$0000

; 1 = leave the match loop
match_over:
	dc.w	$0000

; Team that touched the ball last
last_team:
	dc.w	$0000,$0000

; The other one: gets the throw-in or corner
other_team:
	dc.w	$0000,$0000

; Player who touched the ball last
last_player:
	dc.w	$0000,$0000

; 1 = a foul has been given and not yet dealt with
foul_flag:
	dc.w	$0000

; Where the foul was
foul_x:
	dc.w	$0000

; See foul_x
foul_y:
	dc.w	$0000

; Gets the free kick
fouled_team:
	dc.w	$0000,$0000

; The other one
fouling_team:
	dc.w	$0000,$0000

; Takes the free kick
fouled_player:
	dc.w	$0000,$0000

; Gets the card
fouling_player:
	dc.w	$0000,$0000

; 8 colours for the players' layer. Room for 16
player_palette:
	dcb.b	32,0

; Speed of the air, 16.16. A ball in the air is dragged towards it
wind_x:
	dc.w	$0000,$0000

; See wind_x
wind_y:
	dc.w	$0000,$0000

; credited with a goal; if he is on the other side it is an own goal and nobody celebrates
last_kicker:
	dc.w	$0000,$0000

; 1 = PRACTICE PENALTIES
practice_penalties:
	dc.w	$0000

; 0 normal, 1 artificial, 2 hard, 3 wet, 4 soggy
surface:
	dc.w	$0000

; Not 0: something from menu_ball_control is on, shown by a second bar under the player
ball_control:
	dc.b	$00

; Bit 0 = shot power, bit 1 = after touch
ball_control_bits:
	dc.b	$00

; Each player tires once in this many frames + 1: 63, 127 or 255
tiring_mask:
	dc.w	$0000,$0040,$0700,$0500,$0770,$0750,$0007,$0005
	dc.w	$0000,$0777,$0700,$0500,$0770,$0750,$0007,$0005
	dc.w	$0000,$0000,$0777,$0006,$0750,$0777,$0777,$0777
	dc.w	$0777,$0777,$0777,$0777,$0777,$0777,$0777,$0777
	dc.w	$0777,$0000,$0000,$0001,$ffff,$0000,$ffff,$ffff
	dc.w	$ffff,$0001,$0000,$0000,$0000,$ffff,$0000,$0001
	dc.w	$0001,$0000,$0001,$ffff,$0001

; The first 256 lines of the player pictures
file_player_sheet1:
	dc.b	'FBGRAPH.NEW',0

; The rest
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

; All three fonts in one picture
file_fonts:
	dc.b	'FONTS.BL3',0
