; startup.s - entry point. New in the enhanced version; replaces kload.
;
; AmigaDOS loads the program. This takes what it needs from the system, then switches the system off for good:
; from here on the game owns the machine, and nothing may call exec, dos or graphics.

AttnFlags		equ	296		; in ExecBase
AFB_68010		equ	0

; AmigaDOS starts the program here
program_entry:
	move.l	$4.w,a6

; exception vectors move on a 68010 or better
	btst	#AFB_68010,AttnFlags+1(a6)
	beq.s	.vbr_done
	lea	read_vbr(pc),a5
	jsr	_LVOSupervisor(a6)
	move.l	d0,vector_base
.vbr_done:

; memory for the league pictures, of any kind. The game can do without
	move.l	#LEAGUE_PACK_SIZE,d0
	moveq	#0,d1
	jsr	_LVOAllocMem(a6)
	move.l	d0,league_memory

; let the system switch off its own screen: on ECS and AGA that also undoes its special modes
	lea	graphics_name,a1
	jsr	_LVOOldOpenLibrary(a6)
	tst.l	d0
	beq.s	.no_graphics
	move.l	d0,a6
	sub.l	a1,a1
	jsr	_LVOLoadView(a6)
	jsr	_LVOWaitTOF(a6)
	jsr	_LVOWaitTOF(a6)
	jsr	_LVOOwnBlitter(a6)		; returns when the system's own blits are done
	jsr	_LVOWaitBlit(a6)
.no_graphics:
	move.l	$4.w,a6
	jsr	_LVOForbid(a6)

; system off
	lea	$dff000.l,a0
	move.w	#$7fff,$9a(a0)			; INTENA: no interrupts
	move.w	#$7fff,$9c(a0)			; INTREQ: none waiting
	move.w	#$7fff,$9c(a0)			; twice, for a fast processor
	lea	stack_top,a7
	move.b	#$7f,$bfdd00.l			; no interrupts from CIA B
	tst.b	$bfdd00.l
	move.b	#$7f,$bfed01.l			; and only the keyboard from CIA A
	move.b	#$88,$bfed01.l
	tst.b	$bfed01.l
	movea.l	vector_base,a1			; 0 on a 68000
	move.l	#keyboard_irq,$68(a1)
	move.w	#$c008,$9a(a0)			; INTENA: master and PORTS. The sound code adds its own

; the game was written for OCS. These registers do nothing there, and make later chips behave like it
	move.w	#$0020,$1dc(a0)			; BEAMCON0: PAL (ECS and AGA). The game waits for lines NTSC lacks
	move.w	#0,$1fc(a0)			; FMODE: 16-bit fetches (AGA)
	move.w	#$0c00,$106(a0)			; BPLCON3: palette bank 0, normal playfield 2 colours (AGA)
	move.w	#$0011,$10c(a0)			; BPLCON4: sprite palettes where OCS has them (AGA)

	move.l	#black_copper,$80(a0)		; a black screen until the loading picture is up
	move.w	d0,$88(a0)			; COPJMP1: start it now
	move.w	#$83d0,$96(a0)			; DMACON: bitplanes, copper, blitter, disk
	jmp	start

; Runs in supervisor mode: D0 = vector base register
read_vbr:
	dc.w	$4e7a,$0801			; movec vbr,d0
	rte

; The game reads keys straight from the CIA ($BFEC01), but something has to tell the keyboard that each one
; has arrived, or it sends no more. The system did that for the original
keyboard_irq:
	movem.l	d0-d1/a0,-(a7)
	lea	$dff000.l,a0
	btst	#3,$bfed01.l			; reading it clears it. Bit 3: a key
	beq.s	.done
	bset	#6,$bfee01.l			; pull KDAT low for at least 85 us: three line changes
	moveq	#2,d1
.line:
	move.b	6(a0),d0
.same:
	cmp.b	6(a0),d0
	beq.s	.same
	dbra	d1,.line
	bclr	#6,$bfee01.l
.done:
	move.w	#$0008,$9c(a0)
	move.w	#$0008,$9c(a0)			; twice, for a fast processor
	movem.l	(a7)+,d0-d1/a0
	rte

	cnop	0,4
; Where the exception vectors are: 0 on a 68000
vector_base:
	dc.l	0
; For OldOpenLibrary
graphics_name:
	dc.b	'graphics.library',0
	even

	section	copper_menu,data_c
; Shown until the title picture is there
black_copper:
	dc.w	$0100,$0200			; BPLCON0: no bitplanes
	dc.w	$0180,$0000			; COLOR00
	dc.w	$ffff,$fffe

	section	program,code
