
	.autoimport		on
	.importzp		arg0, arg1, ptr1
	.export         __STARTUP__ : absolute = 1      ; Mark as startup

	.include        "zeropage.inc"
	.include        "c64.inc"
	.include        "cbm_kernal.inc"
	.include        "definitions.inc"
	.include        "macros.inc"
	.include		"manifest.inc"

; ------------------------------------------------------------------------
; startup code
; ------------------------------------------------------------------------

.segment        "STARTUP"

start:
	jsr		CLRSCR
	
	ldx     #$00
	ldy     #$00
	lda     #$28
	sta     arg0
	lda     #$19
    sta     arg1
	jsr     draw_box_border

	lda     #$07
	sta     CHARCOLOR

	ldx     #$02
	ldy     #$02
	jsr     goto
	lda     #<(S0014)
	ldx     #>(S0014)
	jsr     print

	ldx     #$04
	ldy     #$02
	jsr     goto
	lda     #<(S0015)
	ldx     #>(S0015)
	jsr     print

	lda     #$01
	sta     CHARCOLOR

j0:	jsr     _cgetc
    cmp     #'n'
    beq     correct
    cmp     #'l'
    beq     correct
    jmp     j0

correct:
	jsr     printchar

	lda     #$07
	sta     CHARCOLOR

	ldy     #$02
	ldx     #$06
	jsr     goto
	lda     #<(S0016)
	ldx     #>(S0016)
	jsr     print

	lda     #$01
	sta     CHARCOLOR

	lda     #$09
	jsr     read_string

	lda     #<(buffer_prompt)
	ldx     #>(buffer_prompt)
	sta		ptr1
	stx		ptr1+1
	lda     #<(playerName)
	ldx     #>(playerName)
	jsr     strcpy

	lda		#$00
	sta		playerInput
	sta		direction

	; load player sprites
	; destination
	lda     #<$CC00
    sta     ptr1
	lda     #>$CC00
    sta     ptr1+1
    ; length
    lda     #<PLAYER_MINOTAUR_SPRITE_SIZE
    sta     ptr2
    lda     #>PLAYER_MINOTAUR_SPRITE_SIZE
    sta     ptr2+1

	lda		#PLAYER_MINOTAUR_SPRITE_TRACK
	ldx		#PLAYER_MINOTAUR_SPRITE_SECTOR
    jsr     load_from_ts

	; load entity sprite
	; destination
	lda     #<$CD00
    sta     ptr1
	lda     #>$CD00
    sta     ptr1+1
    ; length
    lda     #<ENTITY_SPRITE_SIZE
    sta     ptr2
    lda     #>ENTITY_SPRITE_SIZE
    sta     ptr2+1

	lda		#ENTITY_SPRITE_TRACK
	ldx		#ENTITY_SPRITE_SECTOR
    jsr     load_from_ts

	; initialize player properties
	ldy		#<(player_parameters_end - player_parameters)
:	sta		player_parameters,y
	dey
	bne		:-

	jmp		main

.segment	"RODATA"

S0015:
	.byte	"(N)ew game or (L)oad game? ", 0
S0014:
	.byte	"Welcome to the CRPG demo!", 0
S0016:
	.byte	"Name of the player: ", 0