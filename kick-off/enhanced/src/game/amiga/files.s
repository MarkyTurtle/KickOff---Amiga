; files.s - file access. New in the enhanced version.
;
; By the time any of this runs the operating system is switched off (startup.s). Rob Northen's DOSIO reads and
; writes AmigaDOS disks by driving the hardware itself: DF0:, OFS. It calls no system code, does not use the
; blitter, and times itself with timer A of CIA B.
;
; DOSIO takes about a second to find a file, so the small ones are in packs, made by tools/pack_files.py:
;   START.DAT       small start-up files. Loaded first, at the end of the heap, which the game fills last
;   FORMATIONS.DAT  the four TACT files, out of START.DAT. Kept, so that kick-off does not need the disk
;   LEAGUE.DAT      the league pictures. Kept if there was memory; otherwise they load when they are shown
; A pack: count.w, then count * (name 16 bytes, offset.l, length.l), then the files.

DOS_LOAD		equ	0		; functions of dosio
DOS_SAVE		equ	1
DOS_DIRECTORY		equ	3

PACK_NAME		equ	16
PACK_ENTRY		equ	PACK_NAME+8

; D1 = name, D2 = buffer. Loads the whole file, from memory or disk, and returns its length in D0. The game
; cannot go on without the file, so this tries again until the disk is there
load_file:
	movem.l	d1-d7/a0-a6,-(a7)
	lea	packs,a4
	moveq	#2,d7
.pack:
	move.l	(a4)+,d0
	beq.s	.not_loaded
	movea.l	d0,a2
	bsr.s	pack_find
	bne.s	.copy
.not_loaded:
	dbra	d7,.pack
.disk:
	movea.l	d1,a0
	movea.l	d2,a1
	moveq	#DOS_LOAD,d0
	movem.l	d1-d2,-(a7)
	bsr.w	dos_call
	movem.l	(a7)+,d1-d2
	bne.s	.disk
	move.l	dos_length,d0
	tst.b	loading_over
	beq.s	.done				; more to come: leave the motor running
	bsr.w	dos_motor_off
	bra.s	.done
.copy:
	movea.l	d2,a1
	move.l	d0,d3
	bra.s	.next
.byte:
	move.b	(a3)+,(a1)+
.next:
	subq.l	#1,d3
	bpl.s	.byte
.done:
	movem.l	(a7)+,d1-d7/a0-a6
	rts

; D1 = name, A2 = pack. Returns the length in D0 and the data in A3, or 0 if it is not there. Ignores case
pack_find:
	movea.l	a2,a3
	move.w	(a2)+,d4
	bra.s	.next
.entry:
	movea.l	d1,a0
	movea.l	a2,a1
.char:
	move.b	(a0)+,d5
	move.b	(a1)+,d6
	eor.b	d5,d6
	andi.b	#$df,d6
	bne.s	.skip
	tst.b	d5
	bne.s	.char
	adda.l	PACK_NAME(a2),a3
	move.l	PACK_NAME+4(a2),d0
	rts
.skip:
	lea	PACK_ENTRY(a2),a2
.next:
	dbra	d4,.entry
	moveq	#0,d0
	rts

; Loads START.DAT to the end of the heap
load_start_pack:
	move.l	#start_name,d1
	move.l	#chip_heap+HEAP_SIZE-START_PACK_SIZE,d2
	bsr.w	load_file
	move.l	d2,start_pack
	rts

; Loads FORMATIONS.DAT and, if there is memory for it, LEAGUE.DAT. The space of START.DAT is free again
load_kept_packs:
	movem.l	d0-d2,-(a7)
	move.l	#formations_name,d1
	move.l	#formations,d2
	bsr.w	load_file
	move.l	d2,formation_pack
	clr.l	start_pack			; the menu picture goes there next
	move.l	league_memory,d2
	beq.s	.done
	move.l	#league_name,d1
	bsr.w	load_file
	move.l	d2,league_pack
.done:
	movem.l	(a7)+,d0-d2
	rts

; D0 = function, D1, A0, A1 as in dosio.s. Returns the error in D0 and dos_error, with the flags set for it.
; dos_length is the length of the file, or the number of names in a directory
dos_call:
	move.l	a2,-(a7)
	lea	dos_workspace,a2
	jsr	dosio
	move.l	d1,dos_length
	movea.l	(a7)+,a2
	move.l	d0,dos_error
	rts

; all of the start-up files are in
loading_done:
	st	loading_over
; DOSIO leaves the motor running
dos_motor_off:
	movem.l	d0-d3,-(a7)
	moveq	#0,d0
	moveq	#0,d1
	moveq	#0,d2				; no blocks
	move.w	#$8000,d3			; motor off
	jsr	diskio
	movem.l	(a7)+,d0-d3
	rts

; DOSIO only knows the old file system (OFS), and writes damaged files on an FFS disk without noticing. This looks
; before a disk is used. A0 = 512-byte buffer. Returns the error in D0 and dos_error, with the flags set for it
ERROR_NOT_DOS		equ	225		; as in dosio
ERROR_NOT_OFS		equ	1225		; ours
; The rest of the answer is in dos_error
check_disk:
	moveq	#0,d1				; the boot block
	bsr.s	read_block
	bne.s	.done
	move.l	(a0),d1
	cmpi.l	#'DOS'<<8,d1
	beq.s	.done
	move.w	#ERROR_NOT_OFS,d0
	clr.b	d1
	cmpi.l	#'DOS'<<8,d1
	beq.s	.done
	move.w	#ERROR_NOT_DOS,d0
.done:
	move.l	d0,dos_error
	rts

; is the disk in DF0: the game's? build_disk.py signs block 2. A0 = 512-byte buffer. Returns EQ if it is
program_disk:
	moveq	#2,d1
	bsr.s	read_block
	bne.s	.done
	cmpi.l	#PROGRAM_DISK_1,(a0)		; the signature: see main.s
	bne.s	.done
	cmpi.l	#PROGRAM_DISK_2,4(a0)
.done:
	rts

; D1 = block on DF0:, A0 = 512-byte buffer. Error in D0, with the flags set for it
read_block:
	movem.l	d1-d3/a1,-(a7)
	moveq	#0,d0				; DF0:
	moveq	#1,d2				; one block
	moveq	#0,d3				; read
	lea	dos_workspace,a1
	jsr	diskio
	jsr	dos_motor_off
	movem.l	(a7)+,d1-d3/a1
	tst.l	d0
	rts

	cnop	0,4
; Address of the memory for LEAGUE.DAT
league_memory:
	dc.l	0				; where LEAGUE.DAT will go, or 0 if memory is short (startup.s)
; Three longs, as below
packs:						; where they are, 0 = not loaded
; Addresses of the packs, in the order they are searched
start_pack:
	dc.l	0
; See start_pack
formation_pack:
	dc.l	0
; See start_pack
league_pack:
	dc.l	0
; Error number of the last call, 0 = none. 28 write-protected, 29 no disk, 221 full, and the two of check_disk
dos_error:
	dc.l	0
; Length of the last file
dos_length:
	dc.l	0
; 1 = start-up is done
loading_over:
	dc.b	0
; File names of the packs
start_name:
	dc.b	'START.DAT',0
; See start_name
formations_name:
	dc.b	'FORMATIONS.DAT',0
; See start_name
league_name:
	dc.b	'LEAGUE.DAT',0
	even

	include	"rnc/dosio.s"
	cnop	0,4
