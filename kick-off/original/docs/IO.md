# Input, files and hardware

How the game talks to the machine. What the player does with the stick and the keys is in [CONTROLS.md](CONTROLS.md),
the file formats are in [DISK.md](DISK.md).

The original leaves AmigaDOS running underneath and uses it for files only. The **enhanced** version starts from
AmigaDOS, then switches it off and does everything itself. The rest of the program calls the same few routines in
both.

| | Original | Enhanced |
|---|---|---|
| Joysticks | Hardware | Same |
| Keyboard, reading | Hardware | Same |
| Keyboard, answering | The system | `keyboard_irq` in `startup.s` |
| Files | `dos.library` | DOSIO, through `load_file` in `files.s` |
| League saves | Raw sectors, own driver (`floppy.s`) | AmigaDOS files, DOSIO |
| Display, blitter, sound | Hardware | Same, plus the ECS and AGA registers |

## Joysticks

`joystick_read` (`engine/input.s`) turns `JOY0DAT`, `JOY1DAT` and two bits of `$BFE001` into two records of two words:
direction and fire. See CONTROLS.md. It uses no interrupt. In the match it is called once a frame, in menus in a loop.

## Keyboard

`key_poll` reads the key register of CIA-A (`$BFEC01`) directly, once a frame. The byte is inverted and rotated, so
after one shift `code = $7F - raw key`:

| Key | C | D | P | Q | X | Esc |
|---|---|---|---|---|---|---|
| Code in `match_frame` | `$4C` | `$5D` | `$66` | `$6F` | `$4D` | `$3A` |
| Amiga raw key | `$33` | `$22` | `$19` | `$10` | `$32` | `$45` |

* It returns -1 when nothing is new. `last_key` holds the last byte, so a key counts once however long it is down.
* Key releases (bit 0 clear) are ignored.
* **Two quick keys within a frame:** only the last is seen, as there is no queue.
* `key_wait` waits for the next press. Pause is nothing more than that, so any key ends it. The sound plays on.
* `key_to_ascii` uses `key_table`, an English layout, for names. F1 to F10 give `$80` to `$89`; only F1 is used.

Something has to answer the keyboard after each key or it sends no more. In the original that is the system's own
interrupt, which stays on during the match for this reason. The enhanced version pulls the data line low for three
lines of the display.

## Files

| Routine | |
|---|---|
| `dos_open_library` | Once, at the start |
| `dos_open`, `dos_read`, `dos_write`, `dos_close` | A register-saving layer over the library. Nothing seeks: every file is read from start to end |

| When | What |
|---|---|
| Start-up, `engine_load` | `pitch.dat`, `fbgraph4.iff`, `panel.iff`, `title` (shown from here on), `sounds`, both player sheets, `FONTS.BL3`, `CORNSEL1/2.IFF` |
| Start-up, `frontend_load` | `scoreboa.iff` |
| Kick-off, `tactic_load` | The formation of each side, if it is not the one already loaded |
| League | `mainleague` and the strips for the language, each time the screen is shown |

Memory is not managed. One pointer (A5) starts after the program and moves on past each file as it is unpacked.
Nothing is ever freed.

Most files are read without checking for errors. `load_menu_picture` tries again until the file opens; a few others
stop the program (`fatal_exit`).

`dos_close` also writes to the drive control register to stop the motor, behind the system's back.

**Enhanced:** small files come in packs, formations and league pictures are read once at the start, a file that cannot
be read is tried again, and the motor is stopped by `dos_motor_off`. See `kick-off/enhanced/README.md`.

## The original's floppy driver

`amiga/floppy.s`, used for league saves only: one sector at a time, on a disk kept for that. The format is in DISK.md.

`disk_rw` takes the drive, first sector, number of sectors, read or write, data and a track buffer:

1. **Motor and head** (`disk_motor_on`, `disk_seek`, `disk_step`). `disk_unit_track` remembers where the head is; -1 =
   go to track 0 first.
2. **Read the whole track** by DMA, a little more than one turn (`disk_dma_read`).
3. **Line it up** (`track_check`): find the first sync word (`mfm_find_sync` knows it at any bit position), shift the
   track into place with the blitter, then check the header and checksum of all 11 sectors. Up to 11 tries.
4. **Decode** the sectors wanted (`disk_mfm_decode_blit`), or encode the new one into the track
   (`disk_mfm_encode_blit`) and write the **whole track** back, up to 11 tries.

Interrupts are off meanwhile. A failed read or write gives `LOAD FAILED.` or `SAVE FAILED.`, without a reason.

The waits are CPU loops (`disk_delay`), right for a 7 MHz 68000 and too short on anything faster. The enhanced version
does not contain this driver.

## Interrupts

During a match `match_run` writes `$3877` to `INTENA` and puts the old setting back afterwards. Left on:

| Level | | Original | Enhanced |
|---|---|---|---|
| 2 | CIA-A: keyboard | System | `keyboard_irq` |
| 4 | Audio, 4 channels | `audio_irq` | `audio_irq` |
| All others | Vertical blank, blitter, copper, disk, serial | Off in the match, on in the menus | Always off |

The game itself never uses the vertical blank interrupt. It waits for the beam: `wait_vblank` (line 244) in the menus,
line 268 in the match.

## Random numbers

`random` is a 48-bit shift register, `rnd_seed`, always starting from the same value. What makes two games differ is
**you**: a scoreboard menu calls `random` over and over while it waits for the stick, so the time you take decides the
match.

## Hardware used

| | Registers |
|---|---|
| Blitter | Tiles, players, ball, letters. Always followed by a wait for the end |
| Copper | One list for the menus, one for the match |
| Sprites | Six for the goal net |
| Audio | Four channels, DMA and interrupt |
| CIA-A | `$BFE001` fire buttons and drive status, `$BFEC01` keys |
| CIA-B | `$BFD100` drive control |
| Disk DMA | League saves (original), all loading (enhanced) |
