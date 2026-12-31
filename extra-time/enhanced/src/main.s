; KICK OFF: EXTRA TIME (Dino Dini, Anco 1989) - enhanced version, on one disk.
; A normal AmigaDOS program: AmigaDOS loads it, relocates it, and finds the memory for it.
;
;   program      code and data           any memory
;   copper_menu  menu copper list        chip
;   match_dma    sprites, copper list    chip
;   chip_heap    graphics and sound      chip    HEAP_SIZE
;   disk_dma     disk buffer             chip    DOS_WORKSPACE
;   stack        stack, formations       any
;
; Labels such as loc_1b8a6 are steps inside a routine, and keep the address they have in the original Extra Time.
; Every routine says above it what it does. How to read the source: kick-off/original/docs/SOURCE.md
; The start-up, the file code and the disk code are the enhanced Kick Off's: ../../kick-off/enhanced/src.

HEAP_SIZE	equ	292312+1024	; as in Kick Off: the game never checks
STACK_SIZE	equ	4096
DOS_WORKSPACE	equ	$4d00		; for dosio, chip memory
PROGRAM_DISK_1	equ	'EXTR'		; build_disk.py signs block 2 with this
PROGRAM_DISK_2	equ	'A TI'
	include	"pack_sizes.i"		; made by tools/pack_files.py

	include	"structs.i"		; records: player, team, league row ...
	include	"hardware.i"		; registers, library calls

	section	program,code
	include	"game/amiga/startup.s"	; new: take over the machine, whichever it is
	include	"game/frontend/menus.s"	; start-up, main menu, single game, options, team stats, wind
	include	"game/frontend/scoreboard.s"	; menu scoreboard screen, menu selection, toss, referee and formation screens
	include	"game/frontend/features.s"	; new: the ENHANCEMENTS menu
	include	"game/frontend/league.s"	; league competition: tables, fixtures, results, load and save
	include	"game/engine/match.s"	; engine entry points and the 50 Hz match loop
	include	"game/engine/sprites.s"	; XOR player and ball drawing, sprite sheet loading
	include	"game/engine/text.s"	; fonts, strings, numbers
	include	"game/engine/scroll.s"	; scrolling, tiles, display set-up, camera
	include	"game/engine/ball.s"	; ball physics, posts, goal and out-of-play detection
	include	"game/engine/teams.s"	; team set-up, formations, per-team update
	include	"game/engine/players.s"	; player state machine (45 states), computer and joystick control
	include	"game/engine/kicks.s"	; directions, choosing and making passes, shots, throws, corners, player selection
	include	"game/engine/radar.s"	; radar
	include	"game/engine/input.s"	; corner selector, joysticks
	include	"game/engine/rules.s"	; match phases: kick-off, goals, fouls, cards, throw-ins, corners, half time
	include	"game/engine/panel.s"	; bottom panel: clock, score, messages, player number
	include	"game/engine/animate.s"	; player movement, animation, tackles and fouls
	include	"game/engine/sound.s"	; sound effects, four channels, audio interrupt
	include	"game/engine/keeper.s"	; goalkeeper states
	include	"game/amiga/files.s"	; new: files, from memory or from an AmigaDOS disk
	include	"game/amiga/system.s"	; screens, IFF unpacking, keyboard, random numbers
	include	"game/data/frontend_data.s"	; menus, team classes, referees, file names, fixtures, countries
	include	"game/data/engine_vars.s"	; floppy variables, left-over data, shared game block
	include	"game/data/features_data.s"	; new: switches and texts of the ENHANCEMENTS menu
	include	"game/data/text.s"	; the five languages
	include	"game/data/match_data.s"	; file names, copper lists, animation, formation and sound tables
	include	"game/data/vars.s"	; variables stored in the file

	section	chip_heap,bss_c
chip_heap:
	ds.b	HEAP_SIZE

	section	disk_dma,bss_c
dos_workspace:
	ds.b	DOS_WORKSPACE

	section	stack,bss
formations:
	ds.b	FORMATION_PACK_SIZE
tactic_buffer:
	ds.b	1024
	cnop	0,4
stack:
	ds.b	STACK_SIZE
stack_top:
