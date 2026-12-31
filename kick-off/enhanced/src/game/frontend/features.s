; features.s - the ENHANCEMENTS menu: switches for everything that changes how the game plays or looks
; New. Used by the enhanced Kick Off and Extra Time. What a game offers is in its own features_data.s:
;   FEATURES             how many there are
;   TXT_FEATURES         number of the text ENHANCEMENTS. After it OFF and ON of the first feature, then of the second ...
;   feature_flags        a word for each, 0 = off, 1 = on. Each has a label of its own for the code that looks at it
;   choice_feature       where the cursor starts

; A choice of the main menu. FIRE switches a feature and shows the menu again, until EXIT
menu_features:
	lea	feature_flags,a0
	lea	menu_features_first+2,a2	; the text of the first choice
	moveq	#TXT_FEATURES+1,d1		; OFF
	moveq	#FEATURES-1,d0
.text:
	move.w	(a0)+,d2
	add.w	d1,d2				; or ON, one further
	move.b	d2,(a2)
	addq.l	#3,a2
	addq.w	#2,d1
	dbra	d0,.text

	lea	menu_features_list,a2
	lea	joystick1,a3
	move.w	choice_feature,d0
	jsr	menu_select
	cmpi.w	#FEATURES,d0
	beq.s	.exit
	move.w	d0,choice_feature
	add.w	d0,d0
	lea	feature_flags,a0
	eori.w	#1,(a0,d0.w)
.release:					; one press switches once
	jsr	joystick_read
	tst.w	js_fire(a3)
	bmi.s	.release
	bra.s	menu_features
.exit:
	clr.w	choice_feature
	rts
