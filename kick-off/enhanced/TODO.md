# To do

What has been done is in [ENHANCEMENTS.md](ENHANCEMENTS.md). When something here is finished it moves there.

## Now

- [x] **Extra Time on one disk** (`ExtraTime_enhanced.adf`): tested by Mark in WinUAE, 27 December 2026

Nothing is waiting for a test in Kick Off itself. Mark tested the hardware loader in WinUAE as an A500 and an A1200 on 24 December 2026, and
it is merged.

## Not tested yet

- [ ] A500 with 512K and no expansion. The program needs about 390K. AROS cannot test this: it leaves too little free
- [ ] A600, A3000 and A4000 with Commodore ROMs (they work with the AROS ROM)
- [ ] Real hardware
- [ ] With Commodore ROMs, if not already covered on 24 December: a league saved to a separate disk and to the game disk is
      still there after a restart, Workbench can read it, and an FFS disk or an empty drive gives a message

## Known limits

| Limit | Could be fixed by |
|---|---|
| NTSC with the original chipset hangs at kick-off: the match waits for line 268 | Waiting for a line that NTSC has. Low-medium effort, low risk |
| Start-up takes about 30 seconds, most of it reading at DOSIO's speed | Compressing the big files, for example with the ZX0 or Shrinkler code in the Batman project. Medium effort, low risk |
| Cannot run from a hard disk | A WHDLoad version. Not looked at yet |
| Leagues saved by the original cannot be read | A small converter on the PC. Low effort |
| The new error messages, and "load failed" and "save failed", are in English only | Adding them to the five languages. Low effort |

## Bugs in the original

Found while documenting the code (`../original/docs/PLAY.md`). Both change how the game plays, so nothing is fixed without
a decision.

| Bug | Fix | Effort |
|---|---|---|
| Changing player: the test for "is he running towards the ball?" uses left-over values instead of the ball's position | Load the ball's position first, two instructions. Changing player should become more predictable. Try it and compare | Low |
| League matches between computer teams: the number of steps uses a left-over value instead of the second random number | Add the right register. Changes how many goals those matches have | Low |

## Ideas

Nothing here is started or decided.

| Change | Why | Effort | Risk |
|---|---|---|---|
| After-touch | The swerve force exists but only corners use it, so shots could use it too. Suggested next: small, and the most noticeable | Low | Changes the feel, so make it optional |
| Second fire button / CD32 pad | One button does everything | Low-medium | Changes the feel, so make it optional |
| Formation editor or new formations | Four plain tables of 640 bytes | Low | Low |
| Better sound | The samples are played at 2-7 kHz, and two heard only at start-up take 43% of the space. Channel 3 is free in a match | Medium: needs new samples | Low |
| Easier penalties | The shot goes nearly three times as wide as the marker shows, and FIRE for over 0.14 seconds hits the bar or goes over. Three numbers | Low | Changes the feel, so make it optional |
| Options for wind, referee and team skills | All are already small tables or two variables | Low | Low |
| Use less chip memory | 10,000 spare bytes after the players layer; the menu picture could share the match buffers | Medium | Low |
| Do CPU work during blits | Every blit is followed by a busy wait | Medium | Low |
| Cheaper player stage | 85% of the work: many repeated distance and direction calculations, a divide-based square root and random ranges | Medium | Medium: must not change play |
| Masked, double-buffered players | XOR gives wrong colours where players overlap. Needs about 30K for a second playfield. Do the two above first | High | Medium |
| Extra Time's features as options: pitch surfaces, wind strength, after-touch, shot power, goal kick control, more formations and referees | The author's own numbers and code are now known, see `../original/docs/EXPANSIONS.md`. Surfaces and wind first | Low to medium each | Options, off by default |
| Extra Time: a pitch colour for each surface | The original looks the same on all five, see `../original/docs/EXPANSIONS.md`. Change `copper_pitch_colours` by `surface` when a match starts | Low | Low: colours only |
| Better computer players | Aim away from the goalkeeper, choose formations by the score, see `../original/docs/AI.md` | Low each | Changes the difficulty, so make it optional |

The game already updates at 50 Hz, so a frame-rate rewrite would gain almost nothing.

## Housekeeping

- [ ] Remove variables that nothing uses now: file handles in `data/vars.s`, the old disk driver's in `data/engine_vars.s`
- [x] Name the player and keeper states and the match phases (`../original/docs/PLAY.md`), and describe the records
  (`../original/docs/DATA.md`)
- [x] Name every routine, table and variable, and document the controls, display, sound and input/output
  (`../original/docs/GAME.md` has the list)
- [ ] About 960 steps inside routines are still `loc_` plus an address. Name them when a routine is worked on
