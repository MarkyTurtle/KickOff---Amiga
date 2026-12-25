"""Address tables inside data: start -> number of longwords. Everything else in data stays a number."""
POINTERS = {0x1fbf6:44, 0x1fd16:44, 0x23498:36, 0x25f28:54, 0x27270:5, 0x2739a:14, 0x2793a:16,
            0x27d2e:5, 0x28d38:3, 0x28ede:330, 0x2ad54:6}

TITLE = 'KICK OFF (Dino Dini, Anco 1989, version 1.1)'
CODE_END = 0x2721a      # data from here on
RELOCS = None           # file with the author's address table, if it is to say what is an address

# (first address, file, what it holds). A file starts at the first item at or after its address.
FILES = [
 (0x1b000,'frontend/menus.s','program header, start-up, main menu, single game, options, team stats, wind'),
 (0x1bb5a,'frontend/scoreboard.s','menu scoreboard screen, menu selection, toss, referee and formation screens'),
 (0x1c660,'frontend/league.s','league competition: tables, fixtures, results, load and save'),
 (0x1d628,'engine/match.s','engine entry points and the 50 Hz match loop'),
 (0x1d830,'engine/sprites.s','XOR player and ball drawing, sprite sheet loading'),
 (0x1dac0,'engine/text.s','fonts, strings, numbers'),
 (0x1e1be,'engine/scroll.s','scrolling, tiles, display set-up, camera'),
 (0x1ed88,'engine/ball.s','ball physics, posts, goal and out-of-play detection'),
 (0x1f708,'engine/teams.s','team set-up, formations, per-team update'),
 (0x1fb70,'engine/players.s','player state machine (44 states), computer and joystick control'),
 (0x214a8,'engine/kicks.s','directions, choosing and making passes, shots, throws, corners, player selection'),
 (0x2244c,'engine/radar.s','radar'),
 (0x22774,'engine/input.s','corner selector, joysticks'),
 (0x229b0,'engine/rules.s','match phases: kick-off, goals, fouls, cards, throw-ins, corners, half time'),
 (0x23f02,'engine/panel.s','bottom panel: clock, score, messages, player number'),
 (0x242dc,'engine/animate.s','player movement, animation, tackles and fouls'),
 (0x254f4,'engine/sound.s','sound effects, four channels, audio interrupt'),
 (0x25ef4,'engine/keeper.s','goalkeeper states'),
 (0x26df8,'amiga/system.s','DOS calls, screens, IFF unpacking, keyboard, random numbers'),
 (0x2721a,'data/frontend_data.s','menus, team classes, referees, file names, fixtures, countries'),
 (0x27ea4,'amiga/floppy.s','raw floppy driver for league saves'),
 (0x2871a,'data/engine_vars.s','floppy variables, left-over data, shared game block'),
 (0x28ede,'data/text.s','the five languages'),
 (0x2a2b0,'data/match_data.s','file names, copper lists, animation, formation and sound tables'),
 (0x2aec0,'data/vars.s','variables stored in the file'),
]
