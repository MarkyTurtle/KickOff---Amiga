; startup.s - entry point. New in the enhanced version; replaces kload.

_LVOSupervisor		equ	-30
_LVOForbid		equ	-132
_LVOPermit		equ	-138
_LVOFindTask		equ	-294
_LVOAllocSignal		equ	-330
_LVOOpenDevice		equ	-444
_LVODoIO		equ	-456
_LVOOldOpenLibrary	equ	-408
_LVOLoadView		equ	-222
_LVOWaitTOF		equ	-270
_LVOWaitBlit		equ	-228
_LVOOwnBlitter		equ	-456

AttnFlags		equ	296		; in ExecBase
AFB_68010		equ	0
tc_SPLower		equ	58
TD_MOTOR		equ	9

program_entry:
; move to our own stack, and tell exec. The game never returns to AmigaDOS
	move.l	$4.w,a6
	jsr	_LVOForbid(a6)
	sub.l	a1,a1
	jsr	_LVOFindTask(a6)
	move.l	d0,a0
	move.l	#stack,tc_SPLower(a0)
	move.l	#stack_top,tc_SPLower+4(a0)	; tc_SPUpper
	lea	stack_top,a7
	jsr	_LVOPermit(a6)

; exception vectors move on a 68010 or better
	btst	#AFB_68010,AttnFlags+1(a6)
	beq.s	.vbr_done
	lea	read_vbr(pc),a5
	jsr	_LVOSupervisor(a6)
	move.l	d0,vector_base
.vbr_done:

; let the system switch off its own screen first: on ECS and AGA that also undoes its special modes
	lea	graphics_name,a1
	jsr	_LVOOldOpenLibrary(a6)
	tst.l	d0
	beq.s	.no_graphics
	move.l	d0,graphics_base
	move.l	d0,a6
	sub.l	a1,a1
	jsr	_LVOLoadView(a6)
	jsr	_LVOWaitTOF(a6)
	jsr	_LVOWaitTOF(a6)
	jsr	blitter_settle
.no_graphics:

; the game was written for OCS. These registers do nothing there, and make later chips behave like it
	lea	$dff000.l,a0
	move.w	#$0020,$1dc(a0)			; BEAMCON0: PAL (ECS and AGA). The game waits for lines NTSC lacks
	move.w	#0,$1fc(a0)			; FMODE: 16-bit fetches (AGA)
	move.w	#$0c00,$106(a0)			; BPLCON3: palette bank 0, normal playfield 2 colours (AGA)
	move.w	#$0011,$10c(a0)			; BPLCON4: sprite palettes where OCS has them (AGA)
	move.l	#black_copper,$80(a0)		; a black screen, not Workbench's colour, until the loading picture is up
	move.w	d0,$88(a0)			; COPJMP1: start it now

; trackdisk.device, used only to stop the drive motor
	move.l	$4.w,a6
	sub.l	a1,a1
	jsr	_LVOFindTask(a6)
	move.l	d0,motor_port+16		; mp_SigTask
	moveq	#-1,d0
	jsr	_LVOAllocSignal(a6)
	tst.b	d0
	bmi.s	.no_trackdisk
	move.b	d0,motor_port+15		; mp_SigBit
	lea	motor_port+20,a0		; mp_MsgList: empty
	move.l	a0,8(a0)
	addq.l	#4,a0
	clr.l	(a0)
	move.l	a0,-4(a0)
	lea	trackdisk_name,a0
	lea	motor_request,a1
	moveq	#0,d0				; unit 0, like the original
	moveq	#0,d1
	jsr	_LVOOpenDevice(a6)
	tst.l	d0
	seq	motor_ready
.no_trackdisk:
	jmp	start

read_vbr:
	dc.w	$4e7a,$0801			; movec vbr,d0
	rte

; Stop the motor after loading. The game runs with task switching off, so the system never gets round
; to it. The original wrote to the drive port itself; asking trackdisk.device keeps the two in step.
drive_motor_off:
	tst.b	motor_ready
	beq.s	.done
	move.l	$4.w,a6
	lea	motor_request,a1
	move.w	#TD_MOTOR,28(a1)		; io_Command
	clr.l	36(a1)				; io_Length 0 = off
	jsr	_LVODoIO(a6)
.done:
	rts

	cnop	0,4
vector_base:
	dc.l	0
motor_port:					; struct MsgPort
	dc.l	0,0
	dc.b	4,0				; NT_MSGPORT
	dc.l	0
	dc.b	0,0				; PA_SIGNAL, signal bit
	dc.l	0				; task
	dc.l	0,0,0
	dc.w	0
motor_request:					; struct IOStdReq
	dc.l	0,0
	dc.b	5,0				; NT_MESSAGE
	dc.l	0
	dc.l	motor_port
	dc.w	48
	dcb.b	28,0
motor_ready:
	dc.b	0
graphics_name:
	dc.b	'graphics.library',0
trackdisk_name:
	dc.b	'trackdisk.device',0
	even

	section	copper_menu,data_c
black_copper:
	dc.w	$0100,$0200			; BPLCON0: no bitplanes
	dc.w	$0180,$0000			; COLOR00: every frame, in case the system changes it
	dc.w	$ffff,$fffe

	section	program,code
