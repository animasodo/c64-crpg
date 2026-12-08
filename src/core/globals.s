
	.export		playerName
	.export		playerx
	.export		playery
	.export		camerax
	.export		cameray
	.export		direction
	.export		playerHealth
	.export		playerStamina
	.export		playerPower
	.export		playerExp
	.export		gold
	.export		species
	.export		keys
	.export		inventory, item_id, item_quantity
	.export		mapId
	.export		flags
	.export		mapWidth
	.export		mapHeight
	.export		mapBuffer
	.export		warps, warp_x, warp_y, warp_script
	.export		entities, entity_x, entity_y, entity_type
	.export		script_blob, script_count, script_ptr_table, script_data
	.export		itoa_buffer
	.export		frameCount
	.export		playerInput
	.export		lastKey
	.export		buffer_prompt
	.export		game_save, end_game_save

	.export		player_parameters, player_parameters_end

.segment	"BSS"

	game_save:

		playerName:
			.res	10,$00
		playerx:
			.res	1,$00
		playery:
			.res	1,$00
		direction:
			.res	1,$00

	player_parameters: ; label for initializing stuff

		playerHealth:
			.res	1,$00
		playerStamina:
			.res	1,$00
		playerPower:
			.res	1,$00
		playerExp:
			.res	2,$00
		gold:
			.res	2,$00
		species:
			.res	1,$00
		keys:
			.res	1,$00

		inventory:
			item_id:
				.res	10
			item_quantity:
				.res	10
		flags:
			.res	8

	player_parameters_end:

		mapId:
			.res	1

	end_game_save:

	camerax:
		.res	1
	cameray:
		.res	1
	mapWidth:
		.res	1
	mapHeight:
		.res	1
	mapBuffer:
		.res	4096

	warps:
		warp_x:
			.res	8
		warp_y:
			.res	8
		warp_script:
			.res	8
	entities:
		entity_x:
			.res	8
		entity_y:
			.res	8
		entity_type:
			.res	8
	
	script_blob:
		script_count:
			.res	1
		script_ptr_table:
			.res	32 ; 16 scripts * 2 bytes, i feel like that's a good number
		script_data:
			.res	512

	itoa_buffer:
		.res	7
	frameCount:
		.res	1
	playerInput:
		.res	1
	lastKey:
		.res	1
	buffer_prompt:
		.res	20

.segment	"ZEROPAGE" : zeropage

    .exportzp byte0, byte1, byte2, byte3, byte4, byte5, byte6, byte7
    .exportzp uint0, uint1, int0, int1
    .exportzp idx8, jdx8, idx16, jdx16
    .exportzp ptr
    .exportzp arg0, arg1, arg2, arg3
    .exportzp irqbyte0, irqbyte1, irqbyte2, irqbyte3

	; for "higher-level" subroutines
    byte0:     .res 1
    byte1:     .res 1
    byte2:     .res 1
    byte3:     .res 1
    byte4:     .res 1
    byte5:     .res 1
    byte6:     .res 1
    byte7:     .res 1

    uint0:     .res 2
    uint1:     .res 2
    int0:      .res 2
    int1:      .res 2

    idx8:      .res 1
    jdx8:      .res 1
    idx16:     .res 2
    jdx16:     .res 2

    ptr:       .res 2

    ; for argument passing purposes, when there aren't enough registers
    arg0:       .res 1
    arg1:       .res 1
    arg2:       .res 1
    arg3:       .res 1

    ; ONLY FOR IRQ ROUTINE PURPOSES
    irqbyte0:   .res 1
    irqbyte1:   .res 1
    irqbyte2:   .res 1
    irqbyte3:   .res 1

.segment	"RODATA"

	.export		dir_char

	dir_char:
		.byte	$61, $62, $63, $64
