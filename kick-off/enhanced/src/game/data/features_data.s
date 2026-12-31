; features_data.s - what the ENHANCEMENTS menu switches, and its texts. See frontend/features.s

FEATURES	equ	1
TXT_FEATURES	equ	65		; the first text here: its place in the tables of text.s

; One word for each feature, in the order of the menu: 0 = off, 1 = on
feature_flags:

; The test 'is he running away from the ball?' looks at the ball. Off = at a left-over number, as in 1989
feature_player_change:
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
	dc.b	-1,4,$0a			; EXIT
	even


; text 65
txt_en_features:
	dc.b	'ENHANCEMENTS',0

; text 66
txt_en_player_change_off:
	dc.b	'NEW PLAYER CHANGE OFF',0

; text 67
txt_en_player_change_on:
	dc.b	'NEW PLAYER CHANGE ON',0

; text 65
txt_nl_features:
	dc.b	'VERBETERINGEN',0

; text 66
txt_nl_player_change_off:
	dc.b	'NIEUWE SPELERKEUS UIT',0

; text 67
txt_nl_player_change_on:
	dc.b	'NIEUWE SPELERKEUS AAN',0

; text 65
txt_fr_features:
	dc.b	'AMELIORATIONS',0

; text 66
txt_fr_player_change_off:
	dc.b	'NOUV CHOIX JOUEUR NON',0

; text 67
txt_fr_player_change_on:
	dc.b	'NOUV CHOIX JOUEUR OUI',0

; text 65
txt_de_features:
	dc.b	'VERBESSERUNGEN',0

; text 66
txt_de_player_change_off:
	dc.b	'NEUE SPIELERWAHL AUS',0

; text 67
txt_de_player_change_on:
	dc.b	'NEUE SPIELERWAHL AN',0

; text 65
txt_it_features:
	dc.b	'MIGLIORAMENTI',0

; text 66
txt_it_player_change_off:
	dc.b	'NUOVO CAMBIO UOMO NO',0

; text 67
txt_it_player_change_on:
	dc.b	'NUOVO CAMBIO UOMO SI',0
	even
