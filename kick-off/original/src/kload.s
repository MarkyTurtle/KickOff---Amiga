; kload - the AmigaDOS program that s/startup-sequence runs to start the game.
; One code hunk with relocations. Assembles byte-identical to data/files/kload.
;
; Reserves 400,000 bytes at $1B000, reads "kick-off" there and jumps to it. If the memory is
; taken it returns, and the startup-sequence then asks for external drives to be unplugged.

GAME_ADDRESS	equ	$1b000
GAME_MEMORY	equ	400000
GAME_STACK	equ	$7ca80
READ_MAX	equ	100000

_LVOForbid	equ	-132
_LVOAllocAbs	equ	-204
_LVOOldOpenLibrary equ	-408
_LVOOpen	equ	-30
_LVOClose	equ	-36
_LVORead	equ	-42
_LVOWrite	equ	-48
MODE_OLDFILE	equ	1005

	section	code,code

start:
	jmp	main

dos_open:					; d1 = name, d2 = mode -> d0 = handle
	move.l	dos_base,a6
	jsr	_LVOOpen(a6)
	rts
dos_read:					; d1 = handle, d2 = buffer, d3 = length
	move.l	dos_base,a6
	jsr	_LVORead(a6)
	rts
dos_write:					; never called
	move.l	dos_base,a6
	jsr	_LVOWrite(a6)
	rts
dos_close:
	move.l	dos_base,a6
	jsr	_LVOClose(a6)
	rts
open_dos:
	move.l	$4.l,a6
	lea	dos_name,a1
	clr.l	d0
	jsr	_LVOOldOpenLibrary(a6)
	move.l	d0,dos_base
	rts

main:
	move.l	$4.l,a6
	jsr	_LVOForbid(a6)
	jsr	open_dos
	lea	GAME_ADDRESS.l,a1
	move.l	#GAME_MEMORY,d0
	move.l	$4.l,a6
	jsr	_LVOAllocAbs(a6)
	tst.l	d0
	beq.w	.no_memory
	lea	GAME_STACK.l,a7
	lea	blank_copper,a0
	move.l	a0,$dff080.l			; COP1LC: an empty copper list, blank screen
	move.w	$dff88.l,d0			; original typo: $DFF88 is not a chip register. $DFF088
						; (COPJMP1) was meant, so the list only starts at the next frame
	move.w	#$0100,$dff096.l		; bitplane DMA off
	lea	game_name,a0
	move.l	a0,d1
	move.l	#MODE_OLDFILE,d2
	jsr	dos_open
	move.l	d0,game_handle
	move.l	game_handle,d1
	move.l	#GAME_ADDRESS,d2
	move.l	#READ_MAX,d3
	jsr	dos_read
	move.l	game_handle,d1
	jsr	dos_close
	jmp	GAME_ADDRESS.l
.no_memory:
	rts

blank_copper:
	dc.w	$ffff,$fffe
game_name:
	dc.b	'kick-off',0
dos_name:
	dc.b	'dos.library',0
	dcb.b	5,0				; the original pads to $100
game_handle:
	dc.l	0
dos_base:
	dc.l	0
	end
