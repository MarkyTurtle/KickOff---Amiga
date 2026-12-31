; text.s - the five languages


; five languages x 65 string pointers, after five table pointers
text_tables:
	dc.l	texts_english                           	; 28ede
	dc.l	texts_dutch                           	; 28ee2
	dc.l	texts_french                           	; 28ee6
	dc.l	texts_german                           	; 28eea
	dc.l	texts_italian                           	; 28eee

; 65 texts, numbered from 0
texts_english:
	dc.l	txt_en_kick_off                           	; 28ef2
	dc.l	txt_en_practice_skills                           	; 28ef6
	dc.l	txt_en_practice_penalties                           	; 28efa
	dc.l	txt_en_single_game                           	; 28efe
	dc.l	txt_en_league_competition                           	; 28f02
	dc.l	txt_en_match_length                           	; 28f06
	dc.l	txt_en_minutes                           	; 28f0a
	dc.l	txt_en_options                           	; 28f0e
	dc.l	txt_en_up_pitch                           	; 28f12
	dc.l	txt_en_down_pitch                           	; 28f16
	dc.l	txt_en_exit                           	; 28f1a
	dc.l	txt_en_one_player                           	; 28f1e
	dc.l	txt_en_two_players                           	; 28f22
	dc.l	txt_en_team_class                           	; 28f26
	dc.l	txt_en_international                           	; 28f2a
	dc.l	txt_en_national_league                           	; 28f2e
	dc.l	txt_en_reserve_league                           	; 28f32
	dc.l	txt_en_youth_league                           	; 28f36
	dc.l	txt_en_sunday_league                           	; 28f3a
	dc.l	txt_en_wins_the_toss                           	; 28f3e
	dc.l	txt_en_4_2_4                           	; 28f42
	dc.l	txt_en_select_formation                           	; 28f46
	dc.l	txt_en_foul_by                           	; 28f4a
	dc.l	txt_en_goal_kick                           	; 28f4e
	dc.l	txt_en_injury_time                           	; 28f52
	dc.l	txt_en_full_time                           	; 28f56
	dc.l	txt_en_half_time                           	; 28f5a
	dc.l	txt_en_continue                           	; 28f5e
	dc.l	txt_en_yellow_card                           	; 28f62
	dc.l	txt_en_red_card                           	; 28f66
	dc.l	txt_en_4_3_3                           	; 28f6a
	dc.l	txt_en_penalty                           	; 28f6e
	dc.l	txt_en_the_winners                           	; 28f72
	dc.l	txt_en_a_draw                           	; 28f76
	dc.l	txt_en_select                           	; 28f7a
	dc.l	txt_en_play_again                           	; 28f7e
	dc.l	txt_en_english                           	; 28f82
	dc.l	txt_en_nederlands                           	; 28f86
	dc.l	txt_en_francais                           	; 28f8a
	dc.l	txt_en_deutsch                           	; 28f8e
	dc.l	txt_en_italiano                           	; 28f92
	dc.l	txt_en_4_4_2                           	; 28f96
	dc.l	txt_en_5_3_2                           	; 28f9a
	dc.l	txt_en_player                           	; 28f9e
	dc.l	txt_en_load_league                           	; 28fa2
	dc.l	txt_en_save_league                           	; 28fa6
	dc.l	txt_en_insert_data_disk                           	; 28faa
	dc.l	txt_en_insert_program_disk                           	; 28fae
	dc.l	txt_en_press_f_b_when_ready                           	; 28fb2
	dc.l	txt_en_enter_filename                           	; 28fb6
	dc.l	txt_en_referee                           	; 28fba
	dc.l	txt_en_quit                           	; 28fbe
	dc.l	txt_en_done                           	; 28fc2
	dc.l	txt_en_goal                           	; 28fc6
	dc.l	txt_en_corner_kick                           	; 28fca
	dc.l	txt_en_throw_in                           	; 28fce
	dc.l	txt_en_scorer                           	; 28fd2
	dc.l	txt_en_joystick_2                           	; 28fd6
	dc.l	txt_en_joystick_1                           	; 28fda
	dc.l	txt_en_computer                           	; 28fde
	dc.l	txt_en_2_x_5_minutes                           	; 28fe2
	dc.l	txt_en_2_x_10_minutes                           	; 28fe6
	dc.l	txt_en_2_x_20_minutes                           	; 28fea
	dc.l	txt_en_2_x_30_minutes                           	; 28fee
	dc.l	txt_en_2_x_45_minutes                           	; 28ff2
	dc.l	txt_en_features
	dc.l	txt_en_player_change_off
	dc.l	txt_en_player_change_on

; 36-40, the names of the languages, point at text 41: the language menu only ever appears in English
texts_dutch:
	dc.l	txt_nl_kick_off                           	; 28ff6
	dc.l	txt_nl_practice_skills                           	; 28ffa
	dc.l	txt_nl_practice_penalties                           	; 28ffe
	dc.l	txt_nl_single_game                           	; 29002
	dc.l	txt_nl_league_competition                           	; 29006
	dc.l	txt_nl_match_length                           	; 2900a
	dc.l	txt_nl_minutes                           	; 2900e
	dc.l	txt_nl_options                           	; 29012
	dc.l	txt_nl_up_pitch                           	; 29016
	dc.l	txt_nl_down_pitch                           	; 2901a
	dc.l	txt_nl_exit                           	; 2901e
	dc.l	txt_nl_one_player                           	; 29022
	dc.l	txt_nl_two_players                           	; 29026
	dc.l	txt_nl_team_class                           	; 2902a
	dc.l	txt_nl_international                           	; 2902e
	dc.l	txt_nl_national_league                           	; 29032
	dc.l	txt_nl_reserve_league                           	; 29036
	dc.l	txt_nl_youth_league                           	; 2903a
	dc.l	txt_nl_sunday_league                           	; 2903e
	dc.l	txt_nl_wins_the_toss                           	; 29042
	dc.l	txt_nl_4_2_4                           	; 29046
	dc.l	txt_nl_select_formation                           	; 2904a
	dc.l	txt_nl_foul_by                           	; 2904e
	dc.l	txt_nl_goal_kick                           	; 29052
	dc.l	txt_nl_injury_time                           	; 29056
	dc.l	txt_nl_full_time                           	; 2905a
	dc.l	txt_nl_half_time                           	; 2905e
	dc.l	txt_nl_continue                           	; 29062
	dc.l	txt_nl_yellow_card                           	; 29066
	dc.l	txt_nl_red_card                           	; 2906a
	dc.l	txt_nl_4_3_3                           	; 2906e
	dc.l	txt_nl_penalty                           	; 29072
	dc.l	txt_nl_the_winners                           	; 29076
	dc.l	txt_nl_a_draw                           	; 2907a
	dc.l	txt_nl_select                           	; 2907e
	dc.l	txt_nl_play_again                           	; 29082
	dc.l	txt_nl_4_4_2                           	; 29086
	dc.l	txt_nl_4_4_2                           	; 2908a
	dc.l	txt_nl_4_4_2                           	; 2908e
	dc.l	txt_nl_4_4_2                           	; 29092
	dc.l	txt_nl_4_4_2                           	; 29096
	dc.l	txt_nl_4_4_2                           	; 2909a
	dc.l	txt_nl_5_3_2                           	; 2909e
	dc.l	txt_nl_player                           	; 290a2
	dc.l	txt_nl_load_league                           	; 290a6
	dc.l	txt_nl_save_league                           	; 290aa
	dc.l	txt_nl_insert_data_disk                           	; 290ae
	dc.l	txt_nl_insert_program_disk                           	; 290b2
	dc.l	txt_nl_press_f_b_when_ready                           	; 290b6
	dc.l	txt_nl_enter_filename                           	; 290ba
	dc.l	txt_nl_referee                           	; 290be
	dc.l	txt_nl_quit                           	; 290c2
	dc.l	txt_nl_done                           	; 290c6
	dc.l	txt_nl_goal                           	; 290ca
	dc.l	txt_nl_corner_kick                           	; 290ce
	dc.l	txt_nl_throw_in                           	; 290d2
	dc.l	txt_nl_scorer                           	; 290d6
	dc.l	txt_nl_joystick_2                           	; 290da
	dc.l	txt_nl_joystick_1                           	; 290de
	dc.l	txt_nl_computer                           	; 290e2
	dc.l	txt_nl_2_x_5_minutes                           	; 290e6
	dc.l	txt_nl_2_x_10_minutes                           	; 290ea
	dc.l	txt_nl_2_x_20_minutes                           	; 290ee
	dc.l	txt_nl_2_x_30_minutes                           	; 290f2
	dc.l	txt_nl_2_x_45_minutes                           	; 290f6
	dc.l	txt_nl_features
	dc.l	txt_nl_player_change_off
	dc.l	txt_nl_player_change_on

; As texts_dutch
texts_french:
	dc.l	txt_fr_kick_off                           	; 290fa
	dc.l	txt_fr_practice_skills                           	; 290fe
	dc.l	txt_fr_practice_penalties                           	; 29102
	dc.l	txt_fr_single_game                           	; 29106
	dc.l	txt_fr_league_competition                           	; 2910a
	dc.l	txt_fr_match_length                           	; 2910e
	dc.l	txt_fr_minutes                           	; 29112
	dc.l	txt_fr_options                           	; 29116
	dc.l	txt_fr_up_pitch                           	; 2911a
	dc.l	txt_fr_down_pitch                           	; 2911e
	dc.l	txt_fr_exit                           	; 29122
	dc.l	txt_fr_one_player                           	; 29126
	dc.l	txt_fr_two_players                           	; 2912a
	dc.l	txt_fr_team_class                           	; 2912e
	dc.l	txt_fr_international                           	; 29132
	dc.l	txt_fr_national_league                           	; 29136
	dc.l	txt_fr_reserve_league                           	; 2913a
	dc.l	txt_fr_youth_league                           	; 2913e
	dc.l	txt_fr_sunday_league                           	; 29142
	dc.l	txt_fr_wins_the_toss                           	; 29146
	dc.l	txt_fr_4_2_4                           	; 2914a
	dc.l	txt_fr_select_formation                           	; 2914e
	dc.l	txt_fr_foul_by                           	; 29152
	dc.l	txt_fr_goal_kick                           	; 29156
	dc.l	txt_fr_injury_time                           	; 2915a
	dc.l	txt_fr_full_time                           	; 2915e
	dc.l	txt_fr_half_time                           	; 29162
	dc.l	txt_fr_continue                           	; 29166
	dc.l	txt_fr_yellow_card                           	; 2916a
	dc.l	txt_fr_red_card                           	; 2916e
	dc.l	txt_fr_4_3_3                           	; 29172
	dc.l	txt_fr_penalty                           	; 29176
	dc.l	txt_fr_the_winners                           	; 2917a
	dc.l	txt_fr_a_draw                           	; 2917e
	dc.l	txt_fr_select                           	; 29182
	dc.l	txt_fr_play_again                           	; 29186
	dc.l	txt_fr_4_4_2                           	; 2918a
	dc.l	txt_fr_4_4_2                           	; 2918e
	dc.l	txt_fr_4_4_2                           	; 29192
	dc.l	txt_fr_4_4_2                           	; 29196
	dc.l	txt_fr_4_4_2                           	; 2919a
	dc.l	txt_fr_4_4_2                           	; 2919e
	dc.l	txt_fr_5_3_2                           	; 291a2
	dc.l	txt_fr_player                           	; 291a6
	dc.l	txt_fr_load_league                           	; 291aa
	dc.l	txt_fr_save_league                           	; 291ae
	dc.l	txt_fr_insert_data_disk                           	; 291b2
	dc.l	txt_fr_insert_program_disk                           	; 291b6
	dc.l	txt_fr_press_f_b_when_ready                           	; 291ba
	dc.l	txt_fr_enter_filename                           	; 291be
	dc.l	txt_fr_referee                           	; 291c2
	dc.l	txt_fr_quit                           	; 291c6
	dc.l	txt_fr_done                           	; 291ca
	dc.l	txt_fr_goal                           	; 291ce
	dc.l	txt_fr_corner_kick                           	; 291d2
	dc.l	txt_fr_throw_in                           	; 291d6
	dc.l	txt_fr_scorer                           	; 291da
	dc.l	txt_fr_joystick_2                           	; 291de
	dc.l	txt_fr_joystick_1                           	; 291e2
	dc.l	txt_fr_computer                           	; 291e6
	dc.l	txt_fr_2_x_5_minutes                           	; 291ea
	dc.l	txt_fr_2_x_10_minutes                           	; 291ee
	dc.l	txt_fr_2_x_20_minutes                           	; 291f2
	dc.l	txt_fr_2_x_30_minutes                           	; 291f6
	dc.l	txt_fr_2_x_45_minutes                           	; 291fa
	dc.l	txt_fr_features
	dc.l	txt_fr_player_change_off
	dc.l	txt_fr_player_change_on

; As texts_dutch. Texts 6 and 7 are the wrong way round
texts_german:
	dc.l	txt_de_kick_off                           	; 291fe
	dc.l	txt_de_practice_skills                           	; 29202
	dc.l	txt_de_practice_penalties                           	; 29206
	dc.l	txt_de_single_game                           	; 2920a
	dc.l	txt_de_league_competition                           	; 2920e
	dc.l	txt_de_match_length                           	; 29212
	dc.l	txt_de_minutes                           	; 29216
	dc.l	txt_de_options                           	; 2921a
	dc.l	txt_de_up_pitch                           	; 2921e
	dc.l	txt_de_down_pitch                           	; 29222
	dc.l	txt_de_exit                           	; 29226
	dc.l	txt_de_one_player                           	; 2922a
	dc.l	txt_de_two_players                           	; 2922e
	dc.l	txt_de_team_class                           	; 29232
	dc.l	txt_de_international                           	; 29236
	dc.l	txt_de_national_league                           	; 2923a
	dc.l	txt_de_reserve_league                           	; 2923e
	dc.l	txt_de_youth_league                           	; 29242
	dc.l	txt_de_sunday_league                           	; 29246
	dc.l	txt_de_wins_the_toss                           	; 2924a
	dc.l	txt_de_4_2_4                           	; 2924e
	dc.l	txt_de_select_formation                           	; 29252
	dc.l	txt_de_foul_by                           	; 29256
	dc.l	txt_de_goal_kick                           	; 2925a
	dc.l	txt_de_injury_time                           	; 2925e
	dc.l	txt_de_full_time                           	; 29262
	dc.l	txt_de_half_time                           	; 29266
	dc.l	txt_de_continue                           	; 2926a
	dc.l	txt_de_yellow_card                           	; 2926e
	dc.l	txt_de_red_card                           	; 29272
	dc.l	txt_de_4_3_3                           	; 29276
	dc.l	txt_de_penalty                           	; 2927a
	dc.l	txt_de_the_winners                           	; 2927e
	dc.l	txt_de_a_draw                           	; 29282
	dc.l	txt_de_select                           	; 29286
	dc.l	txt_de_play_again                           	; 2928a
	dc.l	txt_de_4_4_2                           	; 2928e
	dc.l	txt_de_4_4_2                           	; 29292
	dc.l	txt_de_4_4_2                           	; 29296
	dc.l	txt_de_4_4_2                           	; 2929a
	dc.l	txt_de_4_4_2                           	; 2929e
	dc.l	txt_de_4_4_2                           	; 292a2
	dc.l	txt_de_5_3_2                           	; 292a6
	dc.l	txt_de_player                           	; 292aa
	dc.l	txt_de_load_league                           	; 292ae
	dc.l	txt_de_save_league                           	; 292b2
	dc.l	txt_de_insert_data_disk                           	; 292b6
	dc.l	txt_de_insert_program_disk                           	; 292ba
	dc.l	txt_de_press_f_b_when_ready                           	; 292be
	dc.l	txt_de_enter_filename                           	; 292c2
	dc.l	txt_de_referee                           	; 292c6
	dc.l	txt_de_quit                           	; 292ca
	dc.l	txt_de_done                           	; 292ce
	dc.l	txt_de_goal                           	; 292d2
	dc.l	txt_de_corner_kick                           	; 292d6
	dc.l	txt_de_throw_in                           	; 292da
	dc.l	txt_de_scorer                           	; 292de
	dc.l	txt_de_joystick_2                           	; 292e2
	dc.l	txt_de_joystick_1                           	; 292e6
	dc.l	txt_de_computer                           	; 292ea
	dc.l	txt_de_2_x_5_minutes                           	; 292ee
	dc.l	txt_de_2_x_10_minutes                           	; 292f2
	dc.l	txt_de_2_x_20_minutes                           	; 292f6
	dc.l	txt_de_2_x_30_minutes                           	; 292fa
	dc.l	txt_de_2_x_45_minutes                           	; 292fe
	dc.l	txt_de_features
	dc.l	txt_de_player_change_off
	dc.l	txt_de_player_change_on

; As texts_dutch
texts_italian:
	dc.l	txt_it_kick_off                           	; 29302
	dc.l	txt_it_practice_skills                           	; 29306
	dc.l	txt_it_practice_penalties                           	; 2930a
	dc.l	txt_it_single_game                           	; 2930e
	dc.l	txt_it_league_competition                           	; 29312
	dc.l	txt_it_match_length                           	; 29316
	dc.l	txt_it_minutes                           	; 2931a
	dc.l	txt_it_options                           	; 2931e
	dc.l	txt_it_up_pitch                           	; 29322
	dc.l	txt_it_down_pitch                           	; 29326
	dc.l	txt_it_exit                           	; 2932a
	dc.l	txt_it_one_player                           	; 2932e
	dc.l	txt_it_two_players                           	; 29332
	dc.l	txt_it_team_class                           	; 29336
	dc.l	txt_it_international                           	; 2933a
	dc.l	txt_it_national_league                           	; 2933e
	dc.l	txt_it_reserve_league                           	; 29342
	dc.l	txt_it_youth_league                           	; 29346
	dc.l	txt_it_sunday_league                           	; 2934a
	dc.l	txt_it_wins_the_toss                           	; 2934e
	dc.l	txt_it_4_2_4                           	; 29352
	dc.l	txt_it_select_formation                           	; 29356
	dc.l	txt_it_foul_by                           	; 2935a
	dc.l	txt_it_goal_kick                           	; 2935e
	dc.l	txt_it_injury_time                           	; 29362
	dc.l	txt_it_full_time                           	; 29366
	dc.l	txt_it_half_time                           	; 2936a
	dc.l	txt_it_continue                           	; 2936e
	dc.l	txt_it_yellow_card                           	; 29372
	dc.l	txt_it_red_card                           	; 29376
	dc.l	txt_it_4_3_3                           	; 2937a
	dc.l	txt_it_penalty                           	; 2937e
	dc.l	txt_it_the_winners                           	; 29382
	dc.l	txt_it_a_draw                           	; 29386
	dc.l	txt_it_select                           	; 2938a
	dc.l	txt_it_play_again                           	; 2938e
	dc.l	txt_it_4_4_2                           	; 29392
	dc.l	txt_it_4_4_2                           	; 29396
	dc.l	txt_it_4_4_2                           	; 2939a
	dc.l	txt_it_4_4_2                           	; 2939e
	dc.l	txt_it_4_4_2                           	; 293a2
	dc.l	txt_it_4_4_2                           	; 293a6
	dc.l	txt_it_5_3_2                           	; 293aa
	dc.l	txt_it_player                           	; 293ae
	dc.l	txt_it_load_league                           	; 293b2
	dc.l	txt_it_save_league                           	; 293b6
	dc.l	txt_it_insert_data_disk                           	; 293ba
	dc.l	txt_it_insert_program_disk                           	; 293be
	dc.l	txt_it_press_f_b_when_ready                           	; 293c2
	dc.l	txt_it_enter_filename                           	; 293c6
	dc.l	txt_it_referee                           	; 293ca
	dc.l	txt_it_quit                           	; 293ce
	dc.l	txt_it_done                           	; 293d2
	dc.l	txt_it_goal                           	; 293d6
	dc.l	txt_it_corner_kick                           	; 293da
	dc.l	txt_it_throw_in                           	; 293de
	dc.l	txt_it_scorer                           	; 293e2
	dc.l	txt_it_joystick_2                           	; 293e6
	dc.l	txt_it_joystick_1                           	; 293ea
	dc.l	txt_it_computer                           	; 293ee
	dc.l	txt_it_2_x_5_minutes                           	; 293f2
	dc.l	txt_it_2_x_10_minutes                           	; 293f6
	dc.l	txt_it_2_x_20_minutes                           	; 293fa
	dc.l	txt_it_2_x_30_minutes                           	; 293fe
	dc.l	txt_it_2_x_45_minutes                           	; 29402
	dc.l	txt_it_features
	dc.l	txt_it_player_change_off
	dc.l	txt_it_player_change_on

; text 0
txt_en_kick_off:
	dc.b	'KICK-OFF',0                        	; 29406

; text 1
txt_en_practice_skills:
	dc.b	'PRACTICE SKILLS',0                 	; 2940f

; text 2
txt_en_practice_penalties:
	dc.b	'PRACTICE PENALTIES',0              	; 2941f

; text 3
txt_en_single_game:
	dc.b	'SINGLE GAME',0                     	; 29432

; text 4
txt_en_league_competition:
	dc.b	'LEAGUE COMPETITION',0              	; 2943e

; text 5
txt_en_match_length:
	dc.b	'MATCH LENGTH',0                    	; 29451

; text 6
txt_en_minutes:
	dc.b	'MINUTES',0                         	; 2945e

; text 7
txt_en_options:
	dc.b	'OPTIONS',0                         	; 29466

; text 8
txt_en_up_pitch:
	dc.b	'UP PITCH',0                        	; 2946e

; text 9
txt_en_down_pitch:
	dc.b	'DOWN PITCH',0                      	; 29477

; text 10
txt_en_exit:
	dc.b	'EXIT',0                            	; 29482

; text 11
txt_en_one_player:
	dc.b	'ONE PLAYER',0                      	; 29487

; text 12
txt_en_two_players:
	dc.b	'TWO PLAYERS',0                     	; 29492

; text 13
txt_en_team_class:
	dc.b	'TEAM CLASS:',0                     	; 2949e

; text 14
txt_en_international:
	dc.b	'INTERNATIONAL',0                   	; 294aa

; text 15
txt_en_national_league:
	dc.b	'NATIONAL LEAGUE',0                 	; 294b8

; text 16
txt_en_reserve_league:
	dc.b	'RESERVE LEAGUE',0                  	; 294c8

; text 17
txt_en_youth_league:
	dc.b	'YOUTH LEAGUE',0                    	; 294d7

; text 18
txt_en_sunday_league:
	dc.b	'SUNDAY LEAGUE',0                   	; 294e4

; text 19
txt_en_wins_the_toss:
	dc.b	'WINS THE TOSS',0                   	; 294f2

; text 20
txt_en_4_2_4:
	dc.b	'4-2-4',0                           	; 29500

; text 21
txt_en_select_formation:
	dc.b	'SELECT FORMATION',0                	; 29506

; text 22
txt_en_foul_by:
	dc.b	'FOUL BY ',0                        	; 29517

; text 23
txt_en_goal_kick:
	dc.b	'GOAL KICK',0                       	; 29520

; text 24
txt_en_injury_time:
	dc.b	'INJURY TIME',0                     	; 2952a

; text 25
txt_en_full_time:
	dc.b	'FULL TIME',0                       	; 29536

; text 26
txt_en_half_time:
	dc.b	'HALF TIME',0                       	; 29540

; text 27
txt_en_continue:
	dc.b	'CONTINUE',0                        	; 2954a

; text 28
txt_en_yellow_card:
	dc.b	'YELLOW CARD! ',0                   	; 29553

; text 29
txt_en_red_card:
	dc.b	'RED CARD! ',0                      	; 29561

; text 30
txt_en_4_3_3:
	dc.b	'4-3-3',0                           	; 2956c

; text 31
txt_en_penalty:
	dc.b	'PENALTY!',0                        	; 29572

; text 32
txt_en_the_winners:
	dc.b	'THE WINNERS',0                     	; 2957b

; text 33
txt_en_a_draw:
	dc.b	'A DRAW',0                          	; 29587

; text 34
txt_en_select:
	dc.b	'SELECT:',0                         	; 2958e

; text 35
txt_en_play_again:
	dc.b	'PLAY AGAIN',0                      	; 29596

; text 36
txt_en_english:
	dc.b	'ENGLISH',0                         	; 295a1

; text 37
txt_en_nederlands:
	dc.b	'NEDERLANDS',0                      	; 295a9

; text 38
txt_en_francais:
	dc.b	'FRANCAIS',0                        	; 295b4

; text 39
txt_en_deutsch:
	dc.b	'DEUTSCH',0                         	; 295bd

; text 40
txt_en_italiano:
	dc.b	'ITALIANO',0                        	; 295c5

; text 41
txt_en_4_4_2:
	dc.b	'4-4-2',0                           	; 295ce

; text 42
txt_en_5_3_2:
	dc.b	'5-3-2',0                           	; 295d4

; text 43
txt_en_player:
	dc.b	'PLAYER ',0                         	; 295da

; text 44
txt_en_load_league:
	dc.b	'LOAD LEAGUE',0                     	; 295e2

; text 45
txt_en_save_league:
	dc.b	'SAVE LEAGUE',0                     	; 295ee

; text 46
txt_en_insert_data_disk:
	dc.b	'INSERT DATA DISK',0                	; 295fa

; text 47
txt_en_insert_program_disk:
	dc.b	'INSERT PROGRAM DISK',0             	; 2960b

; text 48
txt_en_press_f_b_when_ready:
	dc.b	'PRESS F.B. WHEN READY',0           	; 2961f

; text 49
txt_en_enter_filename:
	dc.b	'ENTER FILENAME:',0                 	; 29635

; text 50
txt_en_referee:
	dc.b	'REFEREE:',0                        	; 29645

; text 51
txt_en_quit:
	dc.b	'QUIT',0                            	; 2964e

; text 52
txt_en_done:
	dc.b	'DONE',0                            	; 29653

; text 53
txt_en_goal:
	dc.b	'GOAL! - ',0                        	; 29658

; text 54
txt_en_corner_kick:
	dc.b	'CORNER KICK',0                     	; 29661

; text 55
txt_en_throw_in:
	dc.b	'THROW IN',0                        	; 2966d

; text 56
txt_en_scorer:
	dc.b	'SCORER - ',0                       	; 29676

; text 57
txt_en_joystick_2:
	dc.b	'JOYSTICK 2',0                      	; 29680

; text 58
txt_en_joystick_1:
	dc.b	'JOYSTICK 1',0                      	; 2968b

; text 59
txt_en_computer:
	dc.b	'COMPUTER',0                        	; 29696

; text 60
txt_en_2_x_5_minutes:
	dc.b	'2 X 5 MINUTES',0                   	; 2969f

; text 61
txt_en_2_x_10_minutes:
	dc.b	'2 X 10 MINUTES',0                  	; 296ad

; text 62
txt_en_2_x_20_minutes:
	dc.b	'2 X 20 MINUTES',0                  	; 296bc

; text 63
txt_en_2_x_30_minutes:
	dc.b	'2 X 30 MINUTES',0                  	; 296cb

; text 64
txt_en_2_x_45_minutes:
	dc.b	'2 X 45 MINUTES',0                  	; 296da

; text 0
txt_nl_kick_off:
	dc.b	'KICK-OFF',0                        	; 296e9

; text 1
txt_nl_practice_skills:
	dc.b	'OEFEN BALTECHNIEKEN',0             	; 296f2

; text 2
txt_nl_practice_penalties:
	dc.b	'OEFEN STRAFSCHOPPEN',0             	; 29706

; text 3
txt_nl_single_game:
	dc.b	'SOLO SPEL',0                       	; 2971a

; text 4
txt_nl_league_competition:
	dc.b	'DIVISIE COMPETITIE',0              	; 29724

; text 5
txt_nl_match_length:
	dc.b	'SPEELDUUR',0                       	; 29737

; text 6
txt_nl_minutes:
	dc.b	'MINUTEN',0                         	; 29741

; text 7
txt_nl_options:
	dc.b	'OPTIES',0                          	; 29749

; text 8
txt_nl_up_pitch:
	dc.b	'BOVENVELD',0                       	; 29750

; text 9
txt_nl_down_pitch:
	dc.b	'ONDERVELD',0                       	; 2975a

; text 10
txt_nl_exit:
	dc.b	'VERDER',0                          	; 29764

; text 11
txt_nl_one_player:
	dc.b	'EEN SPELER',0                      	; 2976b

; text 12
txt_nl_two_players:
	dc.b	'TWEE SPELERS',0                    	; 29776

; text 13
txt_nl_team_class:
	dc.b	'TEAM KLASSE',0                     	; 29783

; text 14
txt_nl_international:
	dc.b	'INTERNATIONAAL',0                  	; 2978f

; text 15
txt_nl_national_league:
	dc.b	'EREDIVISIE',0                      	; 2979e

; text 16
txt_nl_reserve_league:
	dc.b	'TWEEDE DIVISIE',0                  	; 297a9

; text 17
txt_nl_youth_league:
	dc.b	'JEUGD DIVISIE',0                   	; 297b8

; text 18
txt_nl_sunday_league:
	dc.b	'ZATERDAG VOETBAL',0                	; 297c6

; text 19
txt_nl_wins_the_toss:
	dc.b	'WINT DE TOS',0                     	; 297d7

; text 20
txt_nl_4_2_4:
	dc.b	'4-2-4',0                           	; 297e3

; text 21
txt_nl_select_formation:
	dc.b	'KIES DE OPSTELLING',0              	; 297e9

; text 22
txt_nl_foul_by:
	dc.b	'FOUT VAN ',0                       	; 297fc

; text 23
txt_nl_goal_kick:
	dc.b	'DOELTRAP',0                        	; 29806

; text 24
txt_nl_injury_time:
	dc.b	'BLESSURETIJD',0                    	; 2980f

; text 25
txt_nl_full_time:
	dc.b	'EINDE WEDSTRIJD',0                 	; 2981c

; text 26
txt_nl_half_time:
	dc.b	'RUST',0                            	; 2982c

; text 27
txt_nl_continue:
	dc.b	'DOORGAAN',0                        	; 29831

; text 28
txt_nl_yellow_card:
	dc.b	'GELE KAART! ',0                    	; 2983a

; text 29
txt_nl_red_card:
	dc.b	'RODE KAART! ',0                    	; 29847

; text 30
txt_nl_4_3_3:
	dc.b	'4-3-3',0                           	; 29854

; text 31
txt_nl_penalty:
	dc.b	'STRAFSCHOP!',0                     	; 2985a

; text 32
txt_nl_the_winners:
	dc.b	'DE WINNAARS',0                     	; 29866

; text 33
txt_nl_a_draw:
	dc.b	'GELIJKSPEL',0                      	; 29872

; text 34
txt_nl_select:
	dc.b	'SELECTEER',0                       	; 2987d

; text 35
txt_nl_play_again:
	dc.b	'SPEEL OPNIEUW',0                   	; 29887

; text 36-41
txt_nl_4_4_2:
	dc.b	'4-4-2',0                           	; 29895

; text 42
txt_nl_5_3_2:
	dc.b	'5-3-2',0                           	; 2989b

; text 43
txt_nl_player:
	dc.b	'SPELER ',0                         	; 298a1

; text 44
txt_nl_load_league:
	dc.b	'LAADT DIVISIE',0                   	; 298a9

; text 45
txt_nl_save_league:
	dc.b	'SAVE DIVISIE',0                    	; 298b7

; text 46
txt_nl_insert_data_disk:
	dc.b	'PLAATS DATA DISK A.U.B.',0         	; 298c4

; text 47
txt_nl_insert_program_disk:
	dc.b	'PLAATS SPELDISKETTE',0             	; 298dc

; text 48
txt_nl_press_f_b_when_ready:
	dc.b	'DRUK TOETS/VUURKNOP IN',0          	; 298f0

; text 49
txt_nl_enter_filename:
	dc.b	'VOER FILENAAM IN',0                	; 29907

; text 50
txt_nl_referee:
	dc.b	'UW SCHEIDSRECHTER',0               	; 29918

; text 51
txt_nl_quit:
	dc.b	'STOPPEN',0                         	; 2992a

; text 52
txt_nl_done:
	dc.b	'KLAAR',0                           	; 29932

; text 53
txt_nl_goal:
	dc.b	'DOELPUNT! ',0                      	; 29938

; text 54
txt_nl_corner_kick:
	dc.b	'HOEKSCHOP',0                       	; 29943

; text 55
txt_nl_throw_in:
	dc.b	'INGOOI',0                          	; 2994d

; text 56
txt_nl_scorer:
	dc.b	'DOELPUNT DOOR ',0                  	; 29954

; text 57
txt_nl_joystick_2:
	dc.b	'JOYSTICK 2',0                      	; 29963

; text 58
txt_nl_joystick_1:
	dc.b	'JOYSTICK 1',0                      	; 2996e

; text 59
txt_nl_computer:
	dc.b	'COMPUTER',0                        	; 29979

; text 60
txt_nl_2_x_5_minutes:
	dc.b	'2 X 5 MINUTEN',0                   	; 29982

; text 61
txt_nl_2_x_10_minutes:
	dc.b	'2 X 10 MINUTEN',0                  	; 29990

; text 62
txt_nl_2_x_20_minutes:
	dc.b	'2 X 20 MINUTEN',0                  	; 2999f

; text 63
txt_nl_2_x_30_minutes:
	dc.b	'2 X 30 MINUTEN',0                  	; 299ae

; text 64
txt_nl_2_x_45_minutes:
	dc.b	'2 X 45 MINUTEN',0                  	; 299bd

; text 0
txt_fr_kick_off:
	dc.b	'KICK-OFF',0                        	; 299cc

; text 1
txt_fr_practice_skills:
	dc.b	'ENTRAINEMENT',0                    	; 299d5

; text 2
txt_fr_practice_penalties:
	dc.b	'ENT. AUX PENALTIS',0               	; 299e2

; text 3
txt_fr_single_game:
	dc.b	'JEU SIMPLE',0                      	; 299f4

; text 4
txt_fr_league_competition:
	dc.b	'SAISON COMPLETE',0                 	; 299ff

; text 5
txt_fr_match_length:
	dc.b	'DUREE DU MATCH',0                  	; 29a0f

; text 6
txt_fr_minutes:
	dc.b	'MINUTES',0                         	; 29a1e

; text 7
txt_fr_options:
	dc.b	'OPTIONS',0                         	; 29a26

; text 8
txt_fr_up_pitch:
	dc.b	'HAUT DU TERRAIN',0                 	; 29a2e

; text 9
txt_fr_down_pitch:
	dc.b	'BAS DU TERRAIN',0                  	; 29a3e

; text 10
txt_fr_exit:
	dc.b	'SORTIE',0                          	; 29a4d

; text 11
txt_fr_one_player:
	dc.b	'UN JOUEUR',0                       	; 29a54

; text 12
txt_fr_two_players:
	dc.b	'DEUX JOUEURS',0                    	; 29a5e

; text 13
txt_fr_team_class:
	dc.b	'NIVEAU DES EQUIPES',0              	; 29a6b

; text 14
txt_fr_international:
	dc.b	'INTERNATIONAL',0                   	; 29a7e

; text 15
txt_fr_national_league:
	dc.b	'PREMIERE DIVISION',0               	; 29a8c

; text 16
txt_fr_reserve_league:
	dc.b	'SECONDE DIVISION',0                	; 29a9e

; text 17
txt_fr_youth_league:
	dc.b	'EQUIPES JUNIORS',0                 	; 29aaf

; text 18
txt_fr_sunday_league:
	dc.b	'JOUEURS DU DIMANCHE',0             	; 29abf

; text 19
txt_fr_wins_the_toss:
	dc.b	'GANGE LE TIRAGE',0                 	; 29ad3

; text 20
txt_fr_4_2_4:
	dc.b	'4-2-4',0                           	; 29ae3

; text 21
txt_fr_select_formation:
	dc.b	'CHOISIR SA FORMATION',0            	; 29ae9

; text 22
txt_fr_foul_by:
	dc.b	'FAUTE DU ',0                       	; 29afe

; text 23
txt_fr_goal_kick:
	dc.b	'DEGAGEMENT DU GARDIEN DE BUT',0    	; 29b08

; text 24
txt_fr_injury_time:
	dc.b	'ARRETS DE JEU',0                   	; 29b25

; text 25
txt_fr_full_time:
	dc.b	'FIN DE PARTIE',0                   	; 29b33

; text 26
txt_fr_half_time:
	dc.b	'MI-TEMPS',0                        	; 29b41

; text 27
txt_fr_continue:
	dc.b	'SUITE',0                           	; 29b4a

; text 28
txt_fr_yellow_card:
	dc.b	'CARTON JAUNE! ',0                  	; 29b50

; text 29
txt_fr_red_card:
	dc.b	'CARTON ROUGE! ',0                  	; 29b5f

; text 30
txt_fr_4_3_3:
	dc.b	'4-3-3',0                           	; 29b6e

; text 31
txt_fr_penalty:
	dc.b	'PENALTY!',0                        	; 29b74

; text 32
txt_fr_the_winners:
	dc.b	'LES GAGNANTS',0                    	; 29b7d

; text 33
txt_fr_a_draw:
	dc.b	'MATCH NUL',0                       	; 29b8a

; text 34
txt_fr_select:
	dc.b	'CHOISIR',0                         	; 29b94

; text 35
txt_fr_play_again:
	dc.b	'REJOUER',0                         	; 29b9c

; text 36-41
txt_fr_4_4_2:
	dc.b	'4-4-2',0                           	; 29ba4

; text 42
txt_fr_5_3_2:
	dc.b	'5-3-2',0                           	; 29baa

; text 43
txt_fr_player:
	dc.b	'JOUEUR ',0                         	; 29bb0

; text 44
txt_fr_load_league:
	dc.b	'CHARGE CHAMPIONNAT',0              	; 29bb8

; text 45
txt_fr_save_league:
	dc.b	'SAUVE CHAMPIONNAT',0               	; 29bcb

; text 46
txt_fr_insert_data_disk:
	dc.b	'INSERER LE DISQUE DATA',0          	; 29bdd

; text 47
txt_fr_insert_program_disk:
	dc.b	'INSERER LE DISQUE DU PROGRAMME',0  	; 29bf4

; text 48
txt_fr_press_f_b_when_ready:
	dc.b	'APPUYER BOUTON QUAND PRET',0       	; 29c13

; text 49
txt_fr_enter_filename:
	dc.b	'ENTRER LE NOM DU FICHIER',0        	; 29c2d

; text 50
txt_fr_referee:
	dc.b	'VOTRE ARBITRE',0                   	; 29c46

; text 51
txt_fr_quit:
	dc.b	'SORTIE',0                          	; 29c54

; text 52
txt_fr_done:
	dc.b	'TERMINE',0                         	; 29c5b

; text 53
txt_fr_goal:
	dc.b	'BUT! ',0                           	; 29c63

; text 54
txt_fr_corner_kick:
	dc.b	'CORNER',0                          	; 29c69

; text 55
txt_fr_throw_in:
	dc.b	'TOUCHE',0                          	; 29c70

; text 56
txt_fr_scorer:
	dc.b	'BUTTEUR - ',0                      	; 29c77

; text 57
txt_fr_joystick_2:
	dc.b	'JOYSTICK 2',0                      	; 29c82

; text 58
txt_fr_joystick_1:
	dc.b	'JOYSTICK 1',0                      	; 29c8d

; text 59
txt_fr_computer:
	dc.b	'COMPUTER',0                        	; 29c98

; text 60
txt_fr_2_x_5_minutes:
	dc.b	'2 X 5 MINUTES',0                   	; 29ca1

; text 61
txt_fr_2_x_10_minutes:
	dc.b	'2 X 10 MINUTES',0                  	; 29caf

; text 62
txt_fr_2_x_20_minutes:
	dc.b	'2 X 20 MINUTES',0                  	; 29cbe

; text 63
txt_fr_2_x_30_minutes:
	dc.b	'2 X 30 MINUTES',0                  	; 29ccd

; text 64
txt_fr_2_x_45_minutes:
	dc.b	'2 X 45 MINUTES',0                  	; 29cdc

; text 0
txt_de_kick_off:
	dc.b	'KICK-OFF',0                        	; 29ceb

; text 1
txt_de_practice_skills:
	dc.b	'SPIEL TRAINING',0                  	; 29cf4

; text 2
txt_de_practice_penalties:
	dc.b	'ELFMETER TRAINING',0               	; 29d03

; text 3
txt_de_single_game:
	dc.b	'EINZELSPIEL',0                     	; 29d15

; text 4
txt_de_league_competition:
	dc.b	'LIGA MODUS',0                      	; 29d21

; text 5
txt_de_match_length:
	dc.b	'SPIELLANGE',0                      	; 29d2c

; text 6
txt_de_minutes:
	dc.b	'OPTIONEN',0                        	; 29d37

; text 7
txt_de_options:
	dc.b	'MINUTEN',0                         	; 29d40

; text 8
txt_de_up_pitch:
	dc.b	'NACH OBEN',0                       	; 29d48

; text 9
txt_de_down_pitch:
	dc.b	'NACH UNTEN',0                      	; 29d52

; text 10
txt_de_exit:
	dc.b	'ENDE',0                            	; 29d5d

; text 11
txt_de_one_player:
	dc.b	'EIN SPIELER',0                     	; 29d62

; text 12
txt_de_two_players:
	dc.b	'ZWEI SPIELER',0                    	; 29d6e

; text 13
txt_de_team_class:
	dc.b	'EINSTUFUNG',0                      	; 29d7b

; text 14
txt_de_international:
	dc.b	'INTERNATIONAL',0                   	; 29d86

; text 15
txt_de_national_league:
	dc.b	'BUNDESLIGA',0                      	; 29d94

; text 16
txt_de_reserve_league:
	dc.b	'AMATEUR',0                         	; 29d9f

; text 17
txt_de_youth_league:
	dc.b	'JUGEND',0                          	; 29da7

; text 18
txt_de_sunday_league:
	dc.b	'KREISLIGA',0                       	; 29dae

; text 19
txt_de_wins_the_toss:
	dc.b	'GEWINNT WAHL',0                    	; 29db8

; text 20
txt_de_4_2_4:
	dc.b	'4-2-4',0                           	; 29dc5

; text 21
txt_de_select_formation:
	dc.b	'WAHLE FORMATION',0                 	; 29dcb

; text 22
txt_de_foul_by:
	dc.b	'FOUL VON ',0                       	; 29ddb

; text 23
txt_de_goal_kick:
	dc.b	'TORABSTOSS',0                      	; 29de5

; text 24
txt_de_injury_time:
	dc.b	'NACHSPIELZEIT',0                   	; 29df0

; text 25
txt_de_full_time:
	dc.b	'SPIELENDE',0                       	; 29dfe

; text 26
txt_de_half_time:
	dc.b	'HALBZEIT',0                        	; 29e08

; text 27
txt_de_continue:
	dc.b	'WEITER',0                          	; 29e11

; text 28
txt_de_yellow_card:
	dc.b	'GELBE KARTE! ',0                   	; 29e18

; text 29
txt_de_red_card:
	dc.b	'ROTE KARTE! ',0                    	; 29e26

; text 30
txt_de_4_3_3:
	dc.b	'4-3-3',0                           	; 29e33

; text 31
txt_de_penalty:
	dc.b	'ELFMETER!',0                       	; 29e39

; text 32
txt_de_the_winners:
	dc.b	'GEWINNER',0                        	; 29e43

; text 33
txt_de_a_draw:
	dc.b	'UNENTSCHIEDEN',0                   	; 29e4c

; text 34
txt_de_select:
	dc.b	'WAHLE',0                           	; 29e5a

; text 35
txt_de_play_again:
	dc.b	'NEUS SPIEL',0                      	; 29e60

; text 36-41
txt_de_4_4_2:
	dc.b	'4-4-2',0                           	; 29e6b

; text 42
txt_de_5_3_2:
	dc.b	'5-3-2',0                           	; 29e71

; text 43
txt_de_player:
	dc.b	'SPIELER ',0                        	; 29e77

; text 44
txt_de_load_league:
	dc.b	'LADA LIGA',0                       	; 29e80

; text 45
txt_de_save_league:
	dc.b	'LIGASPIEL SPEICHERN',0             	; 29e8a

; text 46
txt_de_insert_data_disk:
	dc.b	'DATEI DISKETTE EILEGEN',0          	; 29e9e

; text 47
txt_de_insert_program_disk:
	dc.b	'PROGRAM DISKETTE EINLEGEN',0       	; 29eb5

; text 48
txt_de_press_f_b_when_ready:
	dc.b	'WENN SPIELBEREIT TASTE/FEUERKNOP DRUKEN',0	; 29ecf

; text 49
txt_de_enter_filename:
	dc.b	'NAME DER DATEI',0                  	; 29ef7

; text 50
txt_de_referee:
	dc.b	'SCHIEDSRICHTER',0                  	; 29f06

; text 51
txt_de_quit:
	dc.b	'ENDE',0                            	; 29f15

; text 52
txt_de_done:
	dc.b	'ENDE',0                            	; 29f1a

; text 53
txt_de_goal:
	dc.b	'TOR! - ',0                         	; 29f1f

; text 54
txt_de_corner_kick:
	dc.b	'ECKBALL',0                         	; 29f27

; text 55
txt_de_throw_in:
	dc.b	'EINWURF',0                         	; 29f2f

; text 56
txt_de_scorer:
	dc.b	'TORSCHUTZE- ',0                    	; 29f37

; text 57
txt_de_joystick_2:
	dc.b	'JOYSTICK 2',0                      	; 29f44

; text 58
txt_de_joystick_1:
	dc.b	'JOYSTICK 1',0                      	; 29f4f

; text 59
txt_de_computer:
	dc.b	'COMPUTER',0                        	; 29f5a

; text 60
txt_de_2_x_5_minutes:
	dc.b	'2 X 5 MINUTEN',0                   	; 29f63

; text 61
txt_de_2_x_10_minutes:
	dc.b	'2 X 10 MINUTEN',0                  	; 29f71

; text 62
txt_de_2_x_20_minutes:
	dc.b	'2 X 20 MINUTEN',0                  	; 29f80

; text 63
txt_de_2_x_30_minutes:
	dc.b	'2 X 30 MINUTEN',0                  	; 29f8f

; text 64
txt_de_2_x_45_minutes:
	dc.b	'2 X 45 MINUTEN',0                  	; 29f9e

; text 0
txt_it_kick_off:
	dc.b	'KICK-OFF',0                        	; 29fad

; text 1
txt_it_practice_skills:
	dc.b	$50                                 	; 29fb6
	dc.b	$52                                 	; 29fb7
	dc.b	$4f                                 	; 29fb8
	dc.b	$56                                 	; 29fb9
	dc.b	$41                                 	; 29fba
	dc.b	$20                                 	; 29fbb
	dc.b	$41                                 	; 29fbc
	dc.b	$42                                 	; 29fbd
	dc.b	$49                                 	; 29fbe
	dc.b	$4c                                 	; 29fbf
	dc.b	$49,$54,$41,$27,$00                 	; 29fc0

; text 2
txt_it_practice_penalties:
	dc.b	'PROVA RIGORI',0                    	; 29fc5

; text 3
txt_it_single_game:
	dc.b	'GIOCO SINGOLO',0                   	; 29fd2

; text 4
txt_it_league_competition:
	dc.b	'TORNEO COMPETIZIONE',0             	; 29fe0

; text 5
txt_it_match_length:
	dc.b	'DURATA PARTITA',0                  	; 29ff4

; text 6
txt_it_minutes:
	dc.b	'MINUTI',0                          	; 2a003

; text 7
txt_it_options:
	dc.b	'OPZIONI',0                         	; 2a00a

; text 8
txt_it_up_pitch:
	dc.b	$56                                 	; 2a012
	dc.b	$45                                 	; 2a013
	dc.b	$52                                 	; 2a014
	dc.b	$53                                 	; 2a015
	dc.b	$4f                                 	; 2a016
	dc.b	$20                                 	; 2a017
	dc.b	$4c                                 	; 2a018
	dc.b	$27                                 	; 2a019
	dc.b	'ALTO',0                            	; 2a01a

; text 9
txt_it_down_pitch:
	dc.b	'VERSO IL BASSO',0                  	; 2a01f

; text 10
txt_it_exit:
	dc.b	'ESCI',0                            	; 2a02e

; text 11
txt_it_one_player:
	dc.b	'UN GIOCATORE',0                    	; 2a033

; text 12
txt_it_two_players:
	dc.b	'DUE GIOCATORI',0                   	; 2a040

; text 13
txt_it_team_class:
	dc.b	'CLASSE SQUADRA',0                  	; 2a04e

; text 14
txt_it_international:
	dc.b	'NAZIONALE',0                       	; 2a05d

; text 15
txt_it_national_league:
	dc.b	'SERIE A',0                         	; 2a067

; text 16
txt_it_reserve_league:
	dc.b	'SERIE B',0                         	; 2a06f

; text 17
txt_it_youth_league:
	dc.b	'SERIE C',0                         	; 2a077

; text 18
txt_it_sunday_league:
	dc.b	'INTERREGIONALE',0                  	; 2a07f

; text 19
txt_it_wins_the_toss:
	dc.b	'VINCE LA SCELTA',0                 	; 2a08e

; text 20
txt_it_4_2_4:
	dc.b	'4-2-4',0                           	; 2a09e

; text 21
txt_it_select_formation:
	dc.b	'SCELTA FORMATIONE',0               	; 2a0a4

; text 22
txt_it_foul_by:
	dc.b	'FALLO DEL ',0                      	; 2a0b6

; text 23
txt_it_goal_kick:
	dc.b	'RIMESSA DAL FONDO',0               	; 2a0c1

; text 24
txt_it_injury_time:
	dc.b	'TEMPO DI RECUPERO',0               	; 2a0d3

; text 25
txt_it_full_time:
	dc.b	'FINE DE LA PARTITA',0              	; 2a0e5

; text 26
txt_it_half_time:
	dc.b	'FINE DEL PRIMO TEMPO',0            	; 2a0f8

; text 27
txt_it_continue:
	dc.b	'CONTINUA',0                        	; 2a10d

; text 28
txt_it_yellow_card:
	dc.b	'CARTELLINO GAILLO!',0              	; 2a116

; text 29
txt_it_red_card:
	dc.b	'CARTELLINO ROSSO!',0               	; 2a129

; text 30
txt_it_4_3_3:
	dc.b	'4-3-3',0                           	; 2a13b

; text 31
txt_it_penalty:
	dc.b	'RIGORE',0                          	; 2a141

; text 32
txt_it_the_winners:
	dc.b	'VINCITORE',0                       	; 2a148

; text 33
txt_it_a_draw:
	dc.b	'UN PAREGGIO',0                     	; 2a152

; text 34
txt_it_select:
	dc.b	'SCEGLI',0                          	; 2a15e

; text 35
txt_it_play_again:
	dc.b	'GIOCA ANCORA',0                    	; 2a165

; text 36-41
txt_it_4_4_2:
	dc.b	'4-4-2',0                           	; 2a172

; text 42
txt_it_5_3_2:
	dc.b	'5-3-2',0                           	; 2a178

; text 43
txt_it_player:
	dc.b	'GIOCATORE ',0                      	; 2a17e

; text 44
txt_it_load_league:
	dc.b	'LEGGI TORNEO',0                    	; 2a189

; text 45
txt_it_save_league:
	dc.b	'SALVA TORNEO',0                    	; 2a196

; text 46
txt_it_insert_data_disk:
	dc.b	'PREGO INSERIRE DISCO DATI',0       	; 2a1a3

; text 47
txt_it_insert_program_disk:
	dc.b	'PREGO INSERIRE DSICO PROGRAMMA',0  	; 2a1bd

; text 48
txt_it_press_f_b_when_ready:
	dc.b	'PREMERE TASTO FOUCO QUANDO PRONTO',0	; 2a1dc

; text 49
txt_it_enter_filename:
	dc.b	'INSERIRE NOME',0                   	; 2a1fe

; text 50
txt_it_referee:
	dc.b	'ARBITRO',0                         	; 2a20c

; text 51
txt_it_quit:
	dc.b	'FINE',0                            	; 2a214

; text 52
txt_it_done:
	dc.b	'FINITO',0                          	; 2a219

; text 53
txt_it_goal:
	dc.b	'GOAL! ',0                          	; 2a220

; text 54
txt_it_corner_kick:
	dc.b	$43                                 	; 2a227
	dc.b	$41                                 	; 2a228
	dc.b	$4c                                 	; 2a229
	dc.b	$43                                 	; 2a22a
	dc.b	$49                                 	; 2a22b
	dc.b	$4f                                 	; 2a22c
	dc.b	$20                                 	; 2a22d
	dc.b	$44                                 	; 2a22e
	dc.b	$27                                 	; 2a22f
	dc.b	'ANGALO',0                          	; 2a230

; text 55
txt_it_throw_in:
	dc.b	'RIMESSA LATERALE',0                	; 2a237

; text 56
txt_it_scorer:
	dc.b	'MARCATORE - ',0                    	; 2a248

; text 57
txt_it_joystick_2:
	dc.b	'JOYSTICK 2',0                      	; 2a255

; text 58
txt_it_joystick_1:
	dc.b	'JOYSTICK 1',0                      	; 2a260

; text 59
txt_it_computer:
	dc.b	'COMPUTER',0                        	; 2a26b

; text 60
txt_it_2_x_5_minutes:
	dc.b	'2 X 5 MINUTI',0                    	; 2a274

; text 61
txt_it_2_x_10_minutes:
	dc.b	'2 X 10 MINUTI',0                   	; 2a281

; text 62
txt_it_2_x_20_minutes:
	dc.b	'2 X 20 MINUTI',0                   	; 2a28f

; text 63
txt_it_2_x_30_minutes:
	dc.b	'2 X 30 MINUTI',0                   	; 2a29d

; text 64
txt_it_2_x_45_minutes:
	dc.b	$32,$20,$58,$20,$34                 	; 2a2ab
