; features_data.s - what the ENHANCEMENTS menu switches, and its texts. See frontend/features.s

FEATURES	equ	2
TXT_FEATURES	equ	98		; the first text here: its place in the tables of text.s

; One word for each feature, in the order of the menu: 0 = off, 1 = on
feature_flags:

; The test 'is he running away from the ball?' looks at the ball. Off = at a left-over number, as in 1989
feature_player_change:
	dc.w	1

; Each kind of pitch has its own colours. Off = always the green of the normal one, as in 1989
feature_pitch_colours:
	dc.w	1

; The menu starts on the choice made last
choice_feature:
	dc.w	0

; ENHANCEMENTS. menu_features puts in the texts for on or off. Format: docs/DATA.md
menu_features_list:
	dc.w	0				; one heading
	dc.w	-1,0,$102,TXT_FEATURES		; centred on row 0, style, text
	dc.b	FEATURES			; number of the last choice

; Column -1 = centred, row, text
menu_features_first:
	dc.b	-1,2,0
	dc.b	-1,3,0
	dc.b	-1,5,$0a			; EXIT
	even


; text 98
txt_en_features:
	dc.b	'ENHANCEMENTS',0

; text 99
txt_en_player_change_off:
	dc.b	'NEW PLAYER CHANGE OFF',0

; text 100
txt_en_player_change_on:
	dc.b	'NEW PLAYER CHANGE ON',0

; text 101
txt_en_pitch_colours_off:
	dc.b	'PITCH COLOURS OFF',0

; text 102
txt_en_pitch_colours_on:
	dc.b	'PITCH COLOURS ON',0

; text 98
txt_es_features:
	dc.b	'MEJORAS',0

; text 99
txt_es_player_change_off:
	dc.b	'NUEVO CAMBIO JUGADOR NO',0

; text 100
txt_es_player_change_on:
	dc.b	'NUEVO CAMBIO JUGADOR SI',0

; text 101
txt_es_pitch_colours_off:
	dc.b	'COLORES DEL CAMPO NO',0

; text 102
txt_es_pitch_colours_on:
	dc.b	'COLORES DEL CAMPO SI',0

; text 98
txt_fr_features:
	dc.b	'AMELIORATIONS',0

; text 99
txt_fr_player_change_off:
	dc.b	'NOUV CHOIX JOUEUR NON',0

; text 100
txt_fr_player_change_on:
	dc.b	'NOUV CHOIX JOUEUR OUI',0

; text 101
txt_fr_pitch_colours_off:
	dc.b	'COULEURS TERRAIN NON',0

; text 102
txt_fr_pitch_colours_on:
	dc.b	'COULEURS TERRAIN OUI',0

; text 98
txt_de_features:
	dc.b	'VERBESSERUNGEN',0

; text 99
txt_de_player_change_off:
	dc.b	'NEUE SPIELERWAHL AUS',0

; text 100
txt_de_player_change_on:
	dc.b	'NEUE SPIELERWAHL AN',0

; text 101
txt_de_pitch_colours_off:
	dc.b	'PLATZFARBEN AUS',0

; text 102
txt_de_pitch_colours_on:
	dc.b	'PLATZFARBEN AN',0

; text 98
txt_it_features:
	dc.b	'MIGLIORAMENTI',0

; text 99
txt_it_player_change_off:
	dc.b	'NUOVO CAMBIO UOMO NO',0

; text 100
txt_it_player_change_on:
	dc.b	'NUOVO CAMBIO UOMO SI',0

; text 101
txt_it_pitch_colours_off:
	dc.b	'COLORI DEL CAMPO NO',0

; text 102
txt_it_pitch_colours_on:
	dc.b	'COLORI DEL CAMPO SI',0
	even
