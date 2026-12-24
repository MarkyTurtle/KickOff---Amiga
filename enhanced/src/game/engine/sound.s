; sound.s - sound effects, four channels, audio interrupt


; SOUNDS: long offset to table; table = count.w, offsets.l; sample = period.w, length.l, 8-bit signed data
load_sounds:
	move.w	#$f,$dff096.l                       	; 254f4
	move.l	a5,sound_data                        	; 254fc
	lea.l	file_sounds,a2                        	; 25508
	move.l	a2,d1                               	; 2550e
	move.l	a5,d2                               	; 2551c
	jsr	load_file
	movea.l	(a5),a2                             	; 25530
	adda.l	a5,a2                               	; 25532
	move.w	(a2)+,d0                            	; 25534
	move.l	a2,sound_table                        	; 25536
	asl.w	#$2,d0                              	; 2553c
	ext.l	d0                                  	; 2553e
	add.l	a2,d0                               	; 25540
	movea.l	d0,a5                               	; 25542
	jsr	audio_init                           	; 25550
	jsr	wait_19_frames                           	; 25556
	lea.l	script_intro,a2                        	; 2555c
	jsr	sfx_ch0                             	; 25562
	jsr	wait_19_frames                           	; 25568
	lea.l	script_intro_echo1,a2                        	; 2556e
	jsr	sfx_ch1                             	; 25574
	jsr	wait_19_frames                           	; 2557a
	lea.l	script_intro_echo2,a2                        	; 25580
	jsr	sfx_ch2                             	; 25586
	jsr	wait_19_frames                           	; 2558c
	lea.l	script_intro_echo3,a2                        	; 25592
	jsr	sfx_ch3                             	; 25598
	rts	                                    	; 2559e

wait_19_frames:
	movem.l	d0-d7/a0-a6,-(a7)                   	; 255a0
	move.w	#$12,d0                             	; 255a4

loc_255a8:
	jsr	wait_vblank                         	; 255a8
	dbra	d0,loc_255a8                        	; 255ae
	movem.l	(a7)+,d0-d7/a0-a6                   	; 255b2
	rts	                                    	; 255b6

audio_init:
	lea.l	audio_irq,a2                        	; 255b8
	move.l	a0,-(a7)
	movea.l	vector_base,a0			; 0 on a 68000
	move.l	a2,$70(a0)
	movea.l	(a7)+,a0
	jsr	audio_reset_ch0                           	; 255c2
	jsr	audio_reset_ch1                           	; 255c8
	jsr	audio_reset_ch2                           	; 255ce
	jsr	audio_reset_ch3                           	; 255d4
	rts	                                    	; 255da

; level 4 handler for all four channels, installed directly at $70
audio_irq:
	btst	#$7,$dff01f.l                       	; 255dc
	bne.w	audio_irq_ch0                           	; 255e4

loc_255e8:
	btst	#$0,$dff01e.l                       	; 255e8
	bne.w	audio_irq_ch1                           	; 255f0

loc_255f4:
	btst	#$1,$dff01e.l                       	; 255f4
	bne.w	audio_irq_ch2                           	; 255fc

loc_25600:
	btst	#$2,$dff01e.l                       	; 25600
	bne.w	audio_irq_ch3                           	; 25608

loc_2560c:
	rte	                                    	; 2560c

audio_reset_ch0:
	clr.l	ch0_script_start                           	; 2560e
	clr.l	ch0_script_pos                           	; 25614
	clr.w	ch0_next_period                           	; 2561a
	move.w	#$3f,ch0_volume                      	; 25620
	move.w	#$780,$dff09a.l                     	; 25628
	move.w	#$f,$dff096.l                       	; 25630
	rts	                                    	; 25638

sfx_ch0_if_free:
	tst.w	ch0_busy                           	; 2563a
	beq.w	sfx_ch0                             	; 25640
	rts	                                    	; 25644

sfx_ch0:
	move.w	#$1,$dff096.l                       	; 25646
	move.w	#$1,$dff0a6.l                       	; 2564e
	tst.w	sound_off                           	; 25656
	bne.w	loc_256b6                           	; 2565c
	movem.l	d0-d3/a0-a2,-(a7)                   	; 25660
	move.l	a2,ch0_script_start                        	; 25664
	move.l	a2,ch0_script_pos                        	; 2566a
	clr.l	ch0_unused                           	; 25670
	clr.w	ch0_repeat                           	; 25676
	clr.w	ch0_ended                           	; 2567c
	move.w	#$96,ch0_next_period                      	; 25682
	move.w	#$3f,ch0_volume                      	; 2568a
	move.w	#$80,$dff09c.l                      	; 25692
	move.w	#$8080,$dff09a.l                    	; 2569a
	move.w	#$8080,$dff09c.l                    	; 256a2
	move.w	#$1,ch0_busy                       	; 256aa
	movem.l	(a7)+,d0-d3/a0-a2                   	; 256b2

loc_256b6:
	rts	                                    	; 256b6
	move.w	#$1,$dff096.l                       	; 256b8
	clr.l	ch0_script_start                           	; 256c0
	clr.l	ch0_script_pos                           	; 256c6
	clr.w	ch0_busy                           	; 256cc
	rts	                                    	; 256d2

audio_irq_ch0:
	tst.w	ch0_ended                           	; 256d4
	bne.w	loc_256fa                           	; 256da
	move.w	ch0_next_period,$dff0a6.l                 	; 256de
	jsr	script_step_ch0                           	; 256e8
	move.w	#$80,$dff09c.l                      	; 256ee
	jmp	loc_255e8(pc)                       	; 256f6

loc_256fa:
	clr.w	ch0_busy                           	; 256fa
	move.w	#$80,$dff09a.l                      	; 25700
	move.w	#$80,$dff09c.l                      	; 25708
	move.w	#$1,$dff096.l                       	; 25710
	jmp	loc_255e8(pc)                       	; 25718

; next word of the script: 0 end, 1-99 sample, 101-129 sample at the set pitch, 130-199 volume, 200+ pitch, negative = repeat (docs/AUDIO.md)
script_step_ch0:
	movem.l	d0-d2/a0-a2,-(a7)                   	; 2571c

loc_25720:
	movea.l	ch0_script_pos,a0                        	; 25720
	addi.w	#$1,ch0_repeat                       	; 25726
	blt.w	loc_2573c                           	; 2572e
	addi.l	#$2,ch0_script_pos                       	; 25732

loc_2573c:
	move.w	(a0),d0                             	; 2573c
	beq.w	loc_25838                           	; 2573e
	blt.w	loc_25762                           	; 25742
	cmpi.w	#$c8,d0                             	; 25746
	bge.w	loc_25772                           	; 2574a
	cmpi.w	#$82,d0                             	; 2574e
	bge.w	loc_2577e                           	; 25752
	cmpi.w	#$64,d0                             	; 25756
	blt.w	loc_257de                           	; 2575a
	bra.w	loc_2578a                           	; 2575e

loc_25762:
	cmpi.w	#$ffff,d0                           	; 25762
	beq.w	loc_2582c                           	; 25766
	move.w	d0,ch0_repeat                        	; 2576a
	bra.s	loc_25720                           	; 25770

loc_25772:
	subi.w	#$c8,d0                             	; 25772
	move.w	d0,ch0_set_period                        	; 25776
	bra.s	loc_25720                           	; 2577c

loc_2577e:
	subi.w	#$82,d0                             	; 2577e
	move.w	d0,ch0_volume                        	; 25782
	bra.s	loc_25720                           	; 25788

loc_2578a:
	subi.w	#$65,d0                             	; 2578a
	lsl.w	#$2,d0                              	; 2578e
	movea.l	sound_table,a0                        	; 25790
	movea.l	(a0,d0.w),a0                        	; 25796
	adda.l	sound_data,a0                        	; 2579a
	move.w	ch0_set_period,ch0_next_period                 	; 257a0
	move.l	$2(a0),d0                           	; 257aa
	lsr.l	#$1,d0                              	; 257ae
	move.w	d0,$dff0a4.l                        	; 257b0
	addq.l	#$6,a0                              	; 257b6
	move.l	a0,$dff0a0.l                        	; 257b8
	move.w	ch0_volume,$dff0a8.l                 	; 257be
	move.w	#$ff,$dff09e.l                      	; 257c8
	move.w	#$8201,$dff096.l                    	; 257d0
	movem.l	(a7)+,d0-d2/a0-a2                   	; 257d8
	rts	                                    	; 257dc

loc_257de:
	subq.w	#$1,d0                              	; 257de
	lsl.w	#$2,d0                              	; 257e0
	movea.l	sound_table,a0                        	; 257e2
	movea.l	(a0,d0.w),a0                        	; 257e8
	adda.l	sound_data,a0                        	; 257ec
	move.w	(a0),ch0_next_period                      	; 257f2
	move.l	$2(a0),d0                           	; 257f8
	lsr.l	#$1,d0                              	; 257fc
	move.w	d0,$dff0a4.l                        	; 257fe
	addq.l	#$6,a0                              	; 25804
	move.l	a0,$dff0a0.l                        	; 25806
	move.w	ch0_volume,$dff0a8.l                 	; 2580c
	move.w	#$ff,$dff09e.l                      	; 25816
	move.w	#$8201,$dff096.l                    	; 2581e
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25826
	rts	                                    	; 2582a

loc_2582c:
	move.l	ch0_script_start,ch0_script_pos                 	; 2582c
	bra.s	loc_257de                           	; 25836

loc_25838:
	addq.w	#$1,ch0_ended                       	; 25838
	movem.l	(a7)+,d0-d2/a0-a2                   	; 2583e
	rts	                                    	; 25842

audio_reset_ch1:
	clr.l	ch1_script_start                           	; 25844
	clr.l	ch1_script_pos                           	; 2584a
	clr.w	ch1_next_period                           	; 25850
	move.w	#$3f,ch1_volume                      	; 25856
	move.w	#$780,$dff09a.l                     	; 2585e
	move.w	#$f,$dff096.l                       	; 25866
	rts	                                    	; 2586e
	tst.w	ch1_busy                           	; 25870
	beq.w	sfx_ch1                             	; 25876
	rts	                                    	; 2587a

sfx_ch1:
	move.w	#$2,$dff096.l                       	; 2587c
	move.w	#$1,$dff0b6.l                       	; 25884
	tst.w	sound_off                           	; 2588c
	bne.w	loc_258ec                           	; 25892
	movem.l	d0-d3/a0-a2,-(a7)                   	; 25896
	move.l	a2,ch1_script_start                        	; 2589a
	move.l	a2,ch1_script_pos                        	; 258a0
	clr.l	ch1_unused                           	; 258a6
	clr.w	ch1_repeat                           	; 258ac
	clr.w	ch1_ended                           	; 258b2
	move.w	#$96,ch1_next_period                      	; 258b8
	move.w	#$3f,ch1_volume                      	; 258c0
	move.w	#$100,$dff09c.l                     	; 258c8
	move.w	#$8100,$dff09a.l                    	; 258d0
	move.w	#$8100,$dff09c.l                    	; 258d8
	move.w	#$1,ch1_busy                       	; 258e0
	movem.l	(a7)+,d0-d3/a0-a2                   	; 258e8

loc_258ec:
	rts	                                    	; 258ec
	move.w	#$2,$dff096.l                       	; 258ee
	clr.l	ch1_script_start                           	; 258f6
	clr.l	ch1_script_pos                           	; 258fc
	clr.w	ch1_busy                           	; 25902
	rts	                                    	; 25908

audio_irq_ch1:
	tst.w	ch1_ended                           	; 2590a
	bne.w	loc_25930                           	; 25910
	move.w	ch1_next_period,$dff0b6.l                 	; 25914
	jsr	script_step_ch1                           	; 2591e
	move.w	#$100,$dff09c.l                     	; 25924
	jmp	loc_255f4(pc)                       	; 2592c

loc_25930:
	clr.w	ch1_busy                           	; 25930
	move.w	#$100,$dff09a.l                     	; 25936
	move.w	#$100,$dff09c.l                     	; 2593e
	move.w	#$2,$dff096.l                       	; 25946
	jmp	loc_255f4(pc)                       	; 2594e

script_step_ch1:
	movem.l	d0-d2/a0-a2,-(a7)                   	; 25952

loc_25956:
	movea.l	ch1_script_pos,a0                        	; 25956
	addi.w	#$1,ch1_repeat                       	; 2595c
	blt.w	loc_25972                           	; 25964
	addi.l	#$2,ch1_script_pos                       	; 25968

loc_25972:
	move.w	(a0),d0                             	; 25972
	beq.w	loc_25a6e                           	; 25974
	blt.w	loc_25998                           	; 25978
	cmpi.w	#$c8,d0                             	; 2597c
	bge.w	loc_259a8                           	; 25980
	cmpi.w	#$82,d0                             	; 25984
	bge.w	loc_259b4                           	; 25988
	cmpi.w	#$64,d0                             	; 2598c
	blt.w	loc_25a14                           	; 25990
	bra.w	loc_259c0                           	; 25994

loc_25998:
	cmpi.w	#$ffff,d0                           	; 25998
	beq.w	loc_25a62                           	; 2599c
	move.w	d0,ch1_repeat                        	; 259a0
	bra.s	loc_25956                           	; 259a6

loc_259a8:
	subi.w	#$c8,d0                             	; 259a8
	move.w	d0,ch1_set_period                        	; 259ac
	bra.s	loc_25956                           	; 259b2

loc_259b4:
	subi.w	#$82,d0                             	; 259b4
	move.w	d0,ch1_volume                        	; 259b8
	bra.s	loc_25956                           	; 259be

loc_259c0:
	subi.w	#$65,d0                             	; 259c0
	lsl.w	#$2,d0                              	; 259c4
	movea.l	sound_table,a0                        	; 259c6
	movea.l	(a0,d0.w),a0                        	; 259cc
	adda.l	sound_data,a0                        	; 259d0
	move.w	ch1_set_period,ch1_next_period                 	; 259d6
	move.l	$2(a0),d0                           	; 259e0
	lsr.l	#$1,d0                              	; 259e4
	move.w	d0,$dff0b4.l                        	; 259e6
	addq.l	#$6,a0                              	; 259ec
	move.l	a0,$dff0b0.l                        	; 259ee
	move.w	ch1_volume,$dff0b8.l                 	; 259f4
	move.w	#$ff,$dff09e.l                      	; 259fe
	move.w	#$8202,$dff096.l                    	; 25a06
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25a0e
	rts	                                    	; 25a12

loc_25a14:
	subq.w	#$1,d0                              	; 25a14
	lsl.w	#$2,d0                              	; 25a16
	movea.l	sound_table,a0                        	; 25a18
	movea.l	(a0,d0.w),a0                        	; 25a1e
	adda.l	sound_data,a0                        	; 25a22
	move.w	(a0),ch1_next_period                      	; 25a28
	move.l	$2(a0),d0                           	; 25a2e
	lsr.l	#$1,d0                              	; 25a32
	move.w	d0,$dff0b4.l                        	; 25a34
	addq.l	#$6,a0                              	; 25a3a
	move.l	a0,$dff0b0.l                        	; 25a3c
	move.w	ch1_volume,$dff0b8.l                 	; 25a42
	move.w	#$ff,$dff09e.l                      	; 25a4c
	move.w	#$8202,$dff096.l                    	; 25a54
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25a5c
	rts	                                    	; 25a60

loc_25a62:
	move.l	ch1_script_start,ch1_script_pos                 	; 25a62
	bra.s	loc_25a14                           	; 25a6c

loc_25a6e:
	addq.w	#$1,ch1_ended                       	; 25a6e
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25a74
	rts	                                    	; 25a78

audio_reset_ch2:
	clr.l	ch2_script_start                           	; 25a7a
	clr.l	ch2_script_pos                           	; 25a80
	clr.w	ch2_next_period                           	; 25a86
	move.w	#$3f,ch2_volume                      	; 25a8c
	move.w	#$780,$dff09a.l                     	; 25a94
	move.w	#$f,$dff096.l                       	; 25a9c
	rts	                                    	; 25aa4
	tst.w	ch2_busy                           	; 25aa6
	beq.w	sfx_ch2                             	; 25aac
	rts	                                    	; 25ab0

sfx_ch2:
	move.w	#$4,$dff096.l                       	; 25ab2
	move.w	#$1,$dff0c6.l                       	; 25aba
	tst.w	sound_off                           	; 25ac2
	bne.w	loc_25b22                           	; 25ac8
	movem.l	d0-d3/a0-a2,-(a7)                   	; 25acc
	move.l	a2,ch2_script_start                        	; 25ad0
	move.l	a2,ch2_script_pos                        	; 25ad6
	clr.l	ch2_unused                           	; 25adc
	clr.w	ch2_repeat                           	; 25ae2
	clr.w	ch2_ended                           	; 25ae8
	move.w	#$96,ch2_next_period                      	; 25aee
	move.w	#$3f,ch2_volume                      	; 25af6
	move.w	#$200,$dff09c.l                     	; 25afe
	move.w	#$8200,$dff09a.l                    	; 25b06
	move.w	#$8200,$dff09c.l                    	; 25b0e
	move.w	#$1,ch2_busy                       	; 25b16
	movem.l	(a7)+,d0-d3/a0-a2                   	; 25b1e

loc_25b22:
	rts	                                    	; 25b22
	move.w	#$4,$dff096.l                       	; 25b24
	clr.l	ch2_script_start                           	; 25b2c
	clr.l	ch2_script_pos                           	; 25b32
	clr.w	ch2_busy                           	; 25b38
	rts	                                    	; 25b3e

audio_irq_ch2:
	tst.w	ch2_ended                           	; 25b40
	bne.w	loc_25b66                           	; 25b46
	move.w	ch2_next_period,$dff0c6.l                 	; 25b4a
	jsr	script_step_ch2                           	; 25b54
	move.w	#$200,$dff09c.l                     	; 25b5a
	jmp	loc_25600(pc)                       	; 25b62

loc_25b66:
	clr.w	ch2_busy                           	; 25b66
	move.w	#$200,$dff09a.l                     	; 25b6c
	move.w	#$200,$dff09c.l                     	; 25b74
	move.w	#$4,$dff096.l                       	; 25b7c
	jmp	loc_25600(pc)                       	; 25b84

script_step_ch2:
	movem.l	d0-d2/a0-a2,-(a7)                   	; 25b88

loc_25b8c:
	movea.l	ch2_script_pos,a0                        	; 25b8c
	addi.w	#$1,ch2_repeat                       	; 25b92
	blt.w	loc_25ba8                           	; 25b9a
	addi.l	#$2,ch2_script_pos                       	; 25b9e

loc_25ba8:
	move.w	(a0),d0                             	; 25ba8
	beq.w	loc_25ca4                           	; 25baa
	blt.w	loc_25bce                           	; 25bae
	cmpi.w	#$c8,d0                             	; 25bb2
	bge.w	loc_25bde                           	; 25bb6
	cmpi.w	#$82,d0                             	; 25bba
	bge.w	loc_25bea                           	; 25bbe
	cmpi.w	#$64,d0                             	; 25bc2
	blt.w	loc_25c4a                           	; 25bc6
	bra.w	loc_25bf6                           	; 25bca

loc_25bce:
	cmpi.w	#$ffff,d0                           	; 25bce
	beq.w	loc_25c98                           	; 25bd2
	move.w	d0,ch2_repeat                        	; 25bd6
	bra.s	loc_25b8c                           	; 25bdc

loc_25bde:
	subi.w	#$c8,d0                             	; 25bde
	move.w	d0,ch2_set_period                        	; 25be2
	bra.s	loc_25b8c                           	; 25be8

loc_25bea:
	subi.w	#$82,d0                             	; 25bea
	move.w	d0,ch2_volume                        	; 25bee
	bra.s	loc_25b8c                           	; 25bf4

loc_25bf6:
	subi.w	#$65,d0                             	; 25bf6
	lsl.w	#$2,d0                              	; 25bfa
	movea.l	sound_table,a0                        	; 25bfc
	movea.l	(a0,d0.w),a0                        	; 25c02
	adda.l	sound_data,a0                        	; 25c06
	move.w	ch2_set_period,ch2_next_period                 	; 25c0c
	move.l	$2(a0),d0                           	; 25c16
	lsr.l	#$1,d0                              	; 25c1a
	move.w	d0,$dff0c4.l                        	; 25c1c
	addq.l	#$6,a0                              	; 25c22
	move.l	a0,$dff0c0.l                        	; 25c24
	move.w	ch2_volume,$dff0c8.l                 	; 25c2a
	move.w	#$ff,$dff09e.l                      	; 25c34
	move.w	#$8204,$dff096.l                    	; 25c3c
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25c44
	rts	                                    	; 25c48

loc_25c4a:
	subq.w	#$1,d0                              	; 25c4a
	lsl.w	#$2,d0                              	; 25c4c
	movea.l	sound_table,a0                        	; 25c4e
	movea.l	(a0,d0.w),a0                        	; 25c54
	adda.l	sound_data,a0                        	; 25c58
	move.w	(a0),ch2_next_period                      	; 25c5e
	move.l	$2(a0),d0                           	; 25c64
	lsr.l	#$1,d0                              	; 25c68
	move.w	d0,$dff0c4.l                        	; 25c6a
	addq.l	#$6,a0                              	; 25c70
	move.l	a0,$dff0c0.l                        	; 25c72
	move.w	ch2_volume,$dff0c8.l                 	; 25c78
	move.w	#$ff,$dff09e.l                      	; 25c82
	move.w	#$8204,$dff096.l                    	; 25c8a
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25c92
	rts	                                    	; 25c96

loc_25c98:
	move.l	ch2_script_start,ch2_script_pos                 	; 25c98
	bra.s	loc_25c4a                           	; 25ca2

loc_25ca4:
	addq.w	#$1,ch2_ended                       	; 25ca4
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25caa
	rts	                                    	; 25cae

audio_reset_ch3:
	clr.l	ch3_script_start                           	; 25cb0
	clr.l	ch3_script_pos                           	; 25cb6
	clr.w	ch3_next_period                           	; 25cbc
	move.w	#$3f,ch3_volume                      	; 25cc2
	move.w	#$780,$dff09a.l                     	; 25cca
	move.w	#$f,$dff096.l                       	; 25cd2
	rts	                                    	; 25cda
	tst.w	ch3_busy                           	; 25cdc
	beq.w	sfx_ch3                             	; 25ce2
	rts	                                    	; 25ce6

sfx_ch3:
	move.w	#$8,$dff096.l                       	; 25ce8
	move.w	#$1,$dff0d6.l                       	; 25cf0
	tst.w	sound_off                           	; 25cf8
	bne.w	loc_25d58                           	; 25cfe
	movem.l	d0-d3/a0-a2,-(a7)                   	; 25d02
	move.l	a2,ch3_script_start                        	; 25d06
	move.l	a2,ch3_script_pos                        	; 25d0c
	clr.l	ch3_unused                           	; 25d12
	clr.w	ch3_repeat                           	; 25d18
	clr.w	ch3_ended                           	; 25d1e
	move.w	#$96,ch3_next_period                      	; 25d24
	move.w	#$3f,ch3_volume                      	; 25d2c
	move.w	#$400,$dff09c.l                     	; 25d34
	move.w	#$8400,$dff09a.l                    	; 25d3c
	move.w	#$8400,$dff09c.l                    	; 25d44
	move.w	#$1,ch3_busy                       	; 25d4c
	movem.l	(a7)+,d0-d3/a0-a2                   	; 25d54

loc_25d58:
	rts	                                    	; 25d58
	move.w	#$8,$dff096.l                       	; 25d5a
	clr.l	ch3_script_start                           	; 25d62
	clr.l	ch3_script_pos                           	; 25d68
	clr.w	ch3_busy                           	; 25d6e
	rts	                                    	; 25d74

audio_irq_ch3:
	tst.w	ch3_ended                           	; 25d76
	bne.w	loc_25d9c                           	; 25d7c
	move.w	ch3_next_period,$dff0d6.l                 	; 25d80
	jsr	script_step_ch3                           	; 25d8a
	move.w	#$400,$dff09c.l                     	; 25d90
	jmp	loc_2560c(pc)                       	; 25d98

loc_25d9c:
	clr.w	ch3_busy                           	; 25d9c
	move.w	#$400,$dff09a.l                     	; 25da2
	move.w	#$400,$dff09c.l                     	; 25daa
	move.w	#$8,$dff096.l                       	; 25db2
	jmp	loc_2560c(pc)                       	; 25dba

script_step_ch3:
	movem.l	d0-d2/a0-a2,-(a7)                   	; 25dbe

loc_25dc2:
	movea.l	ch3_script_pos,a0                        	; 25dc2
	addi.w	#$1,ch3_repeat                       	; 25dc8
	blt.w	loc_25dde                           	; 25dd0
	addi.l	#$2,ch3_script_pos                       	; 25dd4

loc_25dde:
	move.w	(a0),d0                             	; 25dde
	beq.w	loc_25eda                           	; 25de0
	blt.w	loc_25e04                           	; 25de4
	cmpi.w	#$c8,d0                             	; 25de8
	bge.w	loc_25e14                           	; 25dec
	cmpi.w	#$82,d0                             	; 25df0
	bge.w	loc_25e20                           	; 25df4
	cmpi.w	#$64,d0                             	; 25df8
	blt.w	loc_25e80                           	; 25dfc
	bra.w	loc_25e2c                           	; 25e00

loc_25e04:
	cmpi.w	#$ffff,d0                           	; 25e04
	beq.w	loc_25ece                           	; 25e08
	move.w	d0,ch3_repeat                        	; 25e0c
	bra.s	loc_25dc2                           	; 25e12

loc_25e14:
	subi.w	#$c8,d0                             	; 25e14
	move.w	d0,ch3_set_period                        	; 25e18
	bra.s	loc_25dc2                           	; 25e1e

loc_25e20:
	subi.w	#$82,d0                             	; 25e20
	move.w	d0,ch3_volume                        	; 25e24
	bra.s	loc_25dc2                           	; 25e2a

loc_25e2c:
	subi.w	#$65,d0                             	; 25e2c
	lsl.w	#$2,d0                              	; 25e30
	movea.l	sound_table,a0                        	; 25e32
	movea.l	(a0,d0.w),a0                        	; 25e38
	adda.l	sound_data,a0                        	; 25e3c
	move.w	ch3_set_period,ch3_next_period                 	; 25e42
	move.l	$2(a0),d0                           	; 25e4c
	lsr.l	#$1,d0                              	; 25e50
	move.w	d0,$dff0d4.l                        	; 25e52
	addq.l	#$6,a0                              	; 25e58
	move.l	a0,$dff0d0.l                        	; 25e5a
	move.w	ch3_volume,$dff0d8.l                 	; 25e60
	move.w	#$ff,$dff09e.l                      	; 25e6a
	move.w	#$8208,$dff096.l                    	; 25e72
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25e7a
	rts	                                    	; 25e7e

loc_25e80:
	subq.w	#$1,d0                              	; 25e80
	lsl.w	#$2,d0                              	; 25e82
	movea.l	sound_table,a0                        	; 25e84
	movea.l	(a0,d0.w),a0                        	; 25e8a
	adda.l	sound_data,a0                        	; 25e8e
	move.w	(a0),ch3_next_period                      	; 25e94
	move.l	$2(a0),d0                           	; 25e9a
	lsr.l	#$1,d0                              	; 25e9e
	move.w	d0,$dff0d4.l                        	; 25ea0
	addq.l	#$6,a0                              	; 25ea6
	move.l	a0,$dff0d0.l                        	; 25ea8
	move.w	ch3_volume,$dff0d8.l                 	; 25eae
	move.w	#$ff,$dff09e.l                      	; 25eb8
	move.w	#$8208,$dff096.l                    	; 25ec0
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25ec8
	rts	                                    	; 25ecc

loc_25ece:
	move.l	ch3_script_start,ch3_script_pos                 	; 25ece
	bra.s	loc_25e80                           	; 25ed8

loc_25eda:
	addq.w	#$1,ch3_ended                       	; 25eda
	movem.l	(a7)+,d0-d2/a0-a2                   	; 25ee0
	rts	                                    	; 25ee4
	jmp	fatal_exit                          	; 25ee6
	jmp	fatal_exit                          	; 25eec
	dc.w	$0000                               	; 25ef2
