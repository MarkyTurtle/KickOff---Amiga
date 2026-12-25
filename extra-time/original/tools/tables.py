"""Extra Time: which addresses are data, and how the source is split (used by kick-off/original/tools/gen_main.py)."""
import os
POINTERS = {}     # the author's address table says it all
TITLE = 'KICK OFF: EXTRA TIME (Dino Dini, Anco 1989, version 2.2)'
CODE_END = 0x27e5a
RELOCS = os.path.join(os.path.dirname(os.path.abspath(__file__)),'../data/disk/deleted_kick-off_relocs.bin')
FILES = [
 (0x1b000,'frontend/menus.s','program header, start-up, main menu, single game, options, team stats, wind'),
 (0x1be60,'frontend/scoreboard.s','menu scoreboard screen, menu selection, toss, referee and formation screens'),
 (0x1cc60,'frontend/league.s','league competition: tables, fixtures, results, load and save'),
 (0x1dcc0,'engine/match.s','engine entry points and the 50 Hz match loop'),
 (0x1ded4,'engine/sprites.s','XOR player and ball drawing, sprite sheet loading'),
 (0x1e164,'engine/text.s','fonts, strings, numbers'),
 (0x1e7be,'engine/scroll.s','scrolling, tiles, display set-up, camera'),
 (0x1f390,'engine/ball.s','ball physics, posts, goal and out-of-play detection'),
 (0x1fd40,'engine/teams.s','team set-up, formations, per-team update'),
 (0x201ee,'engine/players.s','player state machine (45 states), computer and joystick control'),
 (0x21c10,'engine/kicks.s','directions, choosing and making passes, shots, throws, corners, player selection'),
 (0x22c90,'engine/radar.s','radar'),
 (0x22fb8,'engine/input.s','corner selector, joysticks'),
 (0x2320a,'engine/rules.s','match phases: kick-off, goals, fouls, cards, throw-ins, corners, half time'),
 (0x24808,'engine/panel.s','bottom panel: clock, score, messages, player number'),
 (0x24bec,'engine/animate.s','player movement, animation, tackles and fouls'),
 (0x25ffc,'engine/sound.s','sound effects, four channels, audio interrupt'),
 (0x269fc,'engine/keeper.s','goalkeeper states'),
 (0x27a38,'amiga/system.s','DOS calls, screens, IFF unpacking, keyboard, random numbers'),
 (0x27e5a,'data/frontend_data.s','menus, team classes, referees, file names, fixtures, countries'),
 (0x28d50,'amiga/floppy.s','raw floppy driver for league saves'),
 (0x295c6,'data/engine_vars.s','floppy variables, two disk checks, left-over data, shared game block'),
 (0x2a352,'data/text.s','the five languages'),
 (0x2bf12,'data/match_data.s','file names, copper lists, animation, formation and sound tables'),
 (0x2cdb2,'data/vars.s','variables stored in the file'),
]
