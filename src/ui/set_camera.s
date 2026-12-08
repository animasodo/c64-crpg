; ---------------------------------------------------------------
; set_camera
;   set the position of the camera and the sprite
; ---------------------------------------------------------------

	.autoimport	on
	.export		set_camera
	.include    "c64.inc"
	.include    "definitions.inc"

.segment	"CODE"

.proc	set_camera: near

	lda     playerx
	sec
	sbc		#$05
	sta		camerax

	lda     playery
	sec
	sbc		#$05
	sta		cameray

	rts

.endproc
