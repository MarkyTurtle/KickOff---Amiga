; text.s - the five languages

; five languages x 65 string pointers, after five table pointers
text_tables:
	dc.l	texts_english
	dc.l	texts_spanish
	dc.l	texts_french
	dc.l	texts_german
	dc.l	texts_italian

; 98 texts, numbered from 0
texts_english:
	dc.l	txt_en_kick_off
	dc.l	txt_en_practice_skills
	dc.l	txt_en_practice_penalties
	dc.l	txt_en_single_game
	dc.l	txt_en_league_competition
	dc.l	txt_en_match_length
	dc.l	txt_en_minutes
	dc.l	txt_en_options
	dc.l	txt_en_up_pitch
	dc.l	txt_en_down_pitch
	dc.l	txt_en_exit
	dc.l	txt_en_one_player
	dc.l	txt_en_two_players
	dc.l	txt_en_team_class
	dc.l	txt_en_international
	dc.l	txt_en_national_league
	dc.l	txt_en_reserve_league
	dc.l	txt_en_youth_league
	dc.l	txt_en_sunday_league
	dc.l	txt_en_wins_the_toss
	dc.l	txt_en_4_2_4
	dc.l	txt_en_select_formation
	dc.l	txt_en_foul_by
	dc.l	txt_en_goal_kick
	dc.l	txt_en_injury_time
	dc.l	txt_en_full_time
	dc.l	txt_en_half_time
	dc.l	txt_en_continue
	dc.l	txt_en_yellow_card
	dc.l	txt_en_red_card
	dc.l	txt_en_4_3_3
	dc.l	txt_en_penalty
	dc.l	txt_en_the_winners
	dc.l	txt_en_a_draw
	dc.l	txt_en_select
	dc.l	txt_en_play_again
	dc.l	txt_en_english
	dc.l	txt_en_espana
	dc.l	txt_en_francais
	dc.l	txt_en_deutsch
	dc.l	txt_en_italiano
	dc.l	txt_en_4_4_2
	dc.l	txt_en_5_3_2
	dc.l	txt_en_player
	dc.l	txt_en_load_league
	dc.l	txt_en_save_league
	dc.l	txt_en_insert_data_disk
	dc.l	txt_en_insert_program_disk
	dc.l	txt_en_press_f_b_when_ready
	dc.l	txt_en_enter_filename
	dc.l	txt_en_referee
	dc.l	txt_en_quit
	dc.l	txt_en_done
	dc.l	txt_en_goal
	dc.l	txt_en_corner_kick
	dc.l	txt_en_throw_in
	dc.l	txt_en_scorer
	dc.l	txt_en_joystick_2
	dc.l	txt_en_joystick_1
	dc.l	txt_en_computer
	dc.l	txt_en_2_x_5_minutes
	dc.l	txt_en_2_x_10_minutes
	dc.l	txt_en_2_x_20_minutes
	dc.l	txt_en_2_x_30_minutes
	dc.l	txt_en_2_x_45_minutes
	dc.l	txt_en_conditions
	dc.l	txt_en_wind
	dc.l	txt_en_u
	dc.l	txt_en_d
	dc.l	txt_en_l
	dc.l	txt_en_r
	dc.l	txt_en_normal
	dc.l	txt_en_artificial
	dc.l	txt_en_hard
	dc.l	txt_en_wet
	dc.l	txt_en_soggy
	dc.l	txt_en_random
	dc.l	txt_en_options_2
	dc.l	txt_en_wind_control
	dc.l	txt_en_ball_control
	dc.l	txt_en_league_level
	dc.l	txt_en_shot_power
	dc.l	txt_en_after_touch
	dc.l	txt_en_both
	dc.l	txt_en_off
	dc.l	txt_en_light
	dc.l	txt_en_medium
	dc.l	txt_en_strong
	dc.l	txt_en_crazy
	dc.l	txt_en_pitch_type
	dc.l	txt_en_normal_2
	dc.l	txt_en_wind_m_s
	dc.l	txt_en_blitz
	dc.l	txt_en_lockout
	dc.l	txt_en_falcon
	dc.l	txt_en_criscros
	dc.l	txt_en_insert
	dc.l	txt_en_extra_time
	dc.l	txt_en_features
	dc.l	txt_en_player_change_off
	dc.l	txt_en_player_change_on
	dc.l	txt_en_pitch_colours_off
	dc.l	txt_en_pitch_colours_on

; 36-40, the names of the languages, point at text 41: the language menu only ever appears in English
texts_spanish:
	dc.l	txt_es_kick_off
	dc.l	txt_es_practice_skills
	dc.l	txt_es_practice_penalties
	dc.l	txt_es_single_game
	dc.l	txt_es_league_competition
	dc.l	txt_es_match_length
	dc.l	txt_es_minutes
	dc.l	txt_es_options
	dc.l	txt_es_up_pitch
	dc.l	txt_es_down_pitch
	dc.l	txt_es_exit
	dc.l	txt_es_one_player
	dc.l	txt_es_two_players
	dc.l	txt_es_team_class
	dc.l	txt_es_international
	dc.l	txt_es_national_league
	dc.l	txt_es_reserve_league
	dc.l	txt_es_youth_league
	dc.l	txt_es_sunday_league
	dc.l	txt_es_wins_the_toss
	dc.l	txt_es_4_2_4
	dc.l	txt_es_select_formation
	dc.l	txt_es_foul_by
	dc.l	txt_es_goal_kick
	dc.l	txt_es_injury_time
	dc.l	txt_es_full_time
	dc.l	txt_es_half_time
	dc.l	txt_es_continue
	dc.l	txt_es_yellow_card
	dc.l	txt_es_red_card
	dc.l	txt_es_4_3_3
	dc.l	txt_es_penalty
	dc.l	txt_es_the_winners
	dc.l	txt_es_a_draw
	dc.l	txt_es_select
	dc.l	txt_es_play_again
	dc.l	txt_es_english
	dc.l	txt_es_english
	dc.l	txt_es_english
	dc.l	txt_es_english
	dc.l	txt_es_english
	dc.l	txt_es_english
	dc.l	txt_es_5_3_2
	dc.l	txt_es_player
	dc.l	txt_es_load_league
	dc.l	txt_es_save_league
	dc.l	txt_es_insert_data_disk
	dc.l	txt_es_insert_program_disk
	dc.l	txt_es_press_f_b_when_ready
	dc.l	txt_es_enter_filename
	dc.l	txt_es_referee
	dc.l	txt_es_quit
	dc.l	txt_es_done
	dc.l	txt_es_goal
	dc.l	txt_es_corner_kick
	dc.l	txt_es_throw_in
	dc.l	txt_es_scorer
	dc.l	txt_es_joystick_2
	dc.l	txt_es_joystick_1
	dc.l	txt_es_computer
	dc.l	txt_es_2_x_5_minutes
	dc.l	txt_es_2_x_10_minutes
	dc.l	txt_es_2_x_20_minutes
	dc.l	txt_es_2_x_30_minutes
	dc.l	txt_es_2_x_45_minutes
	dc.l	txt_es_conditions
	dc.l	txt_es_wind
	dc.l	txt_es_u
	dc.l	txt_es_d
	dc.l	txt_es_l
	dc.l	txt_es_r
	dc.l	txt_es_normal
	dc.l	txt_es_artificial
	dc.l	txt_es_hard
	dc.l	txt_es_wet
	dc.l	txt_es_soggy
	dc.l	txt_es_random
	dc.l	txt_es_options_2
	dc.l	txt_es_wind_control
	dc.l	txt_es_ball_control
	dc.l	txt_es_league_level
	dc.l	txt_es_shot_power
	dc.l	txt_es_after_touch
	dc.l	txt_es_both
	dc.l	txt_es_off
	dc.l	txt_es_light
	dc.l	txt_es_medium
	dc.l	txt_es_strong
	dc.l	txt_es_crazy
	dc.l	txt_es_pitch_type
	dc.l	txt_es_normal_2
	dc.l	txt_es_wind_m_s
	dc.l	txt_es_blitz
	dc.l	txt_es_lockout
	dc.l	txt_es_falcon
	dc.l	txt_es_criscros
	dc.l	txt_es_insert
	dc.l	txt_es_extra_time
	dc.l	txt_es_features
	dc.l	txt_es_player_change_off
	dc.l	txt_es_player_change_on
	dc.l	txt_es_pitch_colours_off
	dc.l	txt_es_pitch_colours_on

; As texts_spanish
texts_french:
	dc.l	txt_fr_kick_off
	dc.l	txt_fr_practice_skills
	dc.l	txt_fr_practice_penalties
	dc.l	txt_fr_single_game
	dc.l	txt_fr_league_competition
	dc.l	txt_fr_match_length
	dc.l	txt_fr_minutes
	dc.l	txt_fr_options
	dc.l	txt_fr_up_pitch
	dc.l	txt_fr_down_pitch
	dc.l	txt_fr_exit
	dc.l	txt_fr_one_player
	dc.l	txt_fr_two_players
	dc.l	txt_fr_team_class
	dc.l	txt_fr_international
	dc.l	txt_fr_national_league
	dc.l	txt_fr_reserve_league
	dc.l	txt_fr_youth_league
	dc.l	txt_fr_sunday_league
	dc.l	txt_fr_wins_the_toss
	dc.l	txt_fr_4_2_4
	dc.l	txt_fr_select_formation
	dc.l	txt_fr_foul_by
	dc.l	txt_fr_goal_kick
	dc.l	txt_fr_injury_time
	dc.l	txt_fr_full_time
	dc.l	txt_fr_half_time
	dc.l	txt_fr_continue
	dc.l	txt_fr_yellow_card
	dc.l	txt_fr_red_card
	dc.l	txt_fr_4_3_3
	dc.l	txt_fr_penalty
	dc.l	txt_fr_the_winners
	dc.l	txt_fr_a_draw
	dc.l	txt_fr_select
	dc.l	txt_fr_play_again
	dc.l	txt_fr_english
	dc.l	txt_fr_english
	dc.l	txt_fr_english
	dc.l	txt_fr_english
	dc.l	txt_fr_english
	dc.l	txt_fr_english
	dc.l	txt_fr_5_3_2
	dc.l	txt_fr_player
	dc.l	txt_fr_load_league
	dc.l	txt_fr_save_league
	dc.l	txt_fr_insert_data_disk
	dc.l	txt_fr_insert_program_disk
	dc.l	txt_fr_press_f_b_when_ready
	dc.l	txt_fr_enter_filename
	dc.l	txt_fr_referee
	dc.l	txt_fr_quit
	dc.l	txt_fr_done
	dc.l	txt_fr_goal
	dc.l	txt_fr_corner_kick
	dc.l	txt_fr_throw_in
	dc.l	txt_fr_scorer
	dc.l	txt_fr_joystick_2
	dc.l	txt_fr_joystick_1
	dc.l	txt_fr_computer
	dc.l	txt_fr_2_x_5_minutes
	dc.l	txt_fr_2_x_10_minutes
	dc.l	txt_fr_2_x_20_minutes
	dc.l	txt_fr_2_x_30_minutes
	dc.l	txt_fr_2_x_45_minutes
	dc.l	txt_fr_conditions
	dc.l	txt_fr_wind
	dc.l	txt_fr_u
	dc.l	txt_fr_d
	dc.l	txt_fr_l
	dc.l	txt_fr_r
	dc.l	txt_fr_normal
	dc.l	txt_fr_artificial
	dc.l	txt_fr_hard
	dc.l	txt_fr_wet
	dc.l	txt_fr_soggy
	dc.l	txt_fr_random
	dc.l	txt_fr_options_2
	dc.l	txt_fr_wind_control
	dc.l	txt_fr_ball_control
	dc.l	txt_fr_league_level
	dc.l	txt_fr_shot_power
	dc.l	txt_fr_after_touch
	dc.l	txt_fr_both
	dc.l	txt_fr_off
	dc.l	txt_fr_light
	dc.l	txt_fr_medium
	dc.l	txt_fr_strong
	dc.l	txt_fr_crazy
	dc.l	txt_fr_pitch_type
	dc.l	txt_fr_normal_2
	dc.l	txt_fr_wind_m_s
	dc.l	txt_fr_blitz
	dc.l	txt_fr_lockout
	dc.l	txt_fr_falcon
	dc.l	txt_fr_criscros
	dc.l	txt_fr_insert
	dc.l	txt_fr_extra_time
	dc.l	txt_fr_features
	dc.l	txt_fr_player_change_off
	dc.l	txt_fr_player_change_on
	dc.l	txt_fr_pitch_colours_off
	dc.l	txt_fr_pitch_colours_on

; As texts_spanish
texts_german:
	dc.l	txt_de_kick_off
	dc.l	txt_de_practice_skills
	dc.l	txt_de_practice_penalties
	dc.l	txt_de_single_game
	dc.l	txt_de_league_competition
	dc.l	txt_de_match_length
	dc.l	txt_de_minutes
	dc.l	txt_de_options
	dc.l	txt_de_up_pitch
	dc.l	txt_de_down_pitch
	dc.l	txt_de_exit
	dc.l	txt_de_one_player
	dc.l	txt_de_two_players
	dc.l	txt_de_team_class
	dc.l	txt_de_international
	dc.l	txt_de_national_league
	dc.l	txt_de_reserve_league
	dc.l	txt_de_youth_league
	dc.l	txt_de_sunday_league
	dc.l	txt_de_wins_the_toss
	dc.l	txt_de_4_2_4
	dc.l	txt_de_select_formation
	dc.l	txt_de_foul_by
	dc.l	txt_de_goal_kick
	dc.l	txt_de_injury_time
	dc.l	txt_de_full_time
	dc.l	txt_de_half_time
	dc.l	txt_de_continue
	dc.l	txt_de_yellow_card
	dc.l	txt_de_red_card
	dc.l	txt_de_4_3_3
	dc.l	txt_de_penalty
	dc.l	txt_de_the_winners
	dc.l	txt_de_a_draw
	dc.l	txt_de_select
	dc.l	txt_de_play_again
	dc.l	txt_de_english
	dc.l	txt_de_english
	dc.l	txt_de_english
	dc.l	txt_de_english
	dc.l	txt_de_english
	dc.l	txt_de_english
	dc.l	txt_de_5_3_2
	dc.l	txt_de_player
	dc.l	txt_de_load_league
	dc.l	txt_de_save_league
	dc.l	txt_de_insert_data_disk
	dc.l	txt_de_insert_program_disk
	dc.l	txt_de_press_f_b_when_ready
	dc.l	txt_de_enter_filename
	dc.l	txt_de_referee
	dc.l	txt_de_quit
	dc.l	txt_de_done
	dc.l	txt_de_goal
	dc.l	txt_de_corner_kick
	dc.l	txt_de_throw_in
	dc.l	txt_de_scorer
	dc.l	txt_de_joystick_2
	dc.l	txt_de_joystick_1
	dc.l	txt_de_computer
	dc.l	txt_de_2_x_5_minutes
	dc.l	txt_de_2_x_10_minutes
	dc.l	txt_de_2_x_20_minutes
	dc.l	txt_de_2_x_30_minutes
	dc.l	txt_de_2_x_45_minutes
	dc.l	txt_de_conditions
	dc.l	txt_de_wind
	dc.l	txt_de_u
	dc.l	txt_de_d
	dc.l	txt_de_l
	dc.l	txt_de_r
	dc.l	txt_de_normal
	dc.l	txt_de_artificial
	dc.l	txt_de_hard
	dc.l	txt_de_wet
	dc.l	txt_de_soggy
	dc.l	txt_de_random
	dc.l	txt_de_options_2
	dc.l	txt_de_wind_control
	dc.l	txt_de_ball_control
	dc.l	txt_de_league_level
	dc.l	txt_de_shot_power
	dc.l	txt_de_after_touch
	dc.l	txt_de_both
	dc.l	txt_de_off
	dc.l	txt_de_light
	dc.l	txt_de_medium
	dc.l	txt_de_strong
	dc.l	txt_de_crazy
	dc.l	txt_de_pitch_type
	dc.l	txt_de_normal_2
	dc.l	txt_de_wind_m_s
	dc.l	txt_de_blitz
	dc.l	txt_de_lockout
	dc.l	txt_de_falcon
	dc.l	txt_de_criscros
	dc.l	txt_de_insert
	dc.l	txt_de_extra_time
	dc.l	txt_de_features
	dc.l	txt_de_player_change_off
	dc.l	txt_de_player_change_on
	dc.l	txt_de_pitch_colours_off
	dc.l	txt_de_pitch_colours_on

; As texts_spanish
texts_italian:
	dc.l	txt_it_kick_off
	dc.l	txt_it_practice_skills
	dc.l	txt_it_practice_penalties
	dc.l	txt_it_single_game
	dc.l	txt_it_league_competition
	dc.l	txt_it_match_length
	dc.l	txt_it_minutes
	dc.l	txt_it_options
	dc.l	txt_it_up_pitch
	dc.l	txt_it_down_pitch
	dc.l	txt_it_exit
	dc.l	txt_it_one_player
	dc.l	txt_it_two_players
	dc.l	txt_it_team_class
	dc.l	txt_it_international
	dc.l	txt_it_national_league
	dc.l	txt_it_reserve_league
	dc.l	txt_it_youth_league
	dc.l	txt_it_sunday_league
	dc.l	txt_it_wins_the_toss
	dc.l	txt_it_4_2_4
	dc.l	txt_it_select_formation
	dc.l	txt_it_foul_by
	dc.l	txt_it_goal_kick
	dc.l	txt_it_injury_time
	dc.l	txt_it_full_time
	dc.l	txt_it_half_time
	dc.l	txt_it_continue
	dc.l	txt_it_yellow_card
	dc.l	txt_it_red_card
	dc.l	txt_it_4_3_3
	dc.l	txt_it_penalty
	dc.l	txt_it_the_winners
	dc.l	txt_it_a_draw
	dc.l	txt_it_select
	dc.l	txt_it_play_again
	dc.l	txt_it_english
	dc.l	txt_it_english
	dc.l	txt_it_english
	dc.l	txt_it_english
	dc.l	txt_it_english
	dc.l	txt_it_english
	dc.l	txt_it_5_3_2
	dc.l	txt_it_player
	dc.l	txt_it_load_league
	dc.l	txt_it_save_league
	dc.l	txt_it_insert_data_disk
	dc.l	txt_it_insert_program_disk
	dc.l	txt_it_press_f_b_when_ready
	dc.l	txt_it_enter_filename
	dc.l	txt_it_referee
	dc.l	txt_it_quit
	dc.l	txt_it_done
	dc.l	txt_it_goal
	dc.l	txt_it_corner_kick
	dc.l	txt_it_throw_in
	dc.l	txt_it_scorer
	dc.l	txt_it_joystick_2
	dc.l	txt_it_joystick_1
	dc.l	txt_it_computer
	dc.l	txt_it_2_x_5_minutes
	dc.l	txt_it_2_x_10_minutes
	dc.l	txt_it_2_x_20_minutes
	dc.l	txt_it_2_x_30_minutes
	dc.l	txt_it_2_x_45_minutes
	dc.l	txt_it_conditions
	dc.l	txt_it_wind
	dc.l	txt_it_u
	dc.l	txt_it_d
	dc.l	txt_it_l
	dc.l	txt_it_r
	dc.l	txt_it_normal
	dc.l	txt_it_artificial
	dc.l	txt_it_hard
	dc.l	txt_it_wet
	dc.l	txt_it_soggy
	dc.l	txt_it_random
	dc.l	txt_it_extra_time_disk
	dc.l	txt_it_wind_control
	dc.l	txt_it_ball_control
	dc.l	txt_it_league_level
	dc.l	txt_it_shot_power
	dc.l	txt_it_after_touch
	dc.l	txt_it_both
	dc.l	txt_it_off
	dc.l	txt_it_light
	dc.l	txt_it_medium
	dc.l	txt_it_strong
	dc.l	txt_it_crazy
	dc.l	txt_it_pitch_type
	dc.l	txt_it_unused
	dc.l	txt_it_wind_m_s
	dc.l	txt_it_blitz
	dc.l	txt_it_lockout
	dc.l	txt_it_falcon
	dc.l	txt_it_criscros
	dc.l	txt_it_insert
	dc.l	txt_it_extra_time
	dc.l	txt_it_features
	dc.l	txt_it_player_change_off
	dc.l	txt_it_player_change_on
	dc.l	txt_it_pitch_colours_off
	dc.l	txt_it_pitch_colours_on

; text 0
txt_en_kick_off:
	dc.b	'KICK-OFF',0

; text 1
txt_en_practice_skills:
	dc.b	'PRACTICE SKILLS',0

; text 2
txt_en_practice_penalties:
	dc.b	'PRACTICE PENALTIES',0

; text 3
txt_en_single_game:
	dc.b	'SINGLE GAME',0

; text 4
txt_en_league_competition:
	dc.b	'LEAGUE COMPETITION',0

; text 5
txt_en_match_length:
	dc.b	'MATCH LENGTH',0

; text 6
txt_en_minutes:
	dc.b	'MINUTES',0

; text 7
txt_en_options:
	dc.b	'OPTIONS',0

; text 8
txt_en_up_pitch:
	dc.b	'UP PITCH',0

; text 9
txt_en_down_pitch:
	dc.b	'DOWN PITCH',0

; text 10
txt_en_exit:
	dc.b	'EXIT',0

; text 11
txt_en_one_player:
	dc.b	'ONE PLAYER',0

; text 12
txt_en_two_players:
	dc.b	'TWO PLAYERS',0

; text 13
txt_en_team_class:
	dc.b	'TEAM CLASS:',0

; text 14
txt_en_international:
	dc.b	'INTERNATIONAL',0

; text 15
txt_en_national_league:
	dc.b	'NATIONAL LEAGUE',0

; text 16
txt_en_reserve_league:
	dc.b	'RESERVE LEAGUE',0

; text 17
txt_en_youth_league:
	dc.b	'YOUTH LEAGUE',0

; text 18
txt_en_sunday_league:
	dc.b	'SUNDAY LEAGUE',0

; text 19
txt_en_wins_the_toss:
	dc.b	'WINS THE TOSS',0

; text 20
txt_en_4_2_4:
	dc.b	'4-2-4',0

; text 21
txt_en_select_formation:
	dc.b	'SELECT FORMATION',0

; text 22
txt_en_foul_by:
	dc.b	'FOUL BY ',0

; text 23
txt_en_goal_kick:
	dc.b	'GOAL KICK',0

; text 24
txt_en_injury_time:
	dc.b	'INJURY TIME',0

; text 25
txt_en_full_time:
	dc.b	'FULL TIME',0

; text 26
txt_en_half_time:
	dc.b	'HALF TIME',0

; text 27
txt_en_continue:
	dc.b	'CONTINUE',0

; text 28
txt_en_yellow_card:
	dc.b	'YELLOW CARD! ',0

; text 29
txt_en_red_card:
	dc.b	'RED CARD! ',0

; text 30
txt_en_4_3_3:
	dc.b	'4-3-3',0

; text 31
txt_en_penalty:
	dc.b	'PENALTY!',0

; text 32
txt_en_the_winners:
	dc.b	'THE WINNERS',0

; text 33
txt_en_a_draw:
	dc.b	'A DRAW',0

; text 34
txt_en_select:
	dc.b	'SELECT:',0

; text 35
txt_en_play_again:
	dc.b	'PLAY AGAIN',0

; text 36
txt_en_english:
	dc.b	'ENGLISH',0

; text 37
txt_en_espana:
	dc.b	'ESPANA',0

; text 38
txt_en_francais:
	dc.b	'FRANCAIS',0

; text 39
txt_en_deutsch:
	dc.b	'DEUTSCH',0

; text 40
txt_en_italiano:
	dc.b	'ITALIANO',0

; text 41
txt_en_4_4_2:
	dc.b	'4-4-2',0

; text 42
txt_en_5_3_2:
	dc.b	'5-3-2',0

; text 43
txt_en_player:
	dc.b	'PLAYER ',0

; text 44
txt_en_load_league:
	dc.b	'LOAD LEAGUE',0

; text 45
txt_en_save_league:
	dc.b	'SAVE LEAGUE',0

; text 46
txt_en_insert_data_disk:
	dc.b	'INSERT DATA DISK',0

; text 47
txt_en_insert_program_disk:
	dc.b	'INSERT PROGRAM DISK',0

; text 48
txt_en_press_f_b_when_ready:
	dc.b	'PRESS F.B. WHEN READY',0

; text 49
txt_en_enter_filename:
	dc.b	'ENTER FILENAME:',0

; text 50
txt_en_referee:
	dc.b	'REFEREE:',0

; text 51
txt_en_quit:
	dc.b	'QUIT',0

; text 52
txt_en_done:
	dc.b	'DONE',0

; text 53
txt_en_goal:
	dc.b	'GOAL! - ',0

; text 54
txt_en_corner_kick:
	dc.b	'CORNER KICK',0

; text 55
txt_en_throw_in:
	dc.b	'THROW IN',0

; text 56
txt_en_scorer:
	dc.b	'SCORER - ',0

; text 57
txt_en_joystick_2:
	dc.b	'JOYSTICK 2',0

; text 58
txt_en_joystick_1:
	dc.b	'JOYSTICK 1',0

; text 59
txt_en_computer:
	dc.b	'COMPUTER',0

; text 60
txt_en_2_x_5_minutes:
	dc.b	'2 X 5 MINUTES',0

; text 61
txt_en_2_x_10_minutes:
	dc.b	'2 X 10 MINUTES',0

; text 62
txt_en_2_x_20_minutes:
	dc.b	'2 X 20 MINUTES',0

; text 63
txt_en_2_x_30_minutes:
	dc.b	'2 X 30 MINUTES',0

; text 64
txt_en_2_x_45_minutes:
	dc.b	'2 X 45 MINUTES',0

; text 65
txt_en_conditions:
	dc.b	'CONDITIONS',0

; text 66
txt_en_wind:
	dc.b	'WIND',0

; text 67
txt_en_u:
	dc.b	'     u',0

; text 68
txt_en_d:
	dc.b	'     d',0

; text 69
txt_en_l:
	dc.b	'     l',0

; text 70
txt_en_r:
	dc.b	'     r',0

; text 71
txt_en_normal:
	dc.b	'NORMAL',0

; text 72
txt_en_artificial:
	dc.b	'ARTIFICIAL',0

; text 73
txt_en_hard:
	dc.b	'HARD',0

; text 74
txt_en_wet:
	dc.w	$5745,$5400

; text 75
txt_en_soggy:
	dc.b	'SOGGY',0

; text 76
txt_en_random:
	dc.b	'RANDOM',0

; text 77
txt_en_options_2:
	dc.b	'OPTIONS',0

; text 78
txt_en_wind_control:
	dc.b	'WIND CONTROL',0

; text 79
txt_en_ball_control:
	dc.b	'BALL CONTROL',0

; text 80
txt_en_league_level:
	dc.b	'LEAGUE LEVEL',0

; text 81
txt_en_shot_power:
	dc.b	'SHOT POWER',0

; text 82
txt_en_after_touch:
	dc.b	'AFTER TOUCH',0

; text 83
txt_en_both:
	dc.b	'BOTH',0

; text 84
txt_en_off:
	dc.w	$4f46,$4600

; text 85
txt_en_light:
	dc.b	'LIGHT',0

; text 86
txt_en_medium:
	dc.b	'MEDIUM',0

; text 87
txt_en_strong:
	dc.b	'STRONG',0

; text 88
txt_en_crazy:
	dc.b	'CRAZY',0

; text 89
txt_en_pitch_type:
	dc.b	'PITCH TYPE',0

; text 90
txt_en_normal_2:
	dc.b	'NORMAL',0

; text 91
txt_en_wind_m_s:
	dc.b	'WIND (M/S)',0

; text 92
txt_en_blitz:
	dc.b	'BLITZ',0

; text 93
txt_en_lockout:
	dc.b	'LOCKOUT',0

; text 94
txt_en_falcon:
	dc.b	'FALCON',0

; text 95
txt_en_criscros:
	dc.b	'CRISCROS',0

; text 96
txt_en_insert:
	dc.b	'INSERT',0

; text 97
txt_en_extra_time:
	dc.b	'EXTRA TIME',0

; text 0
txt_es_kick_off:
	dc.b	'KICK-OFF',0

; text 1
txt_es_practice_skills:
	dc.b	'PRACTICAR HABILIDADES',0

; text 2
txt_es_practice_penalties:
	dc.b	'PRACTICAR PENALTIS',0

; text 3
txt_es_single_game:
	dc.b	'JUEGO SIMPLE',0

; text 4
txt_es_league_competition:
	dc.b	'COMPETICION DE LIGA',0

; text 5
txt_es_match_length:
	dc.b	'DURACION DEL PARTIDO',0

; text 6
txt_es_minutes:
	dc.b	'MINUTOS',0

; text 7
txt_es_options:
	dc.b	'OPCIONES',0

; text 8
txt_es_up_pitch:
	dc.b	'ARRISA DEL CAMPO',0

; text 9
txt_es_down_pitch:
	dc.b	'ABAJO DEL CAMPO',0

; text 10
txt_es_exit:
	dc.b	'SALIDA',0

; text 11
txt_es_one_player:
	dc.b	'UN JUGADOR',0

; text 12
txt_es_two_players:
	dc.b	'DOS JUGADORES',0

; text 13
txt_es_team_class:
	dc.b	'CATEGORIA DEL CAMPO',0

; text 14
txt_es_international:
	dc.b	'INTERNACIONAL',0

; text 15
txt_es_national_league:
	dc.b	'LIGA NACIONAL',0

; text 16
txt_es_reserve_league:
	dc.b	'LIGA DE RESERVA',0

; text 17
txt_es_youth_league:
	dc.b	'LIGA JUVENIL',0

; text 18
txt_es_sunday_league:
	dc.b	'LIGA DE DOMINGO',0

; text 19
txt_es_wins_the_toss:
	dc.b	'GANA EL SORTEO',0

; text 20
txt_es_4_2_4:
	dc.b	'4-2-4',0

; text 21
txt_es_select_formation:
	dc.b	'SELECCIONAR FORMACION',0

; text 22
txt_es_foul_by:
	dc.b	'FALTA DEL ',0

; text 23
txt_es_goal_kick:
	dc.b	'SAQUE DE PUERTA',0

; text 24
txt_es_injury_time:
	dc.b	'TIEMPO DE LESION',0

; text 25
txt_es_full_time:
	dc.b	'TIEMPO TOTAL',0

; text 26
txt_es_half_time:
	dc.b	'MEDIO TIEMPO',0

; text 27
txt_es_continue:
	dc.b	'CONTINUAR',0

; text 28
txt_es_yellow_card:
	dc.b	'TARJETA AMARILLA! ',0

; text 29
txt_es_red_card:
	dc.b	'TARJETA ROJA! ',0

; text 30
txt_es_4_3_3:
	dc.b	'4-3-3',0

; text 31
txt_es_penalty:
	dc.b	'PENALTY!',0

; text 32
txt_es_the_winners:
	dc.b	'LOS GANADORES',0

; text 33
txt_es_a_draw:
	dc.b	'UN EMPATE',0

; text 34
txt_es_select:
	dc.b	'SELECCIONAR:',0

; text 35
txt_es_play_again:
	dc.b	'JUGAR DE NUEVO',0

; text 36-41
txt_es_english:
	dc.b	'4-4-2',0

; text 42
txt_es_5_3_2:
	dc.b	'5-3-2',0

; text 43
txt_es_player:
	dc.b	'JUGADOR ',0

; text 44
txt_es_load_league:
	dc.b	'CARGAR LIGA',0

; text 45
txt_es_save_league:
	dc.b	'SALVAR LIGA',0

; text 46
txt_es_insert_data_disk:
	dc.b	'INSERTAR DATA DISC',0

; text 47
txt_es_insert_program_disk:
	dc.b	'INSERTAR PROGRAM DISC',0

; text 48
txt_es_press_f_b_when_ready:
	dc.b	'PRESIONA TECLA / B.F.',0

; text 49
txt_es_enter_filename:
	dc.b	'INTRODUCIR NOMBRE DE ARCHIVO',0

; text 50
txt_es_referee:
	dc.b	'SU ARBITRO',0

; text 51
txt_es_quit:
	dc.b	'ABANDONAR',0

; text 52
txt_es_done:
	dc.b	'CONCLUIDO',0

; text 53
txt_es_goal:
	dc.b	'GOL! ',0

; text 54
txt_es_corner_kick:
	dc.b	'SAQUE DE CORNER',0

; text 55
txt_es_throw_in:
	dc.b	'SAQUE DE BANDA',0

; text 56
txt_es_scorer:
	dc.b	'MARCADOR - ',0

; text 57
txt_es_joystick_2:
	dc.b	'JOYSTICK 2',0

; text 58
txt_es_joystick_1:
	dc.b	'JOYSTICK 1',0

; text 59
txt_es_computer:
	dc.b	'COMPUTER',0

; text 60
txt_es_2_x_5_minutes:
	dc.b	'2 X 5 MINUTOS',0

; text 61
txt_es_2_x_10_minutes:
	dc.b	'2 X 10 MINUTOS',0

; text 62
txt_es_2_x_20_minutes:
	dc.b	'2 X 20 MINUTOS',0

; text 63
txt_es_2_x_30_minutes:
	dc.b	'2 X 30 MINUTOS',0

; text 64
txt_es_2_x_45_minutes:
	dc.b	'2 X 45 MINUTOS',0

; text 65
txt_es_conditions:
	dc.b	'CONDICIONES',0

; text 66
txt_es_wind:
	dc.b	'VIENTO',0

; text 67
txt_es_u:
	dc.b	'     u',0

; text 68
txt_es_d:
	dc.b	'     d',0

; text 69
txt_es_l:
	dc.b	'     l',0

; text 70
txt_es_r:
	dc.b	'     r',0

; text 71
txt_es_normal:
	dc.b	'PISO NORMAL',0

; text 72
txt_es_artificial:
	dc.b	'PISO ARTIFICIAL',0

; text 73
txt_es_hard:
	dc.b	'PISO DURO',0

; text 74
txt_es_wet:
	dc.b	'PISO MOJADO',0

; text 75
txt_es_soggy:
	dc.b	'PISO EMBARRADO',0

; text 76
txt_es_random:
	dc.b	'SORTEO',0

; text 77
txt_es_options_2:
	dc.b	'OPCIONES',0

; text 78
txt_es_wind_control:
	dc.b	'CONTROL DEL VIENTO',0

; text 79
txt_es_ball_control:
	dc.b	'CONTROL DEL BALON',0

; text 80
txt_es_league_level:
	dc.b	'NIVEL DE LIGA',0

; text 81
txt_es_shot_power:
	dc.b	'FUERZA DE TIRO',0

; text 82
txt_es_after_touch:
	dc.b	'DIRECCION - ALTURA',0

; text 83
txt_es_both:
	dc.b	'AMBOS',0

; text 84
txt_es_off:
	dc.b	'SIN VIENTO',0

; text 85
txt_es_light:
	dc.b	'VIENTO SUAVE',0

; text 86
txt_es_medium:
	dc.b	'VIENTO NORMAL',0

; text 87
txt_es_strong:
	dc.b	'VIENTO FUERTE',0

; text 88
txt_es_crazy:
	dc.b	'VIENTO LOCO',0

; text 89
txt_es_pitch_type:
	dc.b	'TIPO DE CAMPO',0

; text 90
txt_es_normal_2:
	dc.b	'NORMAL',0

; text 91
txt_es_wind_m_s:
	dc.b	'VIENTO (M/S)',0

; text 92
txt_es_blitz:
	dc.b	'BLITZ',0

; text 93
txt_es_lockout:
	dc.b	'LOCKOUT',0

; text 94
txt_es_falcon:
	dc.b	'FALCON',0

; text 95
txt_es_criscros:
	dc.b	'CRISCROS',0

; text 96
txt_es_insert:
	dc.b	'INSERTAR',0

; text 97
txt_es_extra_time:
	dc.b	'EXTRA TIME',0

; text 0
txt_fr_kick_off:
	dc.b	'KICK-OFF',0

; text 1
txt_fr_practice_skills:
	dc.b	'ENTRAINEMENT',0

; text 2
txt_fr_practice_penalties:
	dc.b	'ENT. AUX PENALTIS',0

; text 3
txt_fr_single_game:
	dc.b	'JEU SIMPLE',0

; text 4
txt_fr_league_competition:
	dc.b	'SAISON COMPLETE',0

; text 5
txt_fr_match_length:
	dc.b	'DUREE DU MATCH',0

; text 6
txt_fr_minutes:
	dc.b	'MINUTES',0

; text 7
txt_fr_options:
	dc.b	'OPTIONS',0

; text 8
txt_fr_up_pitch:
	dc.b	'HAUT DU TERRAIN',0

; text 9
txt_fr_down_pitch:
	dc.b	'BAS DU TERRAIN',0

; text 10
txt_fr_exit:
	dc.b	'SORTIE',0

; text 11
txt_fr_one_player:
	dc.b	'UN JOUEUR',0

; text 12
txt_fr_two_players:
	dc.b	'DEUX JOUEURS',0

; text 13
txt_fr_team_class:
	dc.b	'NIVEAU DES EQUIPES',0

; text 14
txt_fr_international:
	dc.b	'INTERNATIONAL',0

; text 15
txt_fr_national_league:
	dc.b	'PREMIERE DIVISION',0

; text 16
txt_fr_reserve_league:
	dc.b	'SECONDE DIVISION',0

; text 17
txt_fr_youth_league:
	dc.b	'EQUIPES JUNIORS',0

; text 18
txt_fr_sunday_league:
	dc.b	'JOUEURS DU DIMANCHE',0

; text 19
txt_fr_wins_the_toss:
	dc.b	'GANGE LE TIRAGE',0

; text 20
txt_fr_4_2_4:
	dc.b	'4-2-4',0

; text 21
txt_fr_select_formation:
	dc.b	'CHOISIR SA FORMATION',0

; text 22
txt_fr_foul_by:
	dc.b	'FAUTE DU ',0

; text 23
txt_fr_goal_kick:
	dc.b	'DEGAGEMENT DU GARDIEN DE BUT',0

; text 24
txt_fr_injury_time:
	dc.b	'ARRETS DE JEU',0

; text 25
txt_fr_full_time:
	dc.b	'FIN DE PARTIE',0

; text 26
txt_fr_half_time:
	dc.b	'MI-TEMPS',0

; text 27
txt_fr_continue:
	dc.b	'SUITE',0

; text 28
txt_fr_yellow_card:
	dc.b	'CARTON JAUNE! ',0

; text 29
txt_fr_red_card:
	dc.b	'CARTON ROUGE! ',0

; text 30
txt_fr_4_3_3:
	dc.b	'4-3-3',0

; text 31
txt_fr_penalty:
	dc.b	'PENALTY!',0

; text 32
txt_fr_the_winners:
	dc.b	'LES GAGNANTS',0

; text 33
txt_fr_a_draw:
	dc.b	'MATCH NUL',0

; text 34
txt_fr_select:
	dc.b	'CHOISIR',0

; text 35
txt_fr_play_again:
	dc.b	'REJOUER',0

; text 36-41
txt_fr_english:
	dc.b	'4-4-2',0

; text 42
txt_fr_5_3_2:
	dc.b	'5-3-2',0

; text 43
txt_fr_player:
	dc.b	'JOUEUR ',0

; text 44
txt_fr_load_league:
	dc.b	'CHARGE CHAMPIONNAT',0

; text 45
txt_fr_save_league:
	dc.b	'SAUVE CHAMPIONNAT',0

; text 46
txt_fr_insert_data_disk:
	dc.b	'INSERER LE DISQUE DATA',0

; text 47
txt_fr_insert_program_disk:
	dc.b	'INSERER LE DISQUE DU PROGRAMME',0

; text 48
txt_fr_press_f_b_when_ready:
	dc.b	'APPUYER BOUTON QUAND PRET',0

; text 49
txt_fr_enter_filename:
	dc.b	'ENTRER LE NOM DU FICHIER',0

; text 50
txt_fr_referee:
	dc.b	'VOTRE ARBITRE',0

; text 51
txt_fr_quit:
	dc.b	'SORTIE',0

; text 52
txt_fr_done:
	dc.b	'TERMINE',0

; text 53
txt_fr_goal:
	dc.b	'BUT! ',0

; text 54
txt_fr_corner_kick:
	dc.b	'CORNER',0

; text 55
txt_fr_throw_in:
	dc.b	'TOUCHE',0

; text 56
txt_fr_scorer:
	dc.b	'BUTTEUR - ',0

; text 57
txt_fr_joystick_2:
	dc.b	'JOYSTICK 2',0

; text 58
txt_fr_joystick_1:
	dc.b	'JOYSTICK 1',0

; text 59
txt_fr_computer:
	dc.b	'COMPUTER',0

; text 60
txt_fr_2_x_5_minutes:
	dc.b	'2 X 5 MINUTES',0

; text 61
txt_fr_2_x_10_minutes:
	dc.b	'2 X 10 MINUTES',0

; text 62
txt_fr_2_x_20_minutes:
	dc.b	'2 X 20 MINUTES',0

; text 63
txt_fr_2_x_30_minutes:
	dc.b	'2 X 30 MINUTES',0

; text 64
txt_fr_2_x_45_minutes:
	dc.b	'2 X 45 MINUTES',0

; text 65
txt_fr_conditions:
	dc.b	'CONDITIONS',0

; text 66
txt_fr_wind:
	dc.b	'VENT',0

; text 67
txt_fr_u:
	dc.b	'     u',0

; text 68
txt_fr_d:
	dc.b	'     d',0

; text 69
txt_fr_l:
	dc.b	'     l',0

; text 70
txt_fr_r:
	dc.b	'     r',0

; text 71
txt_fr_normal:
	dc.b	'TERRAIN NORMAL',0

; text 72
txt_fr_artificial:
	dc.b	'GAZON ARTIFICIEL',0

; text 73
txt_fr_hard:
	dc.b	'SOL SEC',0

; text 74
txt_fr_wet:
	dc.b	'SOL HUMIDE',0

; text 75
txt_fr_soggy:
	dc.b	'SOL DETREMPE',0

; text 76
txt_fr_random:
	dc.b	'HASARD',0

; text 77
txt_fr_options_2:
	dc.b	'OPTIONS',0

; text 78
txt_fr_wind_control:
	dc.b	'CONTROLE DU VENT',0

; text 79
txt_fr_ball_control:
	dc.b	'CONTROLE DE LA BALLE',0

; text 80
txt_fr_league_level:
	dc.b	'NIVEAU DU CHAMPIONNAT',0

; text 81
txt_fr_shot_power:
	dc.b	'PUISSANCE DE TIR',0

; text 82
txt_fr_after_touch:
	dc.b	'DIRECTION - HAUTEUR',0

; text 83
txt_fr_both:
	dc.w	$4c45,$5320,$4455,$4558

; text 84
txt_fr_off:
	dc.b	'VENT ARRETE',0

; text 85
txt_fr_light:
	dc.b	'VENT LEGER',0

; text 86
txt_fr_medium:
	dc.b	'VENT MOYEN',0

; text 87
txt_fr_strong:
	dc.b	'VENT FORT',0

; text 88
txt_fr_crazy:
	dc.b	'VENT VIOLENT',0

; text 89
txt_fr_pitch_type:
	dc.b	'TYPE DU TERRAIN',0

; text 90
txt_fr_normal_2:
	dc.b	'NORMAL',0

; text 91
txt_fr_wind_m_s:
	dc.b	'VENT (M/S)',0

; text 92
txt_fr_blitz:
	dc.b	'BLITZ',0

; text 93
txt_fr_lockout:
	dc.b	'LOCKOUT',0

; text 94
txt_fr_falcon:
	dc.b	'FALCON',0

; text 95
txt_fr_criscros:
	dc.b	'CRISCROS',0

; text 96
txt_fr_insert:
	dc.b	'INSERER',0

; text 97
txt_fr_extra_time:
	dc.b	'EXTRA TIME',0

; text 0
txt_de_kick_off:
	dc.b	'KICK-OFF',0

; text 1
txt_de_practice_skills:
	dc.b	'SPIEL TRAINING',0

; text 2
txt_de_practice_penalties:
	dc.b	'ELFMETER TRAINING',0

; text 3
txt_de_single_game:
	dc.b	'EINZELSPIEL',0

; text 4
txt_de_league_competition:
	dc.b	'LIGA MODUS',0

; text 5
txt_de_match_length:
	dc.b	'SPIELLANGE',0

; text 6
txt_de_minutes:
	dc.b	'OPTIONEN',0

; text 7
txt_de_options:
	dc.b	'MINUTEN',0

; text 8
txt_de_up_pitch:
	dc.b	'NACH OBEN',0

; text 9
txt_de_down_pitch:
	dc.b	'NACH UNTEN',0

; text 10
txt_de_exit:
	dc.b	'ENDE',0

; text 11
txt_de_one_player:
	dc.b	'EIN SPIELER',0

; text 12
txt_de_two_players:
	dc.b	'ZWEI SPIELER',0

; text 13
txt_de_team_class:
	dc.b	'EINSTUFUNG',0

; text 14
txt_de_international:
	dc.b	'INTERNATIONAL',0

; text 15
txt_de_national_league:
	dc.b	'BUNDESLIGA',0

; text 16
txt_de_reserve_league:
	dc.b	'AMATEUR',0

; text 17
txt_de_youth_league:
	dc.b	'JUGEND',0

; text 18
txt_de_sunday_league:
	dc.b	'KREISLIGA',0

; text 19
txt_de_wins_the_toss:
	dc.b	'GEWINNT WAHL',0

; text 20
txt_de_4_2_4:
	dc.b	'4-2-4',0

; text 21
txt_de_select_formation:
	dc.b	'WAHLE FORMATION',0

; text 22
txt_de_foul_by:
	dc.b	'FOUL VON ',0

; text 23
txt_de_goal_kick:
	dc.b	'TORABSTOSS',0

; text 24
txt_de_injury_time:
	dc.b	'NACHSPIELZEIT',0

; text 25
txt_de_full_time:
	dc.b	'SPIELENDE',0

; text 26
txt_de_half_time:
	dc.b	'HALBZEIT',0

; text 27
txt_de_continue:
	dc.b	'WEITER',0

; text 28
txt_de_yellow_card:
	dc.b	'GELBE KARTE! ',0

; text 29
txt_de_red_card:
	dc.b	'ROTE KARTE! ',0

; text 30
txt_de_4_3_3:
	dc.b	'4-3-3',0

; text 31
txt_de_penalty:
	dc.b	'ELFMETER!',0

; text 32
txt_de_the_winners:
	dc.b	'GEWINNER',0

; text 33
txt_de_a_draw:
	dc.b	'UNENTSCHIEDEN',0

; text 34
txt_de_select:
	dc.b	'WAHLE',0

; text 35
txt_de_play_again:
	dc.b	'NEUS SPIEL',0

; text 36-41
txt_de_english:
	dc.b	'4-4-2',0

; text 42
txt_de_5_3_2:
	dc.b	'5-3-2',0

; text 43
txt_de_player:
	dc.b	'SPIELER ',0

; text 44
txt_de_load_league:
	dc.b	'LADA LIGA',0

; text 45
txt_de_save_league:
	dc.b	'LIGASPIEL SPEICHERN',0

; text 46
txt_de_insert_data_disk:
	dc.b	'DATEI DISKETTE EILEGEN',0

; text 47
txt_de_insert_program_disk:
	dc.b	'PROGRAM DISKETTE EINLEGEN',0

; text 48
txt_de_press_f_b_when_ready:
	dc.b	'WENN SPIELBEREIT TASTE/FEUERKNOP DRUKEN',0

; text 49
txt_de_enter_filename:
	dc.b	'NAME DER DATEI',0

; text 50
txt_de_referee:
	dc.b	'SCHIEDSRICHTER',0

; text 51
txt_de_quit:
	dc.b	'ENDE',0

; text 52
txt_de_done:
	dc.b	'ENDE',0

; text 53
txt_de_goal:
	dc.b	'TOR! - ',0

; text 54
txt_de_corner_kick:
	dc.b	'ECKBALL',0

; text 55
txt_de_throw_in:
	dc.b	'EINWURF',0

; text 56
txt_de_scorer:
	dc.b	'TORSCHUTZE- ',0

; text 57
txt_de_joystick_2:
	dc.b	'JOYSTICK 2',0

; text 58
txt_de_joystick_1:
	dc.b	'JOYSTICK 1',0

; text 59
txt_de_computer:
	dc.b	'COMPUTER',0

; text 60
txt_de_2_x_5_minutes:
	dc.b	'2 X 5 MINUTEN',0

; text 61
txt_de_2_x_10_minutes:
	dc.b	'2 X 10 MINUTEN',0

; text 62
txt_de_2_x_20_minutes:
	dc.b	'2 X 20 MINUTEN',0

; text 63
txt_de_2_x_30_minutes:
	dc.b	'2 X 30 MINUTEN',0

; text 64
txt_de_2_x_45_minutes:
	dc.b	'2 X 45 MINUTEN',0

; text 65
txt_de_conditions:
	dc.b	'BEDINGUNGEN',0

; text 66
txt_de_wind:
	dc.b	'WIND',0

; text 67
txt_de_u:
	dc.b	'     u',0

; text 68
txt_de_d:
	dc.b	'     d',0

; text 69
txt_de_l:
	dc.b	'     l',0

; text 70
txt_de_r:
	dc.b	'     r',0

; text 71
txt_de_normal:
	dc.b	'NORMAL',0

; text 72
txt_de_artificial:
	dc.b	'KUNSTRASEN',0

; text 73
txt_de_hard:
	dc.b	'HART',0

; text 74
txt_de_wet:
	dc.b	'NASS',0

; text 75
txt_de_soggy:
	dc.b	'KLITSCHIG',0

; text 76
txt_de_random:
	dc.b	'ZUFALLSWHAL',0

; text 77
txt_de_options_2:
	dc.b	'OPTIONEN',0

; text 78
txt_de_wind_control:
	dc.b	'WIND',0

; text 79
txt_de_ball_control:
	dc.b	'SPIEL AM BALL',0

; text 80
txt_de_league_level:
	dc.b	'LIGA LEVEL',0

; text 81
txt_de_shot_power:
	dc.b	'SCHUSSKRAFT',0

; text 82
txt_de_after_touch:
	dc.b	'RICHTUNG UNT HOHE',0

; text 83
txt_de_both:
	dc.b	'BEIDES',0

; text 84
txt_de_off:
	dc.b	$41,$55,$53,$00

; text 85
txt_de_light:
	dc.b	'LEICHT',0

; text 86
txt_de_medium:
	dc.b	'MITTELSTARK',0

; text 87
txt_de_strong:
	dc.b	'STARK',0

; text 88
txt_de_crazy:
	dc.b	'IRRSINNIG',0

; text 89
txt_de_pitch_type:
	dc.b	'PLATZTYPE',0

; text 90
txt_de_normal_2:
	dc.b	'NORMAL',0

; text 91
txt_de_wind_m_s:
	dc.b	'WIND (M/S)',0

; text 92
txt_de_blitz:
	dc.b	'BLITZ',0

; text 93
txt_de_lockout:
	dc.b	'LOCKOUT',0

; text 94
txt_de_falcon:
	dc.b	'FALCON',0

; text 95
txt_de_criscros:
	dc.b	'CRISCROS',0

; text 96
txt_de_insert:
	dc.b	'EILEGEN',0

; text 97
txt_de_extra_time:
	dc.b	'EXTRA TIME',0

; text 0
txt_it_kick_off:
	dc.b	'KICK-OFF',0

; text 1
txt_it_practice_skills:
	dc.b	$50
	dc.b	$52
	dc.b	$4f
	dc.b	$56
	dc.b	$41
	dc.b	$20
	dc.b	$41
	dc.b	$42
	dc.b	$49
	dc.b	$4c
	dc.b	$49,$54,$41,$27,$00

; text 2
txt_it_practice_penalties:
	dc.b	'PROVA RIGORI',0

; text 3
txt_it_single_game:
	dc.b	'GIOCO SINGOLO',0

; text 4
txt_it_league_competition:
	dc.b	'TORNEO COMPETIZIONE',0

; text 5
txt_it_match_length:
	dc.b	'DURATA PARTITA',0

; text 6
txt_it_minutes:
	dc.b	'MINUTI',0

; text 7
txt_it_options:
	dc.b	'OPZIONI',0

; text 8
txt_it_up_pitch:
	dc.b	$56
	dc.b	$45
	dc.b	$52
	dc.b	$53
	dc.b	$4f
	dc.b	$20
	dc.b	$4c
	dc.b	$27
	dc.b	'ALTO',0

; text 9
txt_it_down_pitch:
	dc.b	'VERSO IL BASSO',0

; text 10
txt_it_exit:
	dc.b	'ESCI',0

; text 11
txt_it_one_player:
	dc.b	'UN GIOCATORE',0

; text 12
txt_it_two_players:
	dc.b	'DUE GIOCATORI',0

; text 13
txt_it_team_class:
	dc.b	'CLASSE SQUADRA',0

; text 14
txt_it_international:
	dc.b	'NAZIONALE',0

; text 15
txt_it_national_league:
	dc.b	'SERIE A',0

; text 16
txt_it_reserve_league:
	dc.b	'SERIE B',0

; text 17
txt_it_youth_league:
	dc.b	'SERIE C',0

; text 18
txt_it_sunday_league:
	dc.b	'INTERREGIONALE',0

; text 19
txt_it_wins_the_toss:
	dc.b	'VINCE LA SCELTA',0

; text 20
txt_it_4_2_4:
	dc.b	'4-2-4',0

; text 21
txt_it_select_formation:
	dc.b	'SCELTA FORMATIONE',0

; text 22
txt_it_foul_by:
	dc.b	'FALLO DEL ',0

; text 23
txt_it_goal_kick:
	dc.b	'RIMESSA DAL FONDO',0

; text 24
txt_it_injury_time:
	dc.b	'TEMPO DI RECUPERO',0

; text 25
txt_it_full_time:
	dc.b	'FINE DE LA PARTITA',0

; text 26
txt_it_half_time:
	dc.b	'FINE DEL PRIMO TEMPO',0

; text 27
txt_it_continue:
	dc.b	'CONTINUA',0

; text 28
txt_it_yellow_card:
	dc.b	'CARTELLINO GAILLO!',0

; text 29
txt_it_red_card:
	dc.b	'CARTELLINO ROSSO!',0

; text 30
txt_it_4_3_3:
	dc.b	'4-3-3',0

; text 31
txt_it_penalty:
	dc.b	'RIGORE',0

; text 32
txt_it_the_winners:
	dc.b	'VINCITORE',0

; text 33
txt_it_a_draw:
	dc.b	'UN PAREGGIO',0

; text 34
txt_it_select:
	dc.b	'SCEGLI',0

; text 35
txt_it_play_again:
	dc.b	'GIOCA ANCORA',0

; text 36-41
txt_it_english:
	dc.b	'4-4-2',0

; text 42
txt_it_5_3_2:
	dc.b	'5-3-2',0

; text 43
txt_it_player:
	dc.b	'GIOCATORE ',0

; text 44
txt_it_load_league:
	dc.b	'LEGGI TORNEO',0

; text 45
txt_it_save_league:
	dc.b	'SALVA TORNEO',0

; text 46
txt_it_insert_data_disk:
	dc.b	'PREGO INSERIRE DISCO DATI',0

; text 47
txt_it_insert_program_disk:
	dc.b	'PREGO INSERIRE DSICO PROGRAMMA',0

; text 48
txt_it_press_f_b_when_ready:
	dc.b	'PREMERE TASTO FOUCO QUANDO PRONTO',0

; text 49
txt_it_enter_filename:
	dc.b	'INSERIRE NOME',0

; text 50
txt_it_referee:
	dc.b	'ARBITRO',0

; text 51
txt_it_quit:
	dc.b	'FINE',0

; text 52
txt_it_done:
	dc.b	'FINITO',0

; text 53
txt_it_goal:
	dc.b	'GOAL! ',0

; text 54
txt_it_corner_kick:
	dc.b	$43
	dc.b	$41
	dc.b	$4c
	dc.b	$43
	dc.b	$49
	dc.b	$4f
	dc.b	$20
	dc.b	$44
	dc.b	$27
	dc.b	'ANGALO',0

; text 55
txt_it_throw_in:
	dc.b	'RIMESSA LATERALE',0

; text 56
txt_it_scorer:
	dc.b	'MARCATORE - ',0

; text 57
txt_it_joystick_2:
	dc.b	'JOYSTICK 2',0

; text 58
txt_it_joystick_1:
	dc.b	'JOYSTICK 1',0

; text 59
txt_it_computer:
	dc.b	'COMPUTER',0

; text 60
txt_it_2_x_5_minutes:
	dc.b	'2 X 5 MINUTI',0

; text 61
txt_it_2_x_10_minutes:
	dc.b	'2 X 10 MINUTI',0

; text 62
txt_it_2_x_20_minutes:
	dc.b	'2 X 20 MINUTI',0

; text 63
txt_it_2_x_30_minutes:
	dc.b	'2 X 30 MINUTI',0

; text 64
txt_it_2_x_45_minutes:
	dc.b	$32,$20,$58,$20,$34
