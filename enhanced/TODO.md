# Enhanced version: ideas

Done: a standard AmigaDOS disk, and a program that runs at any address on any Amiga with the memory (see README.md).
Nothing below is started or decided.


| # | Change | Why | Effort | Risk |
|---|---|---|---|---|
| 2 | Formation editor or new formations | Plain 640-byte tables, no code change to replace the four files | Low | Low |
| 3 | Cheaper player stage | 85% of the work. Many repeated distance and direction calculations; divide-based square root and random ranges | Medium | Medium: must not change play |
| 4 | Do CPU work during blits | Every blit is followed by a busy wait | Medium | Low |
| 5 | Masked, double-buffered players | XOR gives wrong colours where players overlap. Needs about 30K for a second playfield; at least 37K at the top of the game's memory was unused in my runs. Do 3 and 4 first | High | Medium |
| 6 | Second fire button / CD32 pad | One button does everything | Low-medium | Changes the feel, so make it optional |
| 7 | After-touch | The swerve force exists but only corners use it, so shots could use it too | Low | Changes the feel, so make it optional |
| 8 | Options for wind, referee and team skills | All are already small tables or two variables | Low | Low |

The game already updates at 50 Hz, so unlike R-Type a frame-rate rewrite would gain almost nothing.
| 10 | Use less chip memory | 10,000 spare bytes after the players layer; load only what a screen needs; the menu picture could share the match buffers | Medium | Low |
| 11 | NTSC with the original chipset | The match waits for line 268, which NTSC does not have | Low-medium | Low |
