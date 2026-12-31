; frontend_data.s - menus, team classes, referees, file names, fixtures, countries

; Not used. D0 = decimal number at A0. Meant to report an error in the carry flag when there are no digits, but both branches go to the same place
text_to_number:
	movem.w	d1-d2,-(a7)                         	; 27114
	clr.w	d0                                  	; 27118
	clr.w	d2                                  	; 2711a

loc_2711c:
	move.b	(a0)+,d1                            	; 2711c
	subi.b	#$30,d1                             	; 2711e
	cmpi.b	#$a,d1                              	; 27122
	bcc.w	loc_27136                           	; 27126
	addq.w	#$1,d2                              	; 2712a
	ext.w	d1                                  	; 2712c
	mulu.w	#$a,d0                              	; 2712e
	add.w	d1,d0                               	; 27132
	bra.s	loc_2711c                           	; 27134

loc_27136:
	tst.w	d2                                  	; 27136
	beq.w	loc_27140                           	; 27138
	bra.w	loc_27140                           	; 2713c

loc_27140:
	movem.w	(a7)+,d1-d2                         	; 27140
	rts	                                    	; 27144

; Not used. Text "h:m:s d/m/y" at A0 to D1, the packed date and time of the Atari ST
text_to_date:
	cmpi.b	#$20,(a0)+                          	; 27146
	beq.s	text_to_date                        	; 2714a
	tst.b	-(a0)                               	; 2714c
	jsr	text_to_number(pc)                  	; 2714e
	bcs.w	loc_27218                           	; 27152
	cmpi.w	#$3c,d0                             	; 27156
	bcc.w	loc_27218                           	; 2715a
	asr.w	#$1,d0                              	; 2715e
	ext.l	d0                                  	; 27160
	move.l	d0,d1                               	; 27162
	tst.b	(a0)+                               	; 27164
	jsr	text_to_number(pc)                  	; 27166
	bcs.w	loc_27218                           	; 2716a
	cmpi.w	#$3c,d0                             	; 2716e
	bcc.w	loc_27218                           	; 27172
	lsl.w	#$5,d0                              	; 27176
	or.w	d0,d1                               	; 27178
	tst.b	(a0)+                               	; 2717a
	jsr	text_to_number(pc)                  	; 2717c
	bcs.w	loc_27218                           	; 27180
	cmpi.w	#$18,d0                             	; 27184
	bcc.w	loc_27218                           	; 27188
	move.w	#$b,d2                              	; 2718c
	lsl.w	d2,d0                               	; 27190
	or.w	d0,d1                               	; 27192

loc_27194:
	cmpi.b	#$20,(a0)+                          	; 27194
	beq.s	loc_27194                           	; 27198
	tst.b	-(a0)                               	; 2719a
	jsr	text_to_number(pc)                  	; 2719c
	bcs.w	loc_27218                           	; 271a0
	cmpi.w	#$1,d0                              	; 271a4
	blt.w	loc_27218                           	; 271a8
	cmpi.w	#$1f,d0                             	; 271ac
	bgt.w	loc_27218                           	; 271b0
	ext.l	d0                                  	; 271b4
	swap	d0                                  	; 271b6
	or.l	d0,d1                               	; 271b8
	tst.b	(a0)+                               	; 271ba
	jsr	text_to_number(pc)                  	; 271bc
	bcs.w	loc_27218                           	; 271c0
	cmpi.w	#$1,d0                              	; 271c4
	blt.w	loc_27218                           	; 271c8
	cmpi.w	#$c,d0                              	; 271cc
	bgt.w	loc_27218                           	; 271d0
	ext.l	d0                                  	; 271d4
	swap	d0                                  	; 271d6
	asl.l	#$5,d0                              	; 271d8
	or.l	d0,d1                               	; 271da
	tst.b	(a0)+                               	; 271dc
	jsr	text_to_number(pc)                  	; 271de
	bcs.w	loc_27218                           	; 271e2
	cmpi.w	#$64,d0                             	; 271e6
	blt.w	loc_271f6                           	; 271ea
	subi.w	#$7bc,d0                            	; 271ee
	bra.w	loc_27202                           	; 271f2

loc_271f6:
	subi.w	#$50,d0                             	; 271f6
	bpl.w	loc_27202                           	; 271fa
	addi.w	#$64,d0                             	; 271fe

loc_27202:
	cmpi.w	#$78,d0                             	; 27202
	bcc.w	loc_27218                           	; 27206
	ext.l	d0                                  	; 2720a
	swap	d0                                  	; 2720c
	move.w	#$9,d2                              	; 2720e
	lsl.l	d2,d0                               	; 27212
	or.l	d0,d1                               	; 27214
	rts	                                    	; 27216

loc_27218:
	rts	                                    	; 27218
	dc.w	$0000                               	; 2721a

; Not translated
text_joystick1:
	dc.b	'JOYSTICK 1',0                      	; 2721c

; Not translated
text_joystick2:
	dc.b	'JOYSTICK 2',0                      	; 27227

; Not translated
text_computer:
	dc.b	'COMPUTER',0                        	; 27232
	dc.b	$00                                 	; 2723b

; Choices are texts 36-40. Format of all menus: docs/DATA.md
menu_language:
	dc.w	$0000,$ffff,$0000,$0102,$0000,$04ff,$0224,$ff03	; 2723c
	dc.w	$25ff,$0426,$ff05,$27ff,$0628       	; 2724c

; Six choices, see menu_actions
menu_main:
	dc.w	$0000,$ffff,$0000,$0102,$0000,$05ff,$0201,$ff03	; 27256
	dc.w	$02ff,$0403,$ff05,$04ff,$0605       	; 27266
	dc.b	-1,7,TXT_FEATURES			; new: ENHANCEMENTS
	even

; What the choices of menu_main do
menu_actions:
	dc.l	menu_practice_skills                           	; 27270
	dc.l	menu_practice_penalties                           	; 27274
	dc.l	menu_single_game                           	; 27278
	dc.l	menu_league                           	; 2727c
	dc.l	menu_match_length                           	; 27280
	dc.l	menu_features				; new

; Up pitch, down pitch, exit
menu_practice:
	dc.w	$0000,$ffff,$0000,$0102,$0001,$02fa,$0308,$fa05	; 27284
	dc.w	$09fa,$070a                         	; 27294

; One player, two players, exit
menu_penalties:
	dc.w	$0000,$ffff,$0000,$0102,$0002,$02fa,$030b,$fa05	; 27298
	dc.w	$0cfa,$070a                         	; 272a8

; One player, two players, exit
menu_single:
	dc.w	$0000,$ffff,$0000,$0102,$0003,$02fa,$030b,$fa05	; 272ac
	dc.w	$0cfa,$070a                         	; 272bc

; Class of the player on joystick 2
menu_class_b:
	dc.w	$0001,$ffff,$0000,$0102,$0039,$0001,$0002,$0102	; 272c0
	dc.w	$000d,$04fc,$030e,$fc04,$0ffc,$0510,$fc06,$11fc	; 272d0
	dc.w	$0712                               	; 272e0

; Class of the player on joystick 1
menu_class_joystick1:
	dc.w	$0001,$ffff,$0000,$0102,$003a,$0001,$0002,$0102	; 272e2
	dc.w	$000d,$04fc,$030e,$fc04,$0ffc,$0510,$fc06,$11fc	; 272f2
	dc.w	$0712                               	; 27302

; Class of the computer
menu_class_computer:
	dc.w	$0001,$ffff,$0000,$0102,$003b,$0001,$0002,$0102	; 27304
	dc.w	$000d,$04fc,$030e,$fc04,$0ffc,$0510,$fc06,$11fc	; 27314
	dc.w	$0712                               	; 27324

; 2 x 5, 10, 20, 30, 45 minutes
menu_length:
	dc.w	$0000,$ffff,$0000,$0102,$0005,$04fe,$033c,$fe04	; 27326
	dc.w	$3dfe,$053e,$fe06,$3ffe,$0740       	; 27336

; frames per half: 5, 10, 20, 30 and 45 minutes at 50 per second
match_lengths:
	dc.w	$0000,$3a98,$0000,$7530,$0000,$ea60,$0001,$5f90	; 27340
	dc.w	$0002,$0f58                         	; 27350

; Continue or exit
menu_play_again:
	dc.w	$0000,$ffff,$0001,$0102,$0022,$01ff,$0423,$ff06	; 27354
	dc.w	$0a00,$0000,$ffff                   	; 27364

; Left over, never read: speed, accuracy, stamina, aggression for International down to Sunday League and practice, one line for the whole team
old_class_skills:
	dc.w	$00dc,$005a,$005a,$001e,$00be       	; 2736a
	dc.w	$0046,$0046,$0028,$00aa,$0032,$0032,$003c,$008c	; 27374
	dc.w	$001e,$001e,$0050,$006e,$000a,$000a,$0014,$0082	; 27384
	dc.w	$0064,$0064,$0000                   	; 27394

; 11 players x 4 words each. Row = class + 6
team_class_table:
	dc.l	class_practice                           	; 2739a
	dc.l	class_sunday_league                           	; 2739e
	dc.l	class_youth_league                           	; 273a2
	dc.l	class_reserve_league                           	; 273a6
	dc.l	class_national_league                           	; 273aa
	dc.l	class_international                           	; 273ae
	dc.l	class_france                           	; 273b2
	dc.l	class_england                           	; 273b6
	dc.l	class_italy                           	; 273ba
	dc.l	class_argentina                           	; 273be
	dc.l	class_west_germany                           	; 273c2
	dc.l	class_holland                           	; 273c6
	dc.l	class_ussr                           	; 273ca
	dc.l	class_brazil                           	; 273ce

; Speed, accuracy, stamina, aggression for each of 11 players, the goalkeeper first
class_practice:
	dc.w	$0082,$0064,$0064,$0000,$0082,$0064,$0064,$0000	; 273d2
	dc.w	$0082,$0064,$0064,$0000,$0082,$0064,$0064,$0000	; 273e2
	dc.w	$0082,$0064,$0064,$0000,$0082,$0064,$0064,$0000	; 273f2
	dc.w	$0082,$0064,$0064,$0000,$0082,$0064,$0064,$0000	; 27402
	dc.w	$0082,$0064,$0064,$0000,$0082,$0064,$0064,$0000	; 27412
	dc.w	$0082,$0064,$0064,$0000             	; 27422

; The weakest
class_sunday_league:
	dc.w	$006e,$003c,$000f,$0014,$0078,$0014,$0012,$0014	; 2742a
	dc.w	$0082,$000f,$000c,$0014,$0078,$000a,$000a,$0014	; 2743a
	dc.w	$006e,$0014,$0003,$0014,$0091,$0023,$0014,$0014	; 2744a
	dc.w	$007d,$0014,$001a,$0014,$0078,$000f,$000a,$0014	; 2745a
	dc.w	$0073,$000a,$000e,$0014,$0082,$002a,$002e,$0046	; 2746a
	dc.w	$0078,$000a,$000a,$0014             	; 2747a

; As above
class_youth_league:
	dc.w	$008c,$0046,$001e,$0050,$0087,$0019,$0019,$0032	; 27482
	dc.w	$0091,$0023,$0022,$003c,$008e,$0021,$001c,$0064	; 27492
	dc.w	$00a0,$001c,$0026,$0050,$0091,$0023,$0014,$0014	; 274a2
	dc.w	$008c,$0014,$0023,$0064,$0088,$0022,$000a,$0050	; 274b2
	dc.w	$008c,$002a,$002e,$0046,$0091,$0030,$0042,$0050	; 274c2
	dc.w	$0087,$001d,$000a,$0064             	; 274d2

; As above
class_reserve_league:
	dc.w	$00aa,$0050,$0032,$003c,$00af,$002d,$003c,$003c	; 274da
	dc.w	$00b4,$0028,$0028,$0046,$00a5,$002a,$002e,$0046	; 274ea
	dc.w	$00b2,$0023,$002d,$003c,$00b1,$0041,$0035,$0032	; 274fa
	dc.w	$00a2,$0034,$002d,$0028,$00a5,$0024,$002e,$003c	; 2750a
	dc.w	$00b8,$0036,$0024,$0046,$00be,$0030,$0042,$0050	; 2751a
	dc.w	$00aa,$0037,$0040,$003c             	; 2752a

; As above
class_national_league:
	dc.w	$00be,$005a,$0046,$002b,$00c8,$003c,$0046,$0022	; 27532
	dc.w	$00b9,$0050,$003c,$0032,$00c3,$0046,$0050,$002d	; 27542
	dc.w	$00c0,$0041,$004b,$0028,$00bb,$0037,$0041,$0023	; 27552
	dc.w	$00c1,$0032,$0049,$0019,$00b5,$0041,$0044,$000a	; 27562
	dc.w	$00c3,$0046,$0053,$0014,$00c1,$004b,$004f,$001e	; 27572
	dc.w	$00b4,$0041,$0053,$0028             	; 27582

; The strongest
class_international:
	dc.w	$00c8,$0064,$005a,$0010,$00dc,$005a,$005a,$0010	; 2758a
	dc.w	$00c3,$0046,$0046,$0004,$00e6,$0050,$0050,$000a	; 2759a
	dc.w	$00be,$005a,$005a,$0014,$00e1,$005a,$0028,$005f	; 275aa
	dc.w	$00d2,$0050,$0046,$0005,$00dc,$005a,$0050,$001e	; 275ba
	dc.w	$0118,$0064,$0046,$0046,$00fd,$005a,$0014,$0002	; 275ca
	dc.w	$00d2,$0050,$0050,$001e             	; 275da

; League countries, in the order of league_table
class_france:
	dc.w	$00c8,$005a,$0032,$0010,$00c8,$001e,$001e,$0010	; 275e2
	dc.w	$00c8,$001e,$001e,$0010,$00b4,$0014,$0032,$0032	; 275f2
	dc.w	$00b4,$0028,$003c,$0010,$00b4,$0028,$003c,$0010	; 27602
	dc.w	$00d2,$0050,$0046,$0005,$00b4,$0032,$0014,$0032	; 27612
	dc.w	$00a0,$0014,$003c,$0010,$00a0,$0014,$003c,$0010	; 27622
	dc.w	$00d2,$0050,$0050,$0005             	; 27632

; As above
class_england:
	dc.w	$00b4,$0050,$005a,$0010,$00a0,$0028,$0028,$0010	; 2763a
	dc.w	$00a0,$0028,$0028,$0010,$00c8,$0050,$0050,$0005	; 2764a
	dc.w	$00e6,$0050,$0050,$000a,$00e6,$0050,$0046,$0014	; 2765a
	dc.w	$00aa,$001e,$003c,$001e,$00c8,$0050,$0050,$0005	; 2766a
	dc.w	$00d2,$0032,$0032,$0032,$00d2,$0032,$0032,$0032	; 2767a
	dc.w	$00aa,$001e,$003c,$001e             	; 2768a

; As above
class_italy:
	dc.w	$00c8,$0064,$005a,$0010,$00dc,$005a,$005a,$0010	; 27692
	dc.w	$00dc,$005a,$005a,$0010,$00a0,$0028,$005a,$001e	; 276a2
	dc.w	$00dc,$005a,$005a,$0010,$00dc,$005a,$0028,$0010	; 276b2
	dc.w	$00b4,$0028,$0028,$001e,$00be,$0028,$0028,$001e	; 276c2
	dc.w	$00a0,$0028,$005a,$001e,$00be,$0028,$005a,$001e	; 276d2
	dc.w	$00b4,$0028,$0028,$0028             	; 276e2

; As above
class_argentina:
	dc.w	$00be,$0050,$001e,$0010,$00a0,$001e,$001e,$0010	; 276ea
	dc.w	$00b4,$001e,$001e,$0010,$00af,$0028,$001e,$0014	; 276fa
	dc.w	$00a5,$0028,$001e,$0014,$00aa,$0028,$001e,$0014	; 2770a
	dc.w	$00d2,$0050,$0050,$001e,$00d2,$005a,$0050,$001e	; 2771a
	dc.w	$00e6,$005a,$0050,$001e,$00d7,$0046,$005a,$0010	; 2772a
	dc.w	$00d2,$0050,$0050,$0032             	; 2773a

; As above
class_west_germany:
	dc.w	$00c8,$0055,$0028,$005a,$00be,$0028,$001e,$0050	; 27742
	dc.w	$00d2,$003c,$0028,$005f,$00c3,$0032,$0032,$0050	; 27752
	dc.w	$00b4,$001e,$0028,$005a,$00dc,$0032,$001e,$0046	; 27762
	dc.w	$00d2,$0050,$0028,$005a,$00c3,$0032,$0032,$005f	; 27772
	dc.w	$00b9,$002d,$0028,$005f,$00e1,$0037,$0028,$005f	; 27782
	dc.w	$00d5,$0036,$0032,$005f             	; 27792

; As above
class_holland:
	dc.w	$00be,$0055,$0050,$0000,$00b4,$0050,$005a,$0004	; 2779a
	dc.w	$00c3,$0046,$0046,$0004,$00b9,$0046,$0050,$0004	; 277aa
	dc.w	$00c8,$0050,$003c,$0004,$00b9,$005f,$0032,$0000	; 277ba
	dc.w	$00cd,$005a,$005a,$0000,$00c8,$005a,$0046,$0000	; 277ca
	dc.w	$00cc,$005f,$003c,$0000,$00b8,$005f,$003c,$0000	; 277da
	dc.w	$00be,$005a,$0046,$0000             	; 277ea

; As above
class_ussr:
	dc.w	$00c8,$0053,$0014,$0002,$00f5,$002d,$001e,$0002	; 277f2
	dc.w	$00eb,$002d,$0023,$000c,$00f0,$0037,$001e,$0002	; 27802
	dc.w	$00eb,$0028,$0014,$000c,$00e6,$003c,$0019,$0002	; 27812
	dc.w	$00f3,$0032,$0014,$0002,$00f8,$003c,$0014,$0002	; 27822
	dc.w	$00ff,$0028,$000f,$0002,$00fd,$0032,$0014,$0002	; 27832
	dc.w	$00f6,$003c,$0019,$0002             	; 27842

; As above
class_brazil:
	dc.w	$00b4,$005a,$005a,$001e,$00b9,$005a,$005a,$0028	; 2784a
	dc.w	$00be,$005a,$005a,$0014,$00b9,$005a,$005a,$0046	; 2785a
	dc.w	$00bc,$005a,$005a,$000a,$00b7,$005a,$005a,$0014	; 2786a
	dc.w	$00bc,$005a,$005a,$0019,$00b6,$005a,$005a,$001e	; 2787a
	dc.w	$00d2,$0064,$005a,$001b,$00fa,$0064,$0046,$000a	; 2788a
	dc.w	$00b4,$005a,$005a,$0021             	; 2789a

; Two characters for each number, 0-11
player_number_text:
	dc.b	' 0 1 2 3 4 5 6 7 8 91011',0        	; 278a2
	dc.b	$00                                 	; 278bb

; Scoreboard picture, 4 planes
file_scoreboard:
	dc.b	'SCOREBOA.IFF',0                    	; 278bc

; Title picture, 5 planes
file_title:
	dc.b	'TITLE',0                           	; 278c9
	dc.b	$00                                 	; 278cf

; 16 x black, to fade out
black_palette:
	dcb.b	32,0                                	; 278d0

; Which end: up pitch, down pitch
menu_toss:
	dc.w	$0000,$0001,$0005,$0102,$0022,$01ff,$0608,$ff07	; 278f0
	dc.w	$0900                               	; 27900

; 4-2-4, 4-3-3, 4-4-2, 5-3-2
menu_formation:
	dc.w	$0000,$0002,$0003,$0102,$0015,$0304,$0614,$0407	; 27902
	dc.w	$1e0e,$0629,$0e07,$2a00,$0000,$0fff,$000c,$0fa0	; 27912
	dc.w	$0fff,$0fff,$0fff,$0fff,$0fff,$0fff,$0fff,$0fff	; 27922
	dc.w	$0fff,$0fff,$0fff,$0fff             	; 27932

; 16 pointers. Each referee: booking.w, added after a yellow, added after a let-off, chance % of giving the foul, name. Card if rnd(booking) <= the offender's running total, so a bigger first number means a softer referee
referee_table:
	dc.l	referee_r_j_fernandez                           	; 2793a
	dc.l	referee_f_zappa                           	; 2793e
	dc.l	referee_j_daniels                           	; 27942
	dc.l	referee_s_screech                           	; 27946
	dc.l	referee_t_blackman                           	; 2794a
	dc.l	referee_c_winchester                           	; 2794e
	dc.l	referee_d_morgan                           	; 27952
	dc.l	referee_t_boylan                           	; 27956
	dc.l	referee_n_rajah                           	; 2795a
	dc.l	referee_a_elsdon                           	; 2795e
	dc.l	referee_j_martyn                           	; 27962
	dc.l	referee_m_taylor                           	; 27966
	dc.l	referee_r_harper                           	; 2796a
	dc.l	referee_e_boylan                           	; 2796e
	dc.l	referee_s_baker                           	; 27972
	dc.l	referee_a_dent                           	; 27976

; Limit, + after a card, + after a let-off, % of fouls given, name
referee_r_j_fernandez:
	dc.b	$00,$0f,$00,$06,$00,$04,$00         	; 2797a
	dc.b	'PR.J. FERNANDEZ',0                 	; 27981
	dc.b	$00                                 	; 27991

; Limit 20, + 20 after a card, + 10 after a let-off, gives 85% of fouls
referee_f_zappa:
	dc.b	$00,$14,$00,$14,$00,$0a,$00         	; 27992
	dc.b	'UF. ZAPPA',0                       	; 27999
	dc.b	$00                                 	; 279a3

; Limit 5, + 3 after a card, + 0 after a let-off, gives 30% of fouls
referee_j_daniels:
	dc.w	$0005,$0003,$0000,$001e             	; 279a4
	dc.b	'J. DANIELS',0                      	; 279ac
	dc.b	$00                                 	; 279b7

; Limit 1, + 0 after a card, + 0 after a let-off, gives 40% of fouls
referee_s_screech:
	dc.b	$00,$01,$00,$00,$00,$00,$00         	; 279b8
	dc.b	'(S. SCREECH',0                     	; 279bf
	dc.b	$00                                 	; 279cb

; Limit 20, + 10 after a card, + 0 after a let-off, gives 90% of fouls
referee_t_blackman:
	dc.b	$00,$14,$00,$0a,$00,$00,$00         	; 279cc
	dc.b	'ZT. BLACKMAN',0                    	; 279d3

; Limit 5, + 3 after a card, + 3 after a let-off, gives 10% of fouls
referee_c_winchester:
	dc.w	$0005,$0003,$0003,$000a             	; 279e0
	dc.b	'C. WINCHESTER',0                   	; 279e8

; Limit 10, + 5 after a card, + 2 after a let-off, gives 70% of fouls
referee_d_morgan:
	dc.b	$00,$0a,$00,$05,$00,$02,$00         	; 279f6
	dc.b	'FD. MORGAN',0                      	; 279fd

; Limit 20, + 2 after a card, + 2 after a let-off, gives 30% of fouls
referee_t_boylan:
	dc.w	$0014,$0002,$0002,$001e             	; 27a08
	dc.b	'T. BOYLAN',0                       	; 27a10

; Limit 15, + 4 after a card, + 4 after a let-off, gives 60% of fouls
referee_n_rajah:
	dc.b	$00,$0f,$00,$04,$00,$04,$00         	; 27a1a
	dc.b	'<N. RAJAH',0                       	; 27a21
	dc.b	$00                                 	; 27a2b

; Limit 10, + 3 after a card, + 2 after a let-off, gives 80% of fouls
referee_a_elsdon:
	dc.b	$00,$0a,$00,$03,$00,$02,$00         	; 27a2c
	dc.b	'PA. ELSDON',0                      	; 27a33

; Limit 30, + 10 after a card, + 5 after a let-off, gives 100% of fouls
referee_j_martyn:
	dc.b	$00,$1e,$00,$0a,$00,$05,$00         	; 27a3e
	dc.b	'dJ. MARTYN',0                      	; 27a45

; Limit 17, + 2 after a card, + 1 after a let-off, gives 75% of fouls
referee_m_taylor:
	dc.b	$00,$11,$00,$02,$00,$01,$00         	; 27a50
	dc.b	'KM. TAYLOR',0                      	; 27a57

; Limit 20, + 20 after a card, + 7 after a let-off, gives 60% of fouls
referee_r_harper:
	dc.b	$00,$14,$00,$14,$00,$07,$00         	; 27a62
	dc.b	'<R. HARPER',0                      	; 27a69

; Limit 1, + 0 after a card, + 0 after a let-off, gives 100% of fouls
referee_e_boylan:
	dc.b	$00,$01,$00,$00,$00,$00,$00         	; 27a74
	dc.b	'dE. BOYLAN',0                      	; 27a7b

; Limit 20, + 6 after a card, + 3 after a let-off, gives 80% of fouls
referee_s_baker:
	dc.b	$00,$14,$00,$06,$00,$03,$00         	; 27a86
	dc.b	'PS. BAKER',0                       	; 27a8d
	dc.b	$00                                 	; 27a97

; Limit 25, + 7 after a card, + 7 after a let-off, gives 90% of fouls
referee_a_dent:
	dc.b	$00,$19,$00,$07,$00,$07,$00         	; 27a98
	dc.b	'ZA. DENT',0                        	; 27a9f

; 14 bytes each. The heading strip of the league screen: English is in MAINLEAGUE itself, so this starts with Dutch
files_topleague:
	dc.b	'topleague.dut',0                   	; 27aa8
	dc.b	'topleague.fre',0                   	; 27ab6
	dc.b	'topleague.ger',0                   	; 27ac4
	dc.b	'topleague.ita',0                   	; 27ad2

; 11 bytes each, one per language. Button strip with MODIFY, LOAD, DONE
files_lmenu1:
	dc.b	'LMENU1.ENG',0                      	; 27ae0
	dc.b	'LMENU1.DUT',0                      	; 27aeb
	dc.b	'LMENU1.FRE',0                      	; 27af6
	dc.b	'LMENU1.GER',0                      	; 27b01
	dc.b	'LMENU1.ITA',0                      	; 27b0c

; Button strip while modifying
files_lmenu2:
	dc.b	'LMENU2.ENG',0                      	; 27b17
	dc.b	'LMENU2.DUT',0                      	; 27b22
	dc.b	'LMENU2.FRE',0                      	; 27b2d
	dc.b	'LMENU2.GER',0                      	; 27b38
	dc.b	'LMENU2.ITA',0                      	; 27b43

; Button strip between matches
files_lmenu3:
	dc.b	'LMENU3.ENG',0                      	; 27b4e
	dc.b	'LMENU3.DUT',0                      	; 27b59
	dc.b	'LMENU3.FRE',0                      	; 27b64
	dc.b	'LMENU3.GER',0                      	; 27b6f
	dc.b	'LMENU3.ITA',0                      	; 27b7a

; League screen
file_mainleague:
	dc.b	'MAINLEAGUE',0                      	; 27b85

; Format of button lists: docs/DATA.md
buttons_league:
	dc.w	$0000,$0002,$0006,$00d6,$0058,$0015,$000e,$005e	; 27b90
	dc.w	$00d6,$0082,$0015,$000e,$00e0,$00d6,$0057,$0015	; 27ba0
	dc.w	$000e                               	; 27bb0

; Eight teams and the way out
buttons_modify:
	dc.w	$0001,$0008,$0006,$0053,$0132,$0010,$0005,$0006	; 27bb2
	dc.w	$0063,$0132,$0010,$0005,$0006,$0073,$0132,$0010	; 27bc2
	dc.w	$0005,$0006,$0083,$0132,$0010,$0005,$0006,$0093	; 27bd2
	dc.w	$0132,$0010,$0005,$0006,$00a3,$0132,$0010,$0005	; 27be2
	dc.w	$0006,$00b3,$0132,$0010,$0005,$0006,$00c3,$0132	; 27bf2
	dc.w	$0010,$0005,$0006,$00d6,$0131,$0015,$000e	; 27c02

; Three buttons
buttons_match:
	dc.w	$0000,$0002,$0006,$00d6,$0064,$0015,$000e,$006a	; 27c10
	dc.w	$00d6,$0068,$0015,$000e,$00d2,$00d6,$0065,$0015	; 27c20
	dc.w	$000e                               	; 27c30

; x of played, won, drawn, lost, points and the player's name for the six columns
league_columns:
	dc.w	$009e,$00b7,$00cf,$00e7,$00ff,$0123 	; 27c32

; 56 matches: home, away. 14 rounds of 4, everyone plays everyone twice
fixtures:
	dc.w	$0000,$0001,$0002,$0003,$0004,$0005,$0006,$0007	; 27c3e
	dc.w	$0000,$0002,$0001,$0003,$0004,$0006,$0005,$0007	; 27c4e
	dc.w	$0000,$0003,$0001,$0002,$0004,$0007,$0005,$0006	; 27c5e
	dc.w	$0000,$0004,$0001,$0005,$0002,$0006,$0003,$0007	; 27c6e
	dc.w	$0000,$0005,$0001,$0006,$0002,$0007,$0003,$0004	; 27c7e
	dc.w	$0000,$0006,$0001,$0007,$0002,$0004,$0003,$0005	; 27c8e
	dc.w	$0000,$0007,$0001,$0004,$0002,$0005,$0003,$0006	; 27c9e
	dc.w	$0007,$0006,$0005,$0004,$0003,$0002,$0001,$0000	; 27cae
	dc.w	$0007,$0005,$0006,$0004,$0003,$0001,$0002,$0000	; 27cbe
	dc.w	$0006,$0005,$0007,$0004,$0002,$0001,$0003,$0000	; 27cce
	dc.w	$0007,$0003,$0006,$0002,$0005,$0001,$0004,$0000	; 27cde
	dc.w	$0004,$0003,$0007,$0002,$0006,$0001,$0005,$0000	; 27cee
	dc.w	$0005,$0003,$0004,$0002,$0007,$0001,$0006,$0000	; 27cfe
	dc.w	$0006,$0003,$0005,$0002,$0004,$0001,$0007,$0000	; 27d0e

; Shirt colours of the eight countries
league_colours:
	dc.w	$080a,$0fff,$000f,$00be,$0999,$0f80,$0e00,$0fc0	; 27d1e

; One list per language
country_names:
	dc.l	countries_english                           	; 27d2e
	dc.l	countries_dutch                           	; 27d32
	dc.l	countries_french                           	; 27d36
	dc.l	countries_german                           	; 27d3a
	dc.l	countries_italian                           	; 27d3e

; Eight names, each ending with a 0
countries_english:
	dc.b	'FRANCE',0                          	; 27d42
	dc.b	'ENGLAND',0                         	; 27d49
	dc.b	'ITALY',0                           	; 27d51
	dc.b	'ARGENTINA',0                       	; 27d57
	dc.b	'WEST GERMANY',0                    	; 27d61
	dc.b	'HOLLAND',0                         	; 27d6e
	dc.b	'USSR',0                            	; 27d76
	dc.b	'BRAZIL',0                          	; 27d7b

; The same in Dutch
countries_dutch:
	dc.b	'FRANKRIJK',0                       	; 27d82
	dc.b	'ENGELAND',0                        	; 27d8c
	dc.b	'ITALIE',0                          	; 27d95
	dc.b	'ARGENTINIE',0                      	; 27d9c
	dc.b	'W. DUITSLAND',0                    	; 27da7
	dc.b	'NEDERLAND',0                       	; 27db4
	dc.b	'RUSLAND',0                         	; 27dbe
	dc.b	'BRAZILIE',0                        	; 27dc6

; The same in French
countries_french:
	dc.b	'FRANCE',0                          	; 27dcf
	dc.b	'ANGLETERRE',0                      	; 27dd6
	dc.b	'ITALIE',0                          	; 27de1
	dc.b	'ARGENTINE',0                       	; 27de8
	dc.w	$5246,$4100                         	; 27df2
	dc.b	'PAYS-BAS',0                        	; 27df6
	dc.b	'URSS',0                            	; 27dff
	dc.b	'BRESIL',0                          	; 27e04

; The same in German
countries_german:
	dc.b	'FRANKREICH',0                      	; 27e0b
	dc.b	'ENGLAND',0                         	; 27e16
	dc.b	'ITALIEN',0                         	; 27e1e
	dc.b	'ARGENTINIEN',0                     	; 27e26
	dc.b	'DEUTSCHLAND',0                     	; 27e32
	dc.b	'NIEDERLANDE',0                     	; 27e3e
	dc.b	'UDSSR',0                           	; 27e4a
	dc.b	'BRASILIEN',0                       	; 27e50

; The same in Italian
countries_italian:
	dc.b	'FRANCIA',0                         	; 27e5a
	dc.b	'INGHILTERRA',0                     	; 27e62
	dc.b	'ITALIA',0                          	; 27e6e
	dc.b	'ARGENTINA',0                       	; 27e75
	dc.b	'GERMANIA OVEST',0                  	; 27e7f
	dc.b	'OLANDA',0                          	; 27e8e
	dc.b	'RUSSIA',0                          	; 27e95
	dc.b	'BRASILE',0                         	; 27e9c
