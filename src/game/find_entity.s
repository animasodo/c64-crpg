; ---------------------------------------------------------------
; find_entity
;   scan the entity list and return its number if one has been found
;   otherwise, return $FF
;
; in:  X = x coordinate to scan
;      Y = y coordinate to scan
;
; out: A = index of entity if found, $FF if not
; ---------------------------------------------------------------

	.autoimport	on
	.importzp	tmp1, tmp2
	.export		find_entity
	.include    "c64.inc"
	.include    "definitions.inc"

.segment	"CODE"

find_entity:
    sty     tmp1
    stx     tmp2
    ldy     #$00
loop:
    lda     entity_x,y
    cmp     tmp2
    bne     skip
    lda     entity_y,y
    cmp     tmp1
    bne     skip

    tya
    rts
skip:
    iny
    cpy     #$08
    bne     loop
    lda     #$FF
    rts
