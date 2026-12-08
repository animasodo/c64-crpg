
	.autoimport	on
	.importzp	ptr
	.export		walk
	.include    "c64.inc"
	.include    "definitions.inc"
	.include    "macros.inc"

.segment	"CODE"

.proc	walk: near

    ; calculate position pointer
	lda		mapWidth
	ldx		playery
	jsr		mul8x8
	clc
	adc     playerx
	bcc     :+
	inx
	:
	clc
	adc	 	#<(mapBuffer)
	sta    	ptr
	txa
	adc     #>(mapBuffer)
	sta     ptr+1

	ldy		#$00

    ; check key
	lda     playerInput
    and     #UP
	beq		skip_up
	ldx		#NORTH
	stx		direction

	lda		ptr
	sec
	sbc		mapWidth
	sta		ptr
	lda		ptr+1
	sbc		#$00
	sta		ptr+1
	lda		(ptr),y
	cmp		#$10
	bcs		end_up

; find entitys
	ldx		playerx
	ldy		playery
	dey
	jsr		find_entity
	bpl		end_up

	dec		playery
	lda		#<north_msg
	ldx		#>north_msg
	jmp		continue

end_up:
	jmp		end_key
skip_up:
	lda     playerInput
    and     #DOWN
	beq		skip_down
	ldx		#SOUTH
	stx		direction

	lda		ptr
	clc
	adc		mapWidth
	sta		ptr
	lda		ptr+1
	adc		#$00
	sta		ptr+1
	lda		(ptr),y
	cmp		#$10
	bcs		end_down

; find entity
	ldx		playerx
	ldy		playery
	iny
	jsr		find_entity
	bpl		end_down

	inc		playery
	lda		#<south_msg
	ldx		#>south_msg
	jmp		continue

end_down:
	jmp		end_key
skip_down:
	lda     playerInput
    and     #LEFT
	beq		skip_left
	ldx		#WEST
	stx		direction

	lda		ptr
	sec
	sbc		#$01
	sta		ptr
	lda		ptr+1
	sbc		#$00
	sta		ptr+1
	lda		(ptr),y
	cmp		#$10
	bcs		end_left

; find entity
	ldx		playerx
	dex
	ldy		playery
	jsr		find_entity
	bpl		end_left

	dec		playerx
	lda		#<west_msg
	ldx		#>west_msg
	jmp		continue

end_left:
	jmp		end_key
skip_left:
	lda     playerInput
    and     #RIGHT
	beq		skip_right
	ldx		#EAST
	stx		direction

	lda		ptr
	clc
	adc		#$01
	sta		ptr
	lda		ptr+1
	adc		#$00
	sta		ptr+1
	lda		(ptr),y
	cmp		#$10
	bcs		end_right

; find entity
	ldx		playerx
	inx
	ldy		playery
	jsr		find_entity
	bpl		end_right

	inc		playerx
	lda		#<east_msg
	ldx		#>east_msg
	jmp		continue

end_right:
skip_right:
end_key:
	jmp		end_warp

continue:
	jsr		message

	; set sprite direction
	lda		direction
	cmp		#SOUTH
	beq		:+
	cmp		#EAST
	beq		:+
	; NORTH/WEST
	; POKE(0xCBF8 + index, (pointer - 0xC000) / 64)
	lda		#($CCC0 - $C000) / 64
	sta		$CBF8 + 0
	jmp		skip_sprite_1
	:
	; SOUTH/EAST
	; POKE(0xCBF8 + index, (pointer - 0xC000) / 64)
	lda		#($CC40 - $C000) / 64
	sta		$CBF8 + 0
skip_sprite_1:

	ldy		#$04
	jsr		delay_frames

	ldy		#$00
warp_check:
	lda		playerx
	cmp		warp_x,y
	bne		skip_warp
	lda		playery
	cmp		warp_y,y
	bne		skip_warp

	lda		warp_script,y
	jsr		execute_script
	jmp		end_warp
skip_warp:
	iny
	cpy		#$08
	bne		warp_check
end_warp:

	jsr		set_camera
	show_direction
	jsr		drawmap

	; set sprite direction
	lda		direction
	cmp		#SOUTH
	beq		:+
	cmp		#EAST
	beq		:+
	; NORTH/WEST
	; POKE(0xCBF8 + index, (pointer - 0xC000) / 64)
	lda		#($CC80 - $C000) / 64
	sta		$CBF8 + 0
	jmp		skip_sprite_2
	:
	; SOUTH/EAST
	; POKE(0xCBF8 + index, (pointer - 0xC000) / 64)
	lda		#($CC00 - $C000) / 64
	sta		$CBF8 + 0
skip_sprite_2:

	ldy		#$02
	jsr		delay_frames

	rts

.endproc

north_msg:
	.byte	"North", 0
south_msg:
	.byte	"South", 0
west_msg:
	.byte	"West", 0
east_msg:
	.byte	"East", 0