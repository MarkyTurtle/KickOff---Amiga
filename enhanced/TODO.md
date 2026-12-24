# To do

What has been done is in [ENHANCEMENTS.md](ENHANCEMENTS.md). When something here is finished it moves there.

## Now: test `enhanced/hardware-loader` in WinUAE

With real Kickstart ROMs, on an A500 (1.3) and an A1200 (3.x):

- [ ] Starts, and reaches the language menu
- [ ] Plays a match through half time to the end, and back to the menu
- [ ] Keys work in a match: P pause, X radar size, D radar on/off, Q sound, Esc end the half
- [ ] Saves a league on a separate OFS disk, and loads it back
- [ ] Saves a league on the game disk (the ADF must not be write protected), and loads it back
- [ ] After a restart, the saved league is still there
- [ ] Workbench can read the disk with the saved league
- [ ] An FFS disk, and no disk at all, give a message and the game goes on

Then:

- [ ] Merge to `main`, and mark 4 and 5 in ENHANCEMENTS.md as done

## Not tested yet

- [ ] A500 with 512K and no expansion. The program needs about 390K. AROS cannot test this: it leaves too little free
- [ ] A600, A3000 and A4000 with Commodore ROMs (they work with the AROS ROM)
- [ ] Real hardware

## Known limits

| Limit | Could be fixed by |
|---|---|
| NTSC with the original chipset hangs at kick-off: the match waits for line 268 | Waiting for a line that NTSC has. Low-medium effort, low risk |
| Start-up takes about 30 seconds, most of it reading at DOSIO's speed | Compressing the big files, for example with the ZX0 or Shrinkler code in the Batman project. Medium effort, low risk |
| Cannot run from a hard disk | A WHDLoad version. Not looked at yet |
| Leagues saved by the original cannot be read | A small converter on the PC. Low effort |
| The new error messages, and "load failed" and "save failed", are in English only | Adding them to the five languages. Low effort |

## Bugs in the original

Found while documenting the code (`original/docs/PLAY.md`). Both change how the game plays, so nothing is fixed without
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
| Options for wind, referee and team skills | All are already small tables or two variables | Low | Low |
| Use less chip memory | 10,000 spare bytes after the players layer; the menu picture could share the match buffers | Medium | Low |
| Do CPU work during blits | Every blit is followed by a busy wait | Medium | Low |
| Cheaper player stage | 85% of the work: many repeated distance and direction calculations, a divide-based square root and random ranges | Medium | Medium: must not change play |
| Masked, double-buffered players | XOR gives wrong colours where players overlap. Needs about 30K for a second playfield. Do the two above first | High | Medium |

The game already updates at 50 Hz, so a frame-rate rewrite would gain almost nothing.

## Housekeeping

- [ ] Remove variables that nothing uses now: file handles in `data/vars.s`, the old disk driver's in `data/engine_vars.s`
- [x] Name the player and keeper states and the match phases (`original/docs/PLAY.md`), and describe the records
  (`original/docs/DATA.md`)
