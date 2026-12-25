; engine_vars.s - floppy variables, left-over data, shared game block


; Not used here: belonged to the original's loader
disk_unit:
	dc.w	$0000                               	; 2871a

; Not used here: belonged to the original's loader
disk_sectors_left:
	dc.w	$0000                               	; 2871c

; Not used here: belonged to the original's loader
disk_write_flag:
	dc.w	$0000                               	; 2871e

; Not used here: belonged to the original's loader
disk_sector_data:
	dc.w	$0000,$0000                         	; 28720

; Not used here: belonged to the original's loader
disk_raw_track:
	dc.w	$0000,$0000                         	; 28724

; Not used here: belonged to the original's loader
disk_track:
	dc.w	$0000                               	; 28728

; Not used here: belonged to the original's loader
disk_first_sector:
	dc.w	$0000                               	; 2872a

; Not used here: belonged to the original's loader
disk_unit_track:
	dc.w	$ffff,$ffff,$ffff,$ffff             	; 2872c

; Copy-protection code, left as plain bytes. Nothing in this program refers to it
disk_check_leftover:
	dc.w	$6000,$00ba,$0000,$0000             	; 28734
	dcb.b	162,0                               	; 2873c
	dc.w	$ffff,$ffff,$0000,$0001,$0000,$0000,$0000,$0000	; 287de
	dc.w	$0000,$2f0e,$4dfa,$ff8a,$48d6,$ffff,$4dee,$0040	; 287ee
	dc.w	$2d5f,$fff8,$2039,$0000,$0010,$487a,$000a,$23df	; 287fe
	dc.w	$0000,$0010,$4afc,$23c0,$0000,$0010,$4cf9,$00ff	; 2880e
	dc.w	$0000,$0008,$48d6,$00ff,$41fa,$007e,$23c8,$0000	; 2881e
	dc.w	$0010,$4afc,$d503,$ffe1,$601e,$2ac6,$b539,$9f83	; 2882e
	dc.w	$007c,$4acc,$d533,$ff89,$6076,$2ad6,$b529,$9fab	; 2883e
	dc.w	$0054,$4a84,$d57b,$0049,$9fb6,$2a82,$b57d,$6047	; 2884e
	dc.w	$ffb8,$4a98,$d567,$0071,$9f8e,$2ab6,$b549,$6063	; 2885e
	dc.w	$ff9c,$b554,$2aab,$ff81,$607e,$d5c0,$4a3f,$9f87	; 2886e
	dc.w	$0078,$4a7e,$d581,$ff81,$607e,$d5cc,$4a33,$603b	; 2887e
	dc.w	$ffc4,$4a06,$d5f9,$ffe9,$6016,$d5e8,$4a17,$601f	; 2888e
	dc.w	$ffe0,$4a3e,$d5c1,$fff5,$48e7,$80c0,$41fa,$0034	; 2889e
	dc.w	$23c8,$0000,$0024,$41fa,$0454,$23c8,$0000,$0020	; 288ae
	dc.w	$06af,$0000,$0002,$000e,$002f,$0007,$000c,$086f	; 288be
	dc.w	$0007,$000c,$43fa,$ff14,$671a,$2051,$20a9,$0004	; 288ce
	dc.w	$6026,$027c,$f8ff,$48e7,$80c0,$43fa,$fefe,$2051	; 288de
	dc.w	$20a9,$0004,$206f,$000e,$2288,$2350,$0004,$2028	; 288ee
	dc.w	$fffc,$4680,$4840,$b190,$4cdf,$0301,$4e73,$f076	; 288fe
	dc.w	$fce0,$40e6,$0f89,$0008,$ba0d,$0eae,$8156,$0ca9	; 2890e
	dc.w	$c14e,$ec3b,$3105,$9f32,$ec32,$73cd,$60df,$059a	; 2891e
	dc.w	$051a,$00b6,$05da,$061a,$069a,$051a,$00f0,$bcf5	; 2892e
	dc.w	$0465,$b933,$4316,$dde9,$4654,$deab,$2184,$aa7d	; 2893e
	dc.w	$0600,$9e9f,$209a,$041b,$8be1,$151e,$fb2c,$22d3	; 2894e
	dc.w	$ad28,$33d7,$ddec,$0013,$dfef,$414c,$d551,$5aa8	; 2895e
	dc.w	$c457,$2a1c,$f7e0,$694f,$fd66,$0e09,$c4df,$6220	; 2896e
	dc.w	$fb11,$0846,$d3b0,$7274,$0004,$993f,$6a68,$979e	; 2897e
	dc.w	$6e20,$0008,$994d,$6a1a,$bc98,$6d70,$000c,$9943	; 2898e
	dc.w	$14b9,$c90e,$e668,$fa0f,$5439,$e66d,$5a68,$55d4	; 2899e
	dc.w	$7b82,$a58b,$6e4e,$7a4f,$e4b0,$93b3,$0d4c,$1a83	; 289ae
	dc.w	$c546,$0ca9,$9356,$39a1,$56df,$c230,$fd33,$a944	; 289be
	dc.w	$d67a,$99b9,$56b8,$c443,$4bbc,$fa36,$7536,$c4bc	; 289ce
	dc.w	$4d40,$d3bf,$3ad1,$a30a,$28f5,$b60a,$5d25,$c4c6	; 289de
	dc.w	$7ac3,$5f92,$d46f,$1baa,$a10f,$3ff0,$e4fd,$7d20	; 289ee
	dc.w	$d315,$e4f6,$2f33,$d108,$4ff7,$d17e,$4f81,$b174	; 289fe
	dc.w	$0f71,$4dac,$b403,$f08f,$0d20,$4bff,$e5cb,$0d1b	; 28a0e
	dc.w	$82e4,$336e,$8476,$9ddb,$0374,$d88b,$0763,$bb66	; 28a1e
	dc.w	$265e,$3a29,$f5e7,$d1a1,$0c5e,$d3a0,$4d39,$d53c	; 28a2e
	dc.w	$0443,$cbac,$8113,$7cac,$6106,$f817,$25a0,$9007	; 28a3e
	dc.w	$1df3,$c214,$5ceb,$e202,$2f3d,$810b,$e20b,$512b	; 28a4e
	dc.w	$7df3,$cc79,$7b61,$e20c,$3ff3,$b403,$ae6d,$b202	; 28a5e
	dc.w	$1c37,$ae68,$1d48,$e3ce,$5244,$e55c,$7c31,$cb8e	; 28a6e
	dc.w	$1071,$9d81,$87f6,$9b9b,$0168,$f697,$6466,$fd93	; 28a7e
	dc.w	$0aac,$9b98,$0463,$f35c,$6467,$ca51,$f34b,$406b	; 28a8e
	dc.w	$35a8,$8422,$333a,$b297,$6f20,$d126,$4db7,$f000	; 28a9e
	dc.w	$3ebf,$b236,$2cc9,$c0ac,$0e2f,$9336,$0024,$de92	; 28aae
	dc.w	$6ce9,$a26a,$476d,$009e,$ce1d,$2d92,$009e,$ce1d	; 28abe
	dc.w	$527d,$0096,$ce15,$ad80,$009c,$9e63,$526f,$9cec	; 28ace
	dc.w	$659c,$009e,$b5e1,$06c1,$fc7f,$4df5,$f8f6,$4a39	; 28ade
	dc.w	$00bf,$dd00,$0839,$0004,$00bf,$dd00,$67f6,$317c	; 28aee
	dc.w	$8000,$0024,$317c,$8000,$0024,$7200,$243c,$0006	; 28afe
	dc.w	$1a80,$5382,$672a,$1028,$001a,$0800,$0004,$67f2	; 28b0e
	dc.w	$7431,$5281,$3028,$001a,$6af8,$12c0,$51ca,$fff4	; 28b1e
	dc.w	$343c,$03cd,$5281,$3028,$001a,$6af8,$51ca,$fff6	; 28b2e
	dc.w	$3028,$001e,$317c,$0002,$009c,$317c,$4000,$0024	; 28b3e
	dc.w	$0800,$0001,$661a,$7200,$6016,$8a91,$8a44,$8a45	; 28b4e
	dc.w	$8a51,$8912,$8911,$8914,$8915,$8944,$8945,$8951	; 28b5e
	dc.w	$2001,$4afc,$fb76,$7676,$8108,$048e,$9a7f,$45bc	; 28b6e
	dc.w	$fb78,$27c0,$b93f,$05d7,$9a3e,$173e,$a938,$657e	; 28b7e
	dc.w	$d100,$3e7e,$f1bb,$d2b1,$7bce,$85b0,$6ace,$db44	; 28b8e
	dc.w	$6542,$958e,$e001,$3fc2,$6a71,$061a,$f1f5,$958b	; 28b9e
	dc.w	$0d72,$a10d,$3404,$858e,$0a71,$bbfb,$0ce3,$898e	; 28bae
	dc.w	$4c73,$d28c,$76af,$8b15,$2d0c,$b5ff,$7a3a,$2ee5	; 28bbe
	dc.w	$b01a,$85ff,$4201,$d7f6,$4909,$bdc0,$2417,$a3e8	; 28bce
	dc.w	$e653,$7ea2,$ec5b,$72d4,$dfaf,$40a4,$de3d,$7246	; 28bde
	dc.w	$ed57,$73a8,$8d17,$42d2,$77bb,$6b0c,$d509,$73a6	; 28bee
	dc.w	$bddd,$2af6,$a509,$1629,$d537,$64bd,$780a,$c60f	; 28bfe
	dc.w	$6092,$ad5d,$39f0,$887a,$3f62,$be0f,$39a5,$ce63	; 28c0e
	dc.w	$41f4,$00bf,$e001,$78f2,$e60d,$1fd4,$b1e7,$e602	; 28c1e
	dc.w	$6902,$f6e7,$3922,$6d53,$71e4,$cfe1,$6908,$d487	; 28c2e
	dc.w	$301e,$bfb4,$d0cf,$6eca,$bbeb,$7494,$fb6b,$484b	; 28c3e
	dc.w	$8b75,$3aff,$b101,$2efc,$a503,$6ac6,$2a8b,$e74e	; 28c4e
	dc.w	$6ebf,$8779,$180e,$d100,$2efc,$e78e,$1e71,$d100	; 28c5e
	dc.w	$2f7c,$d483,$2efc,$9b02,$03f9,$f485,$64ff,$d102	; 28c6e
	dc.w	$48f9,$bf85,$2efc,$d980,$407a,$ac46,$26c0,$d100	; 28c7e
	dc.w	$263c,$d93f,$3503,$d97c,$d100,$0ec3,$2683,$0bb8	; 28c8e
	dc.w	$9473,$5bb6,$0f07,$c2c2,$5f77,$9f8a,$744c,$a037	; 28c9e
	dc.w	$d100,$2efd,$5fb7,$a648,$d101,$2f7c,$d483,$2efd	; 28cae
	dc.w	$9b03,$03f8,$f485,$64fe,$88c3,$0bc5,$d100,$0ec3	; 28cbe
	dc.w	$f43a,$05dc,$ce3c,$db4b,$7734,$ee37,$5fbd,$e1b8	; 28cce
	dc.w	$eb68,$3417,$8712,$1468,$fad8,$251e,$eb97,$0004	; 28cde
	dc.w	$ddfb,$63fe,$ffe3,$2f54,$9c03,$2900,$48f9,$00ff	; 28cee
	dc.w	$0000,$0008,$4cfa,$7fff,$fa78,$4e73,$4e75,$6466	; 28cfe
	dc.w	$303a                               	; 28d0e

; Name typed at LOAD and SAVE LEAGUE, up to 15 letters and a 0
league_file_name:
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 28d10
	dc.w	$0000,$0000,$0000,$0000,$0000,$0000,$0000	; 28d20
	dc.b	'A:\*.LGE',0                        	; 28d2e
	dc.b	$00                                 	; 28d37

; A6 base shared by front end and match engine
game_block:
	dc.l	engine_load                         	; 28d38
	dc.l	match_run                           	; 28d3c
	dc.l	fatal_exit                          	; 28d40

; called every frame with D0 = match phase, returns the phase to use. The front end installs a plain RTS
frame_hook:
	dc.w	$0000,$0000                         	; 28d44

; Address of the bitmap that is drawn into now
players_layer:
	dc.w	$0000,$0000                         	; 28d48

; 1 = PRACTICE SKILLS: one team, no whistle, no crowd
practice_mode:
	dc.w	$0000                               	; 28d4c

; Team record, 56 bytes: see docs/DATA.md
team_a:
	dcb.b	56,0                                	; 28d4e

; The same for the other team
team_b:
	dcb.b	56,0                                	; 28d86

; Goals of team A
score_a:
	dc.w	$0000                               	; 28dbe

; Goals of team B
score_b:
	dc.w	$0000                               	; 28dc0

; -> joystick1 or joystick2, 0 = computer plays the team
joystick_a:
	dc.w	$0000,$0000                         	; 28dc2

; The same for team B
joystick_b:
	dc.w	$0000,$0000                         	; 28dc6

; 0 = 4-2-4, 1 = 4-3-3, 2 = 4-4-2, 3 = 5-3-2
formation_a:
	dc.w	$0000                               	; 28dca

; The same for team B
formation_b:
	dc.w	$0000                               	; 28dcc

; Shirt colour, $RGB
colour_a:
	dc.w	$0000                               	; 28dce

; Shirt colour of team B
colour_b:
	dc.w	$0000                               	; 28dd0

; 0: team A defends the bottom goal (y = 1392) and attacks the top one. 1: the other way round
ends_swapped:
	dc.w	$0000                               	; 28dd2

; 0 = team A, 1 = team B
kick_off_team:
	dc.w	$0000                               	; 28dd4

; Frames played, counting on through the second half
match_clock:
	dc.w	$0000,$0000                         	; 28dd6

; match_clock at which this half ends
match_end_time:
	dc.w	$0000,$0000                         	; 28dda

; Frames lost to free kicks, added at the end of the half
injury_time:
	dc.w	$0000,$0000                         	; 28dde

; 0 = the clock stands still
clock_running:
	dc.w	$0000                               	; 28de2

; 1 = leave the match loop
match_over:
	dc.w	$0000                               	; 28de4

; Team that touched the ball last
last_team:
	dc.w	$0000,$0000                         	; 28de6

; The other one: gets the throw-in or corner
other_team:
	dc.w	$0000,$0000                         	; 28dea

; Player who touched the ball last
last_player:
	dc.w	$0000,$0000                         	; 28dee

; 1 = a foul has been given and not yet dealt with
foul_flag:
	dc.w	$0000                               	; 28df2

; Where the foul was
foul_x:
	dc.w	$0000                               	; 28df4

; See foul_x
foul_y:
	dc.w	$0000                               	; 28df6

; Gets the free kick
fouled_team:
	dc.w	$0000,$0000                         	; 28df8

; The other one
fouling_team:
	dc.w	$0000,$0000                         	; 28dfc

; Takes the free kick
fouled_player:
	dc.w	$0000,$0000                         	; 28e00

; Gets the card
fouling_player:
	dc.w	$0000,$0000                         	; 28e04

; 8 colours for the players' layer. Room for 16
player_palette:
	dcb.b	32,0                                	; 28e08

; Speed of the air, 16.16. A ball in the air is dragged towards it
wind_x:
	dc.w	$0000,$0000                         	; 28e28

; See wind_x
wind_y:
	dc.w	$0000,$0000                         	; 28e2c

; credited with a goal; if he is on the other side it is an own goal and nobody celebrates
last_kicker:
	dc.w	$0000,$0000                         	; 28e30

; 1 = PRACTICE PENALTIES
practice_penalties:
	dc.w	$0000                               	; 28e34

; Left over, never read: three palettes
old_palettes:
	dc.w	$0040,$0700,$0500,$0770,$0750,$0007,$0005	; 28e36
	dc.w	$0000,$0777,$0700,$0500,$0770,$0750,$0007,$0005	; 28e44
	dc.w	$0000,$0000,$0777,$0006,$0750,$0777,$0777,$0777	; 28e54
	dc.w	$0777,$0777,$0777,$0777,$0777,$0777,$0777,$0777	; 28e64
	dc.w	$0777,$0000,$0000,$0000             	; 28e74

; Left over, never read: (x, y) steps of one pixel, a 3 x 3 table for a joystick
old_direction_steps:
	dc.w	$0001,$ffff,$0000,$ffff             	; 28e7c
	dc.w	$ffff,$ffff,$0001,$0000,$0000,$0000,$ffff,$0000	; 28e84
	dc.w	$0001,$0001,$0000,$0001,$ffff,$0001 	; 28e94

; The first 256 lines of the player pictures
file_player_sheet1:
	dc.b	'FBGRAPH.NEW',0                     	; 28ea0

; The rest
file_player_sheet2:
	dc.b	'FBGRAPH2.NEW',0                    	; 28eac
	dc.b	$00,$00,$00                         	; 28eb9

; characters after A-Z and 0-9, in the order of the font sheet
font_symbols:
	dc.b	$28                                 	; 28ebc
	dc.b	$29                                 	; 28ebd
	dc.b	$2d                                 	; 28ebe
	dc.b	$3e                                 	; 28ebf
	dc.b	$3c                                 	; 28ec0
	dc.b	$75                                 	; 28ec1
	dc.b	$64                                 	; 28ec2
	dc.b	$6c                                 	; 28ec3
	dc.b	$72                                 	; 28ec4
	dc.b	$7c                                 	; 28ec5
	dc.b	$60                                 	; 28ec6
	dc.b	$27                                 	; 28ec7
	dc.b	'/\=?_.*!: #',0                     	; 28ec8

; All three fonts in one picture
file_fonts:
	dc.b	'FONTS.BL3',0                       	; 28ed4
