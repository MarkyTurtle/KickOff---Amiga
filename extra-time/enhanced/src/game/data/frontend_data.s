; frontend_data.s - menus, team classes, referees, file names, fixtures, countries

	dc.w	$48a7,$6000,$4240,$4242,$1218,$0401,$0030,$0c01
	dc.w	$000a,$6400,$000e,$5242,$4881,$c0fc,$000a,$d041
	dc.w	$60e6,$4a42,$6700,$0006,$6000,$0002,$4c9f,$0006
	dc.w	$4e75,$0c18,$0020,$67fa,$4a20,$4eba,$ffc4,$6500
	dc.w	$00c4,$0c40,$003c,$6400,$00bc,$e240,$48c0,$2200
	dc.w	$4a18,$4eba,$ffac,$6500,$00ac,$0c40,$003c,$6400
	dc.w	$00a4,$eb48,$8240,$4a18,$4eba,$ff96,$6500,$0096
	dc.w	$0c40,$0018,$6400,$008e,$343c,$000b,$e568,$8240
	dc.w	$0c18,$0020,$67fa,$4a20,$4eba,$ff76,$6500,$0076
	dc.w	$0c40,$0001,$6d00,$006e,$0c40,$001f,$6e00,$0066
	dc.w	$48c0,$4840,$8280,$4a18,$4eba,$ff56,$6500,$0056
	dc.w	$0c40,$0001,$6d00,$004e,$0c40,$000c,$6e00,$0046
	dc.w	$48c0,$4840,$eb80,$8280,$4a18,$4eba,$ff34,$6500
	dc.w	$0034,$0c40,$0064,$6d00,$000a,$0440,$07bc,$6000
	dc.w	$000e,$0440,$0050,$6a00,$0006,$0640,$0064,$0c40
	dc.w	$0078,$6400,$0010,$48c0
	dc.b	'H@4<',0
	dc.b	$09,$e5,$a8,$82,$80
	dc.b	'NuNu',0
	dc.b	$00

; Not translated
text_joystick1:
	dc.b	'JOYSTICK 1',0

; Not translated
text_joystick2:
	dc.b	'JOYSTICK 2',0

; Not translated
text_computer:
	dc.b	'COMPUTER',0
	dc.b	$00

; off, light, medium, strong, crazy
wind_strengths:
	dc.w	$0000,$00c8,$012c,$01f4,$04b0

; Choices are texts 36-40. Format of all menus: docs/DATA.md
menu_language:
	dc.w	$0000,$ffff,$0000,$0102,$0000,$04ff,$0224,$ff03
	dc.w	$25ff,$0426,$ff05,$27ff,$0628

; Six choices, see menu_actions
menu_main:
	dc.w	$0000,$ffff,$0000,$0102,$0061,$05ff,$0201,$ff03
	dc.w	$02ff,$0403,$ff05,$04ff,$064d
	dc.b	-1,7,TXT_FEATURES			; new: ENHANCEMENTS
	even

; What the choices of menu_main do. The last one, OPTIONS, is menu_match_length
menu_actions:
	dc.l	menu_practice_skills
	dc.l	menu_practice_penalties
	dc.l	menu_single_game
	dc.l	menu_league_start
	dc.l	menu_match_length
	dc.l	menu_features				; new

; Up pitch, down pitch, exit
menu_practice:
	dc.w	$0000,$ffff,$0000,$0102,$0001,$02fa,$0308,$fa05
	dc.w	$09fa,$070a

; One player, two players, exit
menu_penalties:
	dc.w	$0000,$ffff,$0000,$0102,$0002,$02fa,$030b,$fa05
	dc.w	$0cfa,$070a

; One player, two players, exit
menu_single:
	dc.w	$0000,$ffff,$0000,$0102,$0003,$02fa,$030b,$fa05
	dc.w	$0cfa,$070a

; Class of the player on joystick 2
menu_class_b:
	dc.w	$0001,$ffff,$0000,$0102,$0039,$0001,$0002,$0102
	dc.w	$000d,$04fc,$030e,$fc04,$0ffc,$0510,$fc06,$11fc
	dc.w	$0712

; Class of the player on joystick 1
menu_class_joystick1:
	dc.w	$0001,$ffff,$0000,$0102,$003a,$0001,$0002,$0102
	dc.w	$000d,$04fc,$030e,$fc04,$0ffc,$0510,$fc06,$11fc
	dc.w	$0712

; Class of the computer
menu_class_computer:
	dc.w	$0001,$ffff,$0000,$0102,$003b,$0001,$0002,$0102
	dc.w	$000d,$04fc,$030e,$fc04,$0ffc,$0510,$fc06,$11fc
	dc.w	$0712

; Match length, ball control, wind, pitch type, league level, exit
menu_options:
	dc.w	$0000,$ffff,$0000,$0102,$004d,$05fe,$0205,$fe03
	dc.w	$4efe,$044f,$fe05,$59fe,$0650,$fe07,$0a00

; Normal, shot power, after touch, both: bit 0 of ball_control = shot power, bit 1 = after touch
menu_ball_control:
	dc.w	$0000,$ffff,$0000,$0102,$004f,$03fe,$035a,$fe04
	dc.w	$51fe,$0552,$fe06,$5300

; Off, light, medium, strong, crazy: see wind_strengths
menu_wind:
	dc.w	$0000,$ffff,$0000,$0102,$004e,$04fe,$0254,$fe03
	dc.w	$55fe,$0456,$fe05,$57fe,$0658

; Normal, artificial, hard, wet, soggy, random
menu_pitch_type:
	dc.w	$0000,$ffff,$0000,$0102,$0059,$05fe,$0247,$fe03
	dc.w	$48fe,$0449,$fe05,$4afe,$064b,$fe07,$4c00

; Three levels, see league_level_speeds
menu_league_level:
	dc.w	$0000,$ffff,$0000,$0102,$0050,$02fe,$030e,$fe04
	dc.w	$0ffe,$0510

; Match length, see match_lengths
menu_length:
	dc.w	$0000,$ffff,$0000,$0102,$0005,$02fe,$033c,$fe04
	dc.w	$3dfe,$053e

; frames per half: 5, 10, 20, 30 and 45 minutes at 50 per second
match_lengths:
	dc.w	$0000,$3a98,$0000,$7530,$0000,$ea60,$0001,$5f90
	dc.w	$0002,$0f58

; Continue or exit
menu_play_again:
	dc.w	$0000,$ffff,$0001,$0102,$0022,$01ff,$0423,$ff06
	dc.w	$0a00

; 11 players x 5 words each. Row = class + 6
team_class_table:
	dc.l	class_practice
	dc.l	class_sunday_league
	dc.l	class_youth_league
	dc.l	class_reserve_league
	dc.l	class_national_league
	dc.l	class_international
	dc.l	class_france
	dc.l	class_england
	dc.l	class_italy
	dc.l	class_argentina
	dc.l	class_west_germany
	dc.l	class_spain
	dc.l	class_ussr
	dc.l	class_brazil

; Speed, accuracy, ball control, stamina, aggression for each of 11 players, the goalkeeper first
class_practice:
	dc.w	$00c8,$0064,$0064,$0064,$0000,$00c8,$0064,$0064
	dc.w	$0064,$0000,$00c8,$0064,$0064,$0064,$0000,$00c8
	dc.w	$0064,$0064,$0064,$0000,$00c8,$0064,$0064,$0064
	dc.w	$0000,$00c8,$0064,$0064,$0064,$0000,$00c8,$0064
	dc.w	$0064,$0064,$0000,$00c8,$0064,$0064,$0064,$0000
	dc.w	$00c8,$0064,$0064,$0064,$0000,$00c8,$0064,$0064
	dc.w	$0064,$0000,$00c8,$0064,$0064,$0064,$0000

; As above
class_sunday_league:
	dc.w	$00b5,$0046,$0028,$004b,$0000,$00ab,$0005,$0028
	dc.w	$004e,$001e,$00ba,$000c,$000a,$0048,$000a,$00a1
	dc.w	$001e,$0032,$0046,$003c,$00bf,$0001,$0005,$004b
	dc.w	$0014,$00c4,$0006,$0028,$0049,$000a,$00b0,$0032
	dc.w	$0014,$004d,$0008,$00b5,$0014,$0046,$0051,$0001
	dc.w	$00bf,$002d,$0005,$004c,$005a,$00c4,$0038,$0015
	dc.w	$0054,$000a,$00b5,$0028,$001e,$004b,$001e

; As above
class_youth_league:
	dc.w	$00bb,$0050,$003c,$0050,$0000,$00b6,$0019,$0032
	dc.w	$0052,$0014,$00c0,$0020,$001e,$005a,$0019,$00b6
	dc.w	$0032,$003c,$0050,$0028,$00ca,$0015,$0019,$0062
	dc.w	$000a,$00c2,$001a,$003c,$0050,$0005,$00bb,$0046
	dc.w	$0028,$0050,$0046,$00c0,$0028,$004b,$005c,$0001
	dc.w	$00bd,$0041,$0019,$0054,$0046,$00cf,$0042,$0029
	dc.w	$0060,$0005,$00c0,$0032,$0032,$0050,$0019

; As above
class_reserve_league:
	dc.w	$00cb,$005a,$0050,$005a,$0000,$00c1,$002d,$0046
	dc.w	$0052,$000a,$00cb,$0034,$0032,$005a,$000f,$00cf
	dc.w	$0046,$004b,$0050,$003c,$00d5,$0029,$0032,$0063
	dc.w	$0008,$00ce,$002e,$004b,$005a,$0005,$00c6,$0050
	dc.w	$003c,$0050,$0032,$00cb,$003c,$0055,$0061,$0005
	dc.w	$00c8,$004b,$0032,$0054,$0032,$00c9,$004c,$003d
	dc.w	$0056,$000f,$00cb,$0046,$0046,$005d,$0014

; As above
class_national_league:
	dc.w	$00d6,$005f,$005a,$005a,$0000,$00cc,$0041,$005a
	dc.w	$005c,$000a,$00db,$0048,$0046,$005a,$000f,$00d6
	dc.w	$0050,$0055,$0055,$0032,$00d7,$003d,$0046,$0063
	dc.w	$0012,$00db,$0042,$0055,$0063,$000f,$00d6,$005a
	dc.w	$0050,$0055,$003c,$00d7,$0046,$005f,$0061,$000f
	dc.w	$00da,$0055,$0046,$0054,$0014,$00dc,$0056,$0051
	dc.w	$0060,$000f,$00db,$0050,$005a,$0055,$001e

; As above
class_international:
	dc.w	$00ea,$0063,$0063,$0063,$0000,$00e0,$004b,$0063
	dc.w	$005c,$000a,$00ef,$0052,$005a,$005a,$000a,$00ea
	dc.w	$005a,$0064,$005a,$001e,$00f5,$0047,$005a,$005a
	dc.w	$000f,$00ef,$0050,$005f,$005a,$000a,$00ea,$005a
	dc.w	$005a,$005a,$0014,$00eb,$005a,$0064,$0061,$000c
	dc.w	$00ee,$0063,$005a,$005e,$000a,$00f0,$0063,$005b
	dc.w	$0060,$0005,$0103,$005f,$0062,$005a,$0010

; As above
class_france:
	dc.w	$00e0,$005a,$0050,$0055,$0000,$00e0,$003e,$0055
	dc.w	$005e,$001e,$00e5,$004e,$005a,$005c,$0022,$00d6
	dc.w	$0050,$0050,$004b,$0037,$00dd,$0044,$0055,$005d
	dc.w	$0018,$00de,$0046,$0050,$005f,$0020,$00d6,$0051
	dc.w	$004d,$004e,$003e,$00d7,$0051,$0051,$004d,$0032
	dc.w	$00da,$0059,$003a,$0052,$0028,$00d2,$0056,$0045
	dc.w	$0053,$000a,$00d1,$004f,$003e,$0051,$0001

; As above
class_england:
	dc.w	$00e3,$005f,$004b,$0055,$0000,$00dd,$0034,$0055
	dc.w	$0062,$003c,$00e7,$0044,$005a,$0060,$0040,$00d3
	dc.w	$0055,$0053,$0055,$0037,$00e0,$004e,$0055,$0061
	dc.w	$0036,$00db,$0041,$0050,$0060,$0048,$00d9,$0054
	dc.w	$004a,$0050,$0016,$00d4,$004f,$004e,$0052,$000a
	dc.w	$00dd,$005c,$003d,$0053,$000c,$00cf,$0053,$0048
	dc.w	$0053,$0003,$00d5,$0052,$003b,$0054,$0006

; As above
class_italy:
	dc.w	$00e0,$0062,$0048,$0055,$0000,$00d6,$003e,$0055
	dc.w	$0054,$001e,$00db,$004e,$005a,$0052,$000e,$00ea
	dc.w	$005f,$0062,$005c,$0019,$00dd,$0044,$0055,$0053
	dc.w	$0018,$00de,$0046,$0050,$0055,$0020,$00d6,$003d
	dc.w	$0057,$0062,$0016,$00eb,$005b,$005e,$0061,$001e
	dc.w	$00da,$004f,$0058,$0052,$0014,$00d2,$004c,$0059
	dc.w	$0053,$000f,$00d1,$004f,$0052,$0051,$000c

; As above
class_argentina:
	dc.w	$00dd,$005b,$004f,$0050,$0000,$00d9,$0040,$0052
	dc.w	$0054,$0032,$00d8,$004c,$0059,$0052,$0040,$00eb
	dc.w	$0061,$0060,$005c,$0037,$00dd,$0042,$0053,$0053
	dc.w	$002c,$00d5,$0046,$0052,$0055,$003e,$00d9,$0040
	dc.w	$0054,$0058,$0034,$00e8,$0059,$0060,$0061,$0032
	dc.w	$00dd,$0052,$0059,$0052,$003c,$00cf,$004d,$0056
	dc.w	$0053,$0037,$00d4,$0051,$0055,$0051,$002a

; As above
class_west_germany:
	dc.w	$00e0,$0062,$0048,$0050,$0000,$00d6,$0048,$0055
	dc.w	$0054,$0014,$00db,$004e,$0046,$0052,$000e,$00d6
	dc.w	$0055,$0058,$0052,$0019,$00dd,$004e,$0055,$0053
	dc.w	$0018,$00de,$0050,$0050,$004b,$0020,$00ea,$005b
	dc.w	$0057,$0062,$0016,$00d7,$0051,$005b,$0057,$001e
	dc.w	$00e4,$0063,$0058,$005c,$0014,$00e6,$0060,$005d
	dc.w	$005d,$0023,$00e5,$0059,$0059,$005b,$000c

; As above
class_spain:
	dc.w	$00e3,$005c,$004e,$0050,$0000,$00d3,$004d,$0054
	dc.w	$0051,$000a,$00dd,$004e,$0048,$0059,$0022,$00d3
	dc.w	$0050,$0057,$0055,$002d,$00e0,$0048,$0056,$0055
	dc.w	$0022,$00db,$0055,$0051,$005d,$0034,$00ed,$0056
	dc.w	$0056,$0063,$0048,$00d4,$0056,$005c,$0055,$0028
	dc.w	$00e7,$0063,$0057,$005e,$0032,$00e3,$005b,$005e
	dc.w	$005b,$0041,$00e8,$005e,$0058,$005d,$0052

; As above
class_ussr:
	dc.w	$00e0,$0032,$0063,$0050,$0000,$00e0,$0048,$0055
	dc.w	$0054,$000a,$00e5,$004e,$0050,$0052,$000e,$00e0
	dc.w	$004b,$0058,$0052,$0019,$00dd,$004e,$0055,$0053
	dc.w	$000e,$00de,$0046,$0050,$0055,$0016,$00e0,$0051
	dc.w	$0057,$0058,$0016,$00e1,$0047,$0051,$0057,$0014
	dc.w	$00e4,$0059,$0058,$0052,$000a,$00dc,$0056,$0053
	dc.w	$0053,$000f,$00e5,$004f,$0059,$0051,$000c

; As above
class_brazil:
	dc.w	$00ea,$0044,$005f,$0050,$0000,$00e1,$0048,$005f
	dc.w	$004a,$003c,$00e0,$004e,$005a,$0048,$0040,$00e2
	dc.w	$004b,$0062,$0048,$0041,$00e3,$004e,$005f,$0049
	dc.w	$0040,$00e1,$0046,$005a,$004b,$003e,$00e0,$0051
	dc.w	$0061,$004e,$003e,$00e2,$0047,$005b,$004d,$003c
	dc.w	$00df,$004f,$0062,$0048,$003c,$00e1,$004c,$005d
	dc.w	$0049,$0041,$00df,$004f,$0063,$0047,$003e

; Two characters for each number, 0-11
player_number_text:
	dc.w	$2030,$2031,$2032,$2033,$2034,$2035,$2036,$2037
	dc.w	$2038,$2039,$3130,$3131

; Scoreboard picture, 4 planes
file_scoreboard:
	dc.b	'SCOREBOA.IFF',0

; Title picture, 5 planes
file_title:
	dc.b	'TITLE',0
	dc.b	$00

; 16 x black, to fade out
black_palette:
	dcb.b	32,0

; Which end: up pitch, down pitch
menu_toss:
	dc.w	$0000,$0001,$0005,$0102,$0022,$01ff,$0608,$ff07
	dc.w	$0900

; The eight formations, see tactic_files
menu_formation:
	dc.w	$0000,$0002,$0002,$0102,$0015,$0703,$0414,$0305
	dc.w	$1e0d,$0429,$0d05,$2a03,$065c,$0307,$5d0d,$065e
	dc.w	$0d07,$5f00,$0000,$0fff,$000c,$0fa0,$0fff,$0fff
	dc.w	$0fff,$0fff,$0fff,$0fff,$0fff,$0fff,$0fff,$0fff
	dc.w	$0fff,$0fff

; per surface: change of speed and stamina
surface_skills:
	dc.w	$0000,$0000,$0000,$fffb,$000a,$0000,$fff6,$0000
	dc.w	$fff6,$fffb

; 32 pointers. Each referee, four bytes and a name: limit, added after a yellow card, added after a let-off, chance % of giving the foul. 200 or more in the second: he shows red at once
referee_table:
	dc.l	referee_r_j_fernandez
	dc.l	referee_f_z_appa
	dc.l	referee_j_daniels
	dc.l	referee_s_screech
	dc.l	referee_j_brawn
	dc.l	referee_a_n_indi
	dc.l	referee_d_morgan
	dc.l	referee_t_boylan
	dc.l	referee_n_rajah
	dc.l	referee_b_brown
	dc.l	referee_j_martyn
	dc.l	referee_m_taylor
	dc.l	referee_r_harper
	dc.l	referee_a_gupta
	dc.l	referee_r_fripp
	dc.l	referee_a_dent
	dc.l	referee_i_ball
	dc.l	referee_v_jones
	dc.l	referee_d_wooley
	dc.l	referee_d_dufus
	dc.l	referee_g_ellis
	dc.l	referee_s_fuse
	dc.l	referee_s_redpath
	dc.l	referee_w_hale
	dc.l	referee_i_scream
	dc.l	referee_b_a_mcgee
	dc.l	referee_i_willis
	dc.l	referee_e_mann
	dc.l	referee_g_togni
	dc.l	referee_c_moore
	dc.l	referee_m_thatcher
	dc.l	referee_m_spurway

; Limit, + after a card, + after a let-off, % of fouls given, name
referee_r_j_fernandez:
	dc.b	$0f,$06,$04
	dc.b	'PR.J. FERNANDEZ',0

; Limit 20, + 20 after a card, + 10 after a let-off, gives 85% of fouls
referee_f_z_appa:
	dc.b	$14,$14,$0a
	dc.b	'UF.Z. APPA',0

; Limit 5, + 3 after a card, + 0 after a let-off, gives 30% of fouls
referee_j_daniels:
	dc.b	$05,$03,$00,$1e
	dc.b	'J. DANIELS',0

; Limit 1, + 0 after a card, + 0 after a let-off, gives 40% of fouls
referee_s_screech:
	dc.b	$01,$00,$00
	dc.b	'(S. SCREECH',0

; Limit 20, + 10 after a card, + 0 after a let-off, gives 90% of fouls
referee_j_brawn:
	dc.b	$14,$0a,$00
	dc.b	'ZJ. BRAWN',0

; Limit 10, + 200 after a card, + 10 after a let-off, gives 10% of fouls
referee_a_n_indi:
	dc.w	$0ac8,$0a0a
	dc.b	'A.N. INDI',0

; Limit 10, + 5 after a card, + 2 after a let-off, gives 70% of fouls
referee_d_morgan:
	dc.b	$0a,$05,$02
	dc.b	'FD. MORGAN',0

; Limit 20, + 2 after a card, + 2 after a let-off, gives 30% of fouls
referee_t_boylan:
	dc.b	$14,$02,$02
	dc.b	'(T. BOYLAN',0

; Limit 15, + 4 after a card, + 4 after a let-off, gives 60% of fouls
referee_n_rajah:
	dc.b	$0f,$04,$04
	dc.b	'<N. RAJAH',0

; Limit 10, + 3 after a card, + 2 after a let-off, gives 80% of fouls
referee_b_brown:
	dc.b	$0a,$03,$02
	dc.b	'PB. BROWN',0

; Limit 30, + 10 after a card, + 5 after a let-off, gives 100% of fouls
referee_j_martyn:
	dc.b	$1e,$0a,$05
	dc.b	'dJ. MARTYN',0

; Limit 17, + 2 after a card, + 1 after a let-off, gives 75% of fouls
referee_m_taylor:
	dc.b	$11,$02,$01
	dc.b	'KM. TAYLOR',0

; Limit 20, + 20 after a card, + 7 after a let-off, gives 60% of fouls
referee_r_harper:
	dc.b	$14,$14,$07
	dc.b	'<R. HARPER',0

; Limit 1, + 0 after a card, + 0 after a let-off, gives 100% of fouls
referee_a_gupta:
	dc.b	$01,$00,$00
	dc.b	'dA. GUPTA',0

; Limit 5, + 0 after a card, + 0 after a let-off, gives 100% of fouls
referee_r_fripp:
	dc.b	$05,$00,$00
	dc.b	'dR. FRIPP',0

; Limit 25, + 7 after a card, + 7 after a let-off, gives 90% of fouls
referee_a_dent:
	dc.b	$19,$07,$07
	dc.b	'ZA. DENT',0

; Limit 16, + 1 after a card, + 1 after a let-off, gives 100% of fouls
referee_i_ball:
	dc.b	$10,$01,$01
	dc.b	'dI. BALL',0

; Limit 4, + 200 after a card, + 0 after a let-off, gives 80% of fouls
referee_v_jones:
	dc.b	$04,$c8,$00
	dc.b	'PV. JONES',0

; Limit 20, + 6 after a card, + 6 after a let-off, gives 30% of fouls
referee_d_wooley:
	dc.b	$14,$06,$06,$1e
	dc.b	'D. WOOLEY',0

; Limit 16, + 15 after a card, + 2 after a let-off, gives 50% of fouls
referee_d_dufus:
	dc.b	$10,$0f,$02
	dc.b	'2D. DUFUS',0

; Limit 25, + 6 after a card, + 1 after a let-off, gives 75% of fouls
referee_g_ellis:
	dc.b	$19,$06,$01
	dc.b	'KG. ELLIS',0

; Limit 8, + 2 after a card, + 1 after a let-off, gives 80% of fouls
referee_s_fuse:
	dc.b	$08,$02,$01
	dc.b	'PS. FUSE',0

; Limit 20, + 10 after a card, + 5 after a let-off, gives 90% of fouls
referee_s_redpath:
	dc.b	$14,$0a,$05
	dc.b	'ZS. REDPATH',0

; Limit 30, + 20 after a card, + 1 after a let-off, gives 100% of fouls
referee_w_hale:
	dc.b	$1e,$14,$01
	dc.b	'dW. HALE',0

; Limit 50, + 10 after a card, + 5 after a let-off, gives 90% of fouls
referee_i_scream:
	dc.b	$32,$0a,$05
	dc.b	'ZI. SCREAM',0

; Limit 10, + 1 after a card, + 1 after a let-off, gives 50% of fouls
referee_b_a_mcgee:
	dc.b	$0a,$01,$01
	dc.b	'2B. A. MCGEE',0

; Limit 50, + 50 after a card, + 5 after a let-off, gives 90% of fouls
referee_i_willis:
	dc.b	$32,$32,$05
	dc.b	'ZI. WILLIS',0

; Limit 5, + 5 after a card, + 2 after a let-off, gives 80% of fouls
referee_e_mann:
	dc.b	$05,$05,$02
	dc.b	'PE. MANN',0

; Limit 10, + 0 after a card, + 5 after a let-off, gives 70% of fouls
referee_g_togni:
	dc.b	$0a,$00,$05
	dc.b	'FG. TOGNI',0

; Limit 10, + 0 after a card, + 0 after a let-off, gives 100% of fouls
referee_c_moore:
	dc.b	$0a,$00,$00
	dc.b	'dC. MOORE',0

; Limit 1, + 0 after a card, + 0 after a let-off, gives 100% of fouls
referee_m_thatcher:
	dc.b	$01,$00,$00
	dc.b	'dM. THATCHER',0

; Limit 20, + 10 after a card, + 5 after a let-off, gives 90% of fouls
referee_m_spurway:
	dc.b	$14,$0a,$05
	dc.b	'ZM. SPURWAY',0
	dc.b	$00

; 14 bytes each. The heading strip of the league screen: English is in MAINLEAGUE itself, so this starts with the second language
files_topleague:
	dc.b	'topleague.dut',0
	dc.b	'topleague.fre',0
	dc.b	'topleague.ger',0
	dc.b	'topleague.ita',0

; Added to the speed of all 22 players: + 40, 0, - 40
league_level_speeds:
	dc.w	$0028,$0000,$ffd8

; 11 bytes each, one per language. Button strip with MODIFY, LOAD, DONE
files_lmenu1:
	dc.b	'LMENU1.ENG',0
	dc.b	'LMENU1.DUT',0
	dc.b	'LMENU1.FRE',0
	dc.b	'LMENU1.GER',0
	dc.b	'LMENU1.ITA',0

; Button strip while modifying
files_lmenu2:
	dc.b	'LMENU2.ENG',0
	dc.b	'LMENU2.DUT',0
	dc.b	'LMENU2.FRE',0
	dc.b	'LMENU2.GER',0
	dc.b	'LMENU2.ITA',0

; Button strip between matches
files_lmenu3:
	dc.b	'LMENU3.ENG',0
	dc.b	'LMENU3.DUT',0
	dc.b	'LMENU3.FRE',0
	dc.b	'LMENU3.GER',0
	dc.b	'LMENU3.ITA',0

; League screen
file_mainleague:
	dc.b	'MAINLEAGUE',0

; Format of button lists: docs/DATA.md
buttons_league:
	dc.w	$0000,$0002,$0006,$00d6,$0058,$0015,$000e,$005e
	dc.w	$00d6,$0082,$0015,$000e,$00e0,$00d6,$0057,$0015
	dc.w	$000e

; Eight teams and the way out
buttons_modify:
	dc.w	$0001,$0008,$0006,$0053,$0132,$0010,$0005,$0006
	dc.w	$0063,$0132,$0010,$0005,$0006,$0073,$0132,$0010
	dc.w	$0005,$0006,$0083,$0132,$0010,$0005,$0006,$0093
	dc.w	$0132,$0010,$0005,$0006,$00a3,$0132,$0010,$0005
	dc.w	$0006,$00b3,$0132,$0010,$0005,$0006,$00c3,$0132
	dc.w	$0010,$0005,$0006,$00d6,$0131,$0015,$000e

; Three buttons
buttons_match:
	dc.w	$0000,$0002,$0006,$00d6,$0064,$0015,$000e,$006a
	dc.w	$00d6,$0068,$0015,$000e,$00d2,$00d6,$0065,$0015
	dc.w	$000e

; x of played, won, drawn, lost, points and the player's name for the six columns
league_columns:
	dc.w	$009e,$00b7,$00cf,$00e7,$00ff,$0123

; 56 matches: home, away. 14 rounds of 4, everyone plays everyone twice
fixtures:
	dc.w	$0000,$0001,$0002,$0003,$0004,$0005,$0006,$0007
	dc.w	$0000,$0002,$0001,$0003,$0004,$0006,$0005,$0007
	dc.w	$0000,$0003,$0001,$0002,$0004,$0007,$0005,$0006
	dc.w	$0000,$0004,$0001,$0005,$0002,$0006,$0003,$0007
	dc.w	$0000,$0005,$0001,$0006,$0002,$0007,$0003,$0004
	dc.w	$0000,$0006,$0001,$0007,$0002,$0004,$0003,$0005
	dc.w	$0000,$0007,$0001,$0004,$0002,$0005,$0003,$0006
	dc.w	$0007,$0006,$0005,$0004,$0003,$0002,$0001,$0000
	dc.w	$0007,$0005,$0006,$0004,$0003,$0001,$0002,$0000
	dc.w	$0006,$0005,$0007,$0004,$0002,$0001,$0003,$0000
	dc.w	$0007,$0003,$0006,$0002,$0005,$0001,$0004,$0000
	dc.w	$0004,$0003,$0007,$0002,$0006,$0001,$0005,$0000
	dc.w	$0005,$0003,$0004,$0002,$0007,$0001,$0006,$0000
	dc.w	$0006,$0003,$0005,$0002,$0004,$0001,$0007,$0000

; Shirt colours of the eight countries
league_colours:
	dc.w	$080a,$0fff,$000f,$00be,$0999,$0f80,$0e00,$0fc0

; One list per language
country_names:
	dc.l	countries_english
	dc.l	countries_spanish
	dc.l	countries_french
	dc.l	countries_german
	dc.l	countries_italian

; Eight names, each ending with a 0
countries_english:
	dc.b	'FRANCE',0
	dc.b	'ENGLAND',0
	dc.b	'ITALY',0
	dc.b	'ARGENTINA',0
	dc.b	'WEST GERMANY',0
	dc.b	'SPAIN',0
	dc.b	'USSR',0
	dc.b	'BRAZIL',0

; The same in Spanish
countries_spanish:
	dc.b	'FRANKRIJK',0
	dc.b	'ENGELAND',0
	dc.b	'ITALIE',0
	dc.b	'ARGENTINIE',0
	dc.b	'W. DUITSLAND',0
	dc.b	'ESPANA',0
	dc.b	'RUSLAND',0
	dc.b	'BRAZILIE',0

; The same in French
countries_french:
	dc.b	'FRANCE',0
	dc.b	'ANGLETERRE',0
	dc.b	'ITALIE',0
	dc.b	'ARGENTINE',0
	dc.b	$52,$46,$41,$00
	dc.b	'ESPAGNE',0
	dc.b	'URSS',0
	dc.b	'BRESIL',0

; The same in German
countries_german:
	dc.b	'FRANKREICH',0
	dc.b	'ENGLAND',0
	dc.b	'ITALIEN',0
	dc.b	'ARGENTINIEN',0
	dc.b	'DEUTSCHLAND',0
	dc.b	'SPANIEN',0
	dc.b	'UDSSR',0
	dc.b	'BRASILIEN',0

; The same in Italian
countries_italian:
	dc.b	'FRANCIA',0
	dc.b	'INGHILTERRA',0
	dc.b	'ITALIA',0
	dc.b	'ARGENTINA',0
	dc.b	'GERMANIA OVEST',0
	dc.b	'SPAGNA',0
	dc.b	'RUSSIA',0
	dc.b	'BRASILE',0
