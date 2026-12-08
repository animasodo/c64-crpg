; ---------------------------------------------------------------
; draw_main_ui
;   draw the main game ui
; ---------------------------------------------------------------

	.autoimport	on
	.importzp	tmp1, tmp2, tmp3, tmp4, arg0, arg1, arg2, ptr2, ptr3, byte0, byte7
	.export		draw_main_ui
	.include	"c64.inc"
	.include	"cbm_kernal.inc"
	.include	"macros.inc"
	.include	"definitions.inc"

.segment	"CODE"

.proc	draw_main_ui: near

	lda		CHARCOLOR
	sta		byte0

	jsr     CLRSCR

	ldy		#0
	ldx		#0
	lda     #24
	sta		arg0
	sta		arg1
	jsr     draw_box_border

	ldy		#23
	ldx		#0
	lda     #17
	sta		arg0
	lda     #9
	sta		arg1
	jsr     draw_box_border

	ldy		#23
	ldx		#8
	lda     #17
	sta		arg0
	lda     #16
	sta		arg1
	jsr     draw_box_border

	lda     #$07
	sta     CHARCOLOR

	ldy		#25
	ldx		#0
	jsr		goto
	lda     #<(playerName)
	ldx     #>(playerName)
	jsr     print

	ldy		#25
	ldx		#2
	jsr		goto
	lda     #<(health_str)
	ldx     #>(health_str)
	jsr     print

	ldy		#25
	ldx		#3
	jsr		goto
	lda     #<(stamina_str)
	ldx     #>(stamina_str)
	jsr     print

	ldy		#25
	ldx		#4
	jsr		goto
	lda     #<(power_str)
	ldx     #>(power_str)
	jsr     print

	ldy		#25
	ldx		#5
	jsr		goto
	lda     #<(exp_str)
	ldx     #>(exp_str)
	jsr     print

	ldy		#25
	ldx		#6
	jsr		goto
	lda     #<(gold_str)
	ldx     #>(gold_str)
	jsr     print

	jsr     draw_stats

	lda     #WHITE
	sta     $D825

	show_direction

	lda     byte0
	sta		CHARCOLOR
	rts

.endproc
