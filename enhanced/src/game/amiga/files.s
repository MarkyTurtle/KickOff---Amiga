; files.s - file access. New in the enhanced version; replaces the original's bare DOS calls.
;
; The game holds Forbid() and spins on the hardware, so after start-up AmigaDOS and the trackdisk task only
; get to run when the game calls them. The original loaded formations at kick-off, with the match screen up
; and the whistle playing. Instead, resident_load reads every file the game wants after start-up in one go
; (RESIDENT.DAT, packed by tools/build_disk.py), and dos_open/dos_read serve them from memory. With enough
; memory AmigaDOS is not called again once the language menu is up.
;
; RESIDENT.DAT: total.l, formations.l (bytes up to the end of the formations), count.w, then
; count * (name 16 bytes, offset.l, length.l), then the files. Offsets are from the start of RESIDENT.DAT.

_LVOAllocMem		equ	-198
_LVOFreeMem		equ	-210
_LVOAvailMem		equ	-216
_LVODisownBlitter	equ	-462
_LVOOpen		equ	-30
_LVOClose		equ	-36
_LVORead		equ	-42

RES_NAME		equ	16
RES_ENTRY		equ	RES_NAME+8
MEMORY_TO_LEAVE		equ	32768		; for AmigaDOS, which still has files to load

dos_open_library:
	movea.l	$4.w,a6
	lea.l	dat_2ae74,a1
	jsr	_LVOOldOpenLibrary(a6)
	move.l	d0,dat_2badc
	rts

; D1 = name, D2 = mode. Returns a handle in D0, 0 if there is no such file
dos_open:
	movem.l	d1-d7/a0-a6,-(a7)
	bsr.w	resident_find
	move.l	d0,resident_file
	bne.s	.done
	movea.l	dat_2badc,a6
	jsr	_LVOOpen(a6)
	bsr.w	blitter_settle
.done:
	movem.l	(a7)+,d1-d7/a0-a6
	rts

; D1 = handle, D2 = buffer, D3 = most bytes to read. Returns the number read in D0, -1 on error
dos_read:
	movem.l	d1-d7/a0-a6,-(a7)
	moveq	#-1,d0
	tst.l	d1				; the original does not always check that dos_open worked, and
	beq.s	.done				; reading from handle 0 makes AmigaDOS wait forever
	cmp.l	resident_file,d1
	bne.s	.disk
	movea.l	d1,a0				; entry in the directory of RESIDENT.DAT
	move.l	RES_NAME+4(a0),d0
	sub.l	resident_pos,d0			; bytes left in the file
	cmp.l	d3,d0
	ble.s	.length
	move.l	d3,d0
.length:
	movea.l	resident_data,a1
	adda.l	RES_NAME(a0),a1
	adda.l	resident_pos,a1
	add.l	d0,resident_pos
	movea.l	d2,a2
	move.l	d0,d1
	bra.s	.next
.copy:
	move.b	(a1)+,(a2)+
.next:
	subq.l	#1,d1
	bpl.s	.copy
	bra.s	.done
.disk:
	movea.l	dat_2badc,a6
	jsr	_LVORead(a6)
	bsr.w	blitter_settle
.done:
	movem.l	(a7)+,d1-d7/a0-a6
	rts

; D1 = handle
dos_close:
	movem.l	d0-d7/a0-a6,-(a7)
	tst.l	d1
	beq.s	.done
	cmp.l	resident_file,d1
	beq.s	.resident
	movea.l	dat_2badc,a6
	jsr	_LVOClose(a6)
	bsr.w	blitter_settle
	tst.b	loading_over
	beq.s	.done
	jsr	drive_motor_off			; only when short of memory: a file loaded after start-up
	bra.s	.done
.resident:
	clr.l	resident_file
.done:
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; D1 = name. Returns its directory entry in D0, 0 if it is not in memory. Ignores case, like AmigaDOS
resident_find:
	clr.l	resident_pos
	moveq	#0,d0
	move.l	resident_data,d3
	beq.s	.done
	movea.l	d3,a2
	move.w	8(a2),d4
	lea	10(a2),a2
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
	move.l	RES_NAME(a2),d5			; found, but was there room to load it?
	add.l	RES_NAME+4(a2),d5
	cmp.l	resident_size,d5
	bgt.s	.done
	move.l	a2,d0
.done:
	rts
.skip:
	lea	RES_ENTRY(a2),a2
.next:
	dbra	d4,.entry
	bra.s	.done

; read RESIDENT.DAT: all of it, or just the formations if memory is short. If that fails too, or the file is
; missing, everything still loads from disk when it is needed, as in the original
resident_load:
	movem.l	d0-d7/a0-a6,-(a7)
	move.l	#resident_name,d1
	move.l	#1005,d2
	jsr	dos_open
	move.l	d0,d7
	beq.w	.done
	move.l	d7,d1				; first the two sizes
	move.l	#resident_sizes,d2
	moveq	#8,d3
	jsr	dos_read
	subq.l	#8,d0
	bne.s	.close
	movea.l	$4.w,a6
	moveq	#0,d1
	jsr	_LVOAvailMem(a6)
	subi.l	#MEMORY_TO_LEAVE,d0
	move.l	resident_sizes,d6
	cmp.l	d6,d0
	bge.s	.allocate
	move.l	resident_sizes+4,d6
.allocate:
	move.l	d6,d0
	moveq	#0,d1				; any memory
	jsr	_LVOAllocMem(a6)
	move.l	d0,d5
	beq.s	.close
	movea.l	d5,a0
	move.l	resident_sizes,(a0)+
	move.l	resident_sizes+4,(a0)+
	move.l	d7,d1
	move.l	a0,d2
	move.l	d6,d3
	subq.l	#8,d3
	move.l	d3,d4
	jsr	dos_read
	cmp.l	d4,d0
	bne.s	.free
	move.l	d6,resident_size
	move.l	d5,resident_data
	bra.s	.close
.free:
	movea.l	d5,a1
	move.l	d6,d0
	jsr	_LVOFreeMem(a6)
.close:
	move.l	d7,d1
	jsr	dos_close
.done:
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; everything is in: stop the drive
loading_done:
	movem.l	d0-d1/a0-a1/a6,-(a7)
	st	loading_over
	jsr	drive_motor_off
	movem.l	(a7)+,d0-d1/a0-a1/a6
	rts

; Kickstart 1.x decodes disk tracks with the blitter, so the game must not own it during a DOS call, and must
; not start a blit of its own until the system's are finished. Nothing else can start one: the game is in Forbid()
blitter_settle:
	move.l	d0,-(a7)
	move.l	graphics_base,d0
	beq.s	.done
	movea.l	d0,a6
	jsr	_LVOOwnBlitter(a6)
	jsr	_LVOWaitBlit(a6)
	jsr	_LVODisownBlitter(a6)
.done:
	tst.b	loading_over
	bne.s	.shown
	move.w	#0,$dff180.l			; the system ran during the DOS call: keep the background black
.shown:
	move.l	(a7)+,d0
	rts

	cnop	0,4
resident_data:
	dc.l	0				; RESIDENT.DAT in memory, or 0
resident_size:
	dc.l	0				; how much of it was loaded
resident_file:
	dc.l	0				; the open file's entry, or 0. The game opens one at a time
resident_pos:
	dc.l	0
resident_sizes:
	dc.l	0,0
graphics_base:
	dc.l	0
loading_over:
	dc.b	0
resident_name:
	dc.b	'RESIDENT.DAT',0
	even
