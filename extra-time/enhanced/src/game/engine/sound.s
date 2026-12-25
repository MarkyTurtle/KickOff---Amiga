; sound.s - sound effects, four channels, audio interrupt

; SOUNDS: long offset to table; table = count.w, offsets.l; sample = period.w, length.l, 8-bit signed data
load_sounds:
	move.w	#$f,(custom+dmacon).l
	move.l	a5,sound_data
	lea.l	file_sounds,a2
	move.l	a2,d1
	move.l	a5,d2
	jsr	load_file
	movea.l	(a5),a2
	adda.l	a5,a2
	move.w	(a2)+,d0
	move.l	a2,sound_table
	asl.w	#$2,d0
	ext.l	d0
	add.l	a2,d0
	movea.l	d0,a5
	jsr	audio_init
	jsr	wait_19_frames
	lea.l	script_intro,a2
	jsr	sfx_ch0
	jsr	wait_19_frames
	lea.l	script_intro_echo1,a2
	jsr	sfx_ch1
	jsr	wait_19_frames
	lea.l	script_intro_echo2,a2
	jsr	sfx_ch2
	jsr	wait_19_frames
	lea.l	script_intro_echo3,a2
	jsr	sfx_ch3
	rts

; Waits. Used for the echoes of the start-up sound
wait_19_frames:
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	#$12,d0

loc_260b0:
	jsr	wait_vblank
	dbra	d0,loc_260b0
	movem.l	(a7)+,d0-d7/a0-a6
	rts

; Installs audio_irq and silences all channels
audio_init:
	lea.l	audio_irq,a2
	move.l	a0,-(a7)
	movea.l	vector_base,a0			; 0 on a 68000
	move.l	a2,$70(a0)
	movea.l	(a7)+,a0
	jsr	audio_reset_ch0
	jsr	audio_reset_ch1
	jsr	audio_reset_ch2
	jsr	audio_reset_ch3
	rts

; level 4 handler for all four channels, installed directly at $70
audio_irq:
	btst	#$7,(custom+intreqr+1).l
	bne.w	audio_irq_ch0

loc_260f0:
	btst	#$0,(custom+intreqr).l
	bne.w	audio_irq_ch1

loc_260fc:
	btst	#$1,(custom+intreqr).l
	bne.w	audio_irq_ch2

loc_26108:
	btst	#$2,(custom+intreqr).l
	bne.w	audio_irq_ch3

loc_26114:
	rte

; Clears the script, volume 63. Also stops the interrupts and DMA of all four channels
audio_reset_ch0:
	clr.l	ch0_script_start
	clr.l	ch0_script_pos
	clr.w	ch0_next_period
	move.w	#$3f,ch0_volume
	move.w	#$780,(custom+intena).l
	move.w	#$f,(custom+dmacon).l
	rts

; Plays script A2, unless the channel is still busy
sfx_ch0_if_free:
	tst.w	ch0_busy
	beq.w	sfx_ch0
	rts

; Starts script A2 on channel 0, cutting off what is playing. Nothing if sound is off
sfx_ch0:
	move.w	#$1,(custom+dmacon).l
	move.w	#$1,(custom+aud0per).l
	tst.w	sound_off
	bne.w	loc_261be
	movem.l	d0-d3/a0-a2,-(a7)
	move.l	a2,ch0_script_start
	move.l	a2,ch0_script_pos
	clr.l	ch0_unused
	clr.w	ch0_repeat
	clr.w	ch0_ended
	move.w	#$96,ch0_next_period
	move.w	#$3f,ch0_volume
	move.w	#$80,(custom+intreq).l
	move.w	#$8080,(custom+intena).l
	move.w	#$8080,(custom+intreq).l
	move.w	#$1,ch0_busy
	movem.l	(a7)+,d0-d3/a0-a2

loc_261be:
	rts

; Not used. Ends the script of channel 0
stop_ch0:
	move.w	#$1,(custom+dmacon).l
	clr.l	ch0_script_start
	clr.l	ch0_script_pos
	clr.w	ch0_busy
	rts

; The sample has started: sets up what comes next, or ends the sound
audio_irq_ch0:
	tst.w	ch0_ended
	bne.w	loc_26202
	move.w	ch0_next_period,(custom+aud0per).l
	jsr	script_step_ch0
	move.w	#$80,(custom+intreq).l
	jmp	loc_260f0(pc)

loc_26202:
	clr.w	ch0_busy
	move.w	#$80,(custom+intena).l
	move.w	#$80,(custom+intreq).l
	move.w	#$1,(custom+dmacon).l
	jmp	loc_260f0(pc)

; next word of the script: 0 end, 1-99 sample, 101-129 sample at the set pitch, 130-199 volume, 200+ pitch, negative = repeat (docs/AUDIO.md)
script_step_ch0:
	movem.l	d0-d2/a0-a2,-(a7)

loc_26228:
	movea.l	ch0_script_pos,a0
	addi.w	#$1,ch0_repeat
	blt.w	loc_26244
	addi.l	#$2,ch0_script_pos

loc_26244:
	move.w	(a0),d0
	beq.w	loc_26340
	blt.w	loc_2626a
	cmpi.w	#$c8,d0
	bge.w	loc_2627a
	cmpi.w	#$82,d0
	bge.w	loc_26286
	cmpi.w	#$64,d0
	blt.w	loc_262e6
	bra.w	loc_26292

loc_2626a:
	cmpi.w	#$ffff,d0
	beq.w	loc_26334
	move.w	d0,ch0_repeat
	bra.s	loc_26228

loc_2627a:
	subi.w	#$c8,d0
	move.w	d0,ch0_set_period
	bra.s	loc_26228

loc_26286:
	subi.w	#$82,d0
	move.w	d0,ch0_volume
	bra.s	loc_26228

loc_26292:
	subi.w	#$65,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	ch0_set_period,ch0_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud0len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud0lc).l
	move.w	ch0_volume,(custom+aud0vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8201,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_262e6:
	subq.w	#$1,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	(a0),ch0_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud0len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud0lc).l
	move.w	ch0_volume,(custom+aud0vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8201,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_26334:
	move.l	ch0_script_start,ch0_script_pos
	bra.s	loc_262e6

loc_26340:
	addq.w	#$1,ch0_ended
	movem.l	(a7)+,d0-d2/a0-a2
	rts

; Clears the script, volume 63. Also stops the interrupts and DMA of all four channels
audio_reset_ch1:
	clr.l	ch1_script_start
	clr.l	ch1_script_pos
	clr.w	ch1_next_period
	move.w	#$3f,ch1_volume
	move.w	#$780,(custom+intena).l
	move.w	#$f,(custom+dmacon).l
	rts

; Not used. Plays script A2, unless the channel is still busy
sfx_ch1_if_free:
	tst.w	ch1_busy
	beq.w	sfx_ch1
	rts

; Starts script A2 on channel 1, cutting off what is playing. Nothing if sound is off
sfx_ch1:
	move.w	#$2,(custom+dmacon).l
	move.w	#$1,(custom+aud1per).l
	tst.w	sound_off
	bne.w	loc_263f4
	movem.l	d0-d3/a0-a2,-(a7)
	move.l	a2,ch1_script_start
	move.l	a2,ch1_script_pos
	clr.l	ch1_unused
	clr.w	ch1_repeat
	clr.w	ch1_ended
	move.w	#$96,ch1_next_period
	move.w	#$3f,ch1_volume
	move.w	#$100,(custom+intreq).l
	move.w	#$8100,(custom+intena).l
	move.w	#$8100,(custom+intreq).l
	move.w	#$1,ch1_busy
	movem.l	(a7)+,d0-d3/a0-a2

loc_263f4:
	rts

; Not used. Ends the script of channel 1
stop_ch1:
	move.w	#$2,(custom+dmacon).l
	clr.l	ch1_script_start
	clr.l	ch1_script_pos
	clr.w	ch1_busy
	rts

; The sample has started: sets up what comes next, or ends the sound
audio_irq_ch1:
	tst.w	ch1_ended
	bne.w	loc_26438
	move.w	ch1_next_period,(custom+aud1per).l
	jsr	script_step_ch1
	move.w	#$100,(custom+intreq).l
	jmp	loc_260fc(pc)

loc_26438:
	clr.w	ch1_busy
	move.w	#$100,(custom+intena).l
	move.w	#$100,(custom+intreq).l
	move.w	#$2,(custom+dmacon).l
	jmp	loc_260fc(pc)

; script_step_ch0 for channel 1
script_step_ch1:
	movem.l	d0-d2/a0-a2,-(a7)

loc_2645e:
	movea.l	ch1_script_pos,a0
	addi.w	#$1,ch1_repeat
	blt.w	loc_2647a
	addi.l	#$2,ch1_script_pos

loc_2647a:
	move.w	(a0),d0
	beq.w	loc_26576
	blt.w	loc_264a0
	cmpi.w	#$c8,d0
	bge.w	loc_264b0
	cmpi.w	#$82,d0
	bge.w	loc_264bc
	cmpi.w	#$64,d0
	blt.w	loc_2651c
	bra.w	loc_264c8

loc_264a0:
	cmpi.w	#$ffff,d0
	beq.w	loc_2656a
	move.w	d0,ch1_repeat
	bra.s	loc_2645e

loc_264b0:
	subi.w	#$c8,d0
	move.w	d0,ch1_set_period
	bra.s	loc_2645e

loc_264bc:
	subi.w	#$82,d0
	move.w	d0,ch1_volume
	bra.s	loc_2645e

loc_264c8:
	subi.w	#$65,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	ch1_set_period,ch1_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud1len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud1lc).l
	move.w	ch1_volume,(custom+aud1vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8202,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_2651c:
	subq.w	#$1,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	(a0),ch1_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud1len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud1lc).l
	move.w	ch1_volume,(custom+aud1vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8202,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_2656a:
	move.l	ch1_script_start,ch1_script_pos
	bra.s	loc_2651c

loc_26576:
	addq.w	#$1,ch1_ended
	movem.l	(a7)+,d0-d2/a0-a2
	rts

; Clears the script, volume 63. Also stops the interrupts and DMA of all four channels
audio_reset_ch2:
	clr.l	ch2_script_start
	clr.l	ch2_script_pos
	clr.w	ch2_next_period
	move.w	#$3f,ch2_volume
	move.w	#$780,(custom+intena).l
	move.w	#$f,(custom+dmacon).l
	rts

; Not used. Plays script A2, unless the channel is still busy
sfx_ch2_if_free:
	tst.w	ch2_busy
	beq.w	sfx_ch2
	rts

; Starts script A2 on channel 2, cutting off what is playing. Nothing if sound is off
sfx_ch2:
	move.w	#$4,(custom+dmacon).l
	move.w	#$1,(custom+aud2per).l
	tst.w	sound_off
	bne.w	loc_2662a
	movem.l	d0-d3/a0-a2,-(a7)
	move.l	a2,ch2_script_start
	move.l	a2,ch2_script_pos
	clr.l	ch2_unused
	clr.w	ch2_repeat
	clr.w	ch2_ended
	move.w	#$96,ch2_next_period
	move.w	#$3f,ch2_volume
	move.w	#$200,(custom+intreq).l
	move.w	#$8200,(custom+intena).l
	move.w	#$8200,(custom+intreq).l
	move.w	#$1,ch2_busy
	movem.l	(a7)+,d0-d3/a0-a2

loc_2662a:
	rts

; Not used. Ends the script of channel 2
stop_ch2:
	move.w	#$4,(custom+dmacon).l
	clr.l	ch2_script_start
	clr.l	ch2_script_pos
	clr.w	ch2_busy
	rts

; The sample has started: sets up what comes next, or ends the sound
audio_irq_ch2:
	tst.w	ch2_ended
	bne.w	loc_2666e
	move.w	ch2_next_period,(custom+aud2per).l
	jsr	script_step_ch2
	move.w	#$200,(custom+intreq).l
	jmp	loc_26108(pc)

loc_2666e:
	clr.w	ch2_busy
	move.w	#$200,(custom+intena).l
	move.w	#$200,(custom+intreq).l
	move.w	#$4,(custom+dmacon).l
	jmp	loc_26108(pc)

; script_step_ch0 for channel 2
script_step_ch2:
	movem.l	d0-d2/a0-a2,-(a7)

loc_26694:
	movea.l	ch2_script_pos,a0
	addi.w	#$1,ch2_repeat
	blt.w	loc_266b0
	addi.l	#$2,ch2_script_pos

loc_266b0:
	move.w	(a0),d0
	beq.w	loc_267ac
	blt.w	loc_266d6
	cmpi.w	#$c8,d0
	bge.w	loc_266e6
	cmpi.w	#$82,d0
	bge.w	loc_266f2
	cmpi.w	#$64,d0
	blt.w	loc_26752
	bra.w	loc_266fe

loc_266d6:
	cmpi.w	#$ffff,d0
	beq.w	loc_267a0
	move.w	d0,ch2_repeat
	bra.s	loc_26694

loc_266e6:
	subi.w	#$c8,d0
	move.w	d0,ch2_set_period
	bra.s	loc_26694

loc_266f2:
	subi.w	#$82,d0
	move.w	d0,ch2_volume
	bra.s	loc_26694

loc_266fe:
	subi.w	#$65,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	ch2_set_period,ch2_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud2len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud2lc).l
	move.w	ch2_volume,(custom+aud2vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8204,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_26752:
	subq.w	#$1,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	(a0),ch2_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud2len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud2lc).l
	move.w	ch2_volume,(custom+aud2vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8204,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_267a0:
	move.l	ch2_script_start,ch2_script_pos
	bra.s	loc_26752

loc_267ac:
	addq.w	#$1,ch2_ended
	movem.l	(a7)+,d0-d2/a0-a2
	rts

; Clears the script, volume 63. Also stops the interrupts and DMA of all four channels
audio_reset_ch3:
	clr.l	ch3_script_start
	clr.l	ch3_script_pos
	clr.w	ch3_next_period
	move.w	#$3f,ch3_volume
	move.w	#$780,(custom+intena).l
	move.w	#$f,(custom+dmacon).l
	rts

; Not used. Plays script A2, unless the channel is still busy
sfx_ch3_if_free:
	tst.w	ch3_busy
	beq.w	sfx_ch3
	rts

; Starts script A2 on channel 3, cutting off what is playing. Nothing if sound is off
sfx_ch3:
	move.w	#$8,(custom+dmacon).l
	move.w	#$1,(custom+aud3per).l
	tst.w	sound_off
	bne.w	loc_26860
	movem.l	d0-d3/a0-a2,-(a7)
	move.l	a2,ch3_script_start
	move.l	a2,ch3_script_pos
	clr.l	ch3_unused
	clr.w	ch3_repeat
	clr.w	ch3_ended
	move.w	#$96,ch3_next_period
	move.w	#$3f,ch3_volume
	move.w	#$400,(custom+intreq).l
	move.w	#$8400,(custom+intena).l
	move.w	#$8400,(custom+intreq).l
	move.w	#$1,ch3_busy
	movem.l	(a7)+,d0-d3/a0-a2

loc_26860:
	rts

; Not used. Ends the script of channel 3
stop_ch3:
	move.w	#$8,(custom+dmacon).l
	clr.l	ch3_script_start
	clr.l	ch3_script_pos
	clr.w	ch3_busy
	rts

; The sample has started: sets up what comes next, or ends the sound
audio_irq_ch3:
	tst.w	ch3_ended
	bne.w	loc_268a4
	move.w	ch3_next_period,(custom+aud3per).l
	jsr	script_step_ch3
	move.w	#$400,(custom+intreq).l
	jmp	loc_26114(pc)

loc_268a4:
	clr.w	ch3_busy
	move.w	#$400,(custom+intena).l
	move.w	#$400,(custom+intreq).l
	move.w	#$8,(custom+dmacon).l
	jmp	loc_26114(pc)

; script_step_ch0 for channel 3
script_step_ch3:
	movem.l	d0-d2/a0-a2,-(a7)

loc_268ca:
	movea.l	ch3_script_pos,a0
	addi.w	#$1,ch3_repeat
	blt.w	loc_268e6
	addi.l	#$2,ch3_script_pos

loc_268e6:
	move.w	(a0),d0
	beq.w	loc_269e2
	blt.w	loc_2690c
	cmpi.w	#$c8,d0
	bge.w	loc_2691c
	cmpi.w	#$82,d0
	bge.w	loc_26928
	cmpi.w	#$64,d0
	blt.w	loc_26988
	bra.w	loc_26934

loc_2690c:
	cmpi.w	#$ffff,d0
	beq.w	loc_269d6
	move.w	d0,ch3_repeat
	bra.s	loc_268ca

loc_2691c:
	subi.w	#$c8,d0
	move.w	d0,ch3_set_period
	bra.s	loc_268ca

loc_26928:
	subi.w	#$82,d0
	move.w	d0,ch3_volume
	bra.s	loc_268ca

loc_26934:
	subi.w	#$65,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	ch3_set_period,ch3_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud3len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud3lc).l
	move.w	ch3_volume,(custom+aud3vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8208,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_26988:
	subq.w	#$1,d0
	lsl.w	#$2,d0
	movea.l	sound_table,a0
	movea.l	(a0,d0.w),a0
	adda.l	sound_data,a0
	move.w	(a0),ch3_next_period
	move.l	$2(a0),d0
	lsr.l	#$1,d0
	move.w	d0,(custom+aud3len).l
	addq.l	#$6,a0
	move.l	a0,(custom+aud3lc).l
	move.w	ch3_volume,(custom+aud3vol).l
	move.w	#$ff,(custom+adkcon).l
	move.w	#$8208,(custom+dmacon).l
	movem.l	(a7)+,d0-d2/a0-a2
	rts

loc_269d6:
	move.l	ch3_script_start,ch3_script_pos
	bra.s	loc_26988

loc_269e2:
	addq.w	#$1,ch3_ended
	movem.l	(a7)+,d0-d2/a0-a2
	rts

; Not used. Stops the program
sound_error:
	jmp	fatal_exit

; Not used
sound_error_2:
	jmp	fatal_exit
	dc.w	$0000
