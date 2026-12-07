extends Node3D

const NUMBER_OF_BLOCKS:int = 9
@onready var number_free_blocks: int = NUMBER_OF_BLOCKS
@onready var furthest_block_position_x: float = 0
@onready var block_spacing: float = 3.0
@onready var tweens_working: bool = false
@onready var distance_factor: float = 1
var block_array: Array[Block]
var free_blocks: Array[bool]
var put_position: float
var mask_blocks_to_put: int



func _ready() -> void:
	free_blocks.resize(NUMBER_OF_BLOCKS)
	free_blocks.fill(true)
	block_array.resize(NUMBER_OF_BLOCKS)
	for i in range(0,NUMBER_OF_BLOCKS):
		block_array[i] = Block.new()
		block_array[i].position.y = -1
		%Stage/Blocks.add_child(block_array[i])

func _process(delta: float) -> void:
	if !$"..".playing:
		return
	%PlayerBall.apply_force(Vector3(-(distance_factor+10)*delta,0, 180*delta*(Input.get_action_strength("ui_left") - Input.get_action_strength("ui_right"))), Vector3(0,0.5,0))
	$Floor.position.x = -35 + %PlayerBall.position.x
	distance_factor =  sqrt(-%PlayerBall.position.x+1)
	block_spacing = 0.3*distance_factor+2
	if number_free_blocks > 1:
		put_position = max(furthest_block_position_x+block_spacing, -%PlayerBall.position.x + 10)
		mask_blocks_to_put = randi_range(1,6)
		for i in range(0, NUMBER_OF_BLOCKS):
			if mask_blocks_to_put == 0:
				break
			elif free_blocks[i]:
				free_blocks[i] = false
				number_free_blocks-=1
				if mask_blocks_to_put >= 4:
					mask_blocks_to_put -= 4
					block_array[i].put_block(2, -put_position)
				elif mask_blocks_to_put >= 2:
					mask_blocks_to_put -= 2
					block_array[i].put_block(1, -put_position)
				elif mask_blocks_to_put >= 1:
					mask_blocks_to_put -= 1
					block_array[i].put_block(0, -put_position)
		furthest_block_position_x = put_position + 6
		
	elif number_free_blocks < 9 and !tweens_working:
		for i in range(0, NUMBER_OF_BLOCKS):
			if !free_blocks[i] and block_array[i].position.x-3 > %PlayerBall.position.x:
				block_array[i].unput_block()
				tweens_working = true
				await block_array[i].block_freed
				number_free_blocks+=1
				free_blocks[i] = true
				tweens_working = false
	if %PlayerBall.position.y < 0 or %PlayerBall.linear_velocity.x>0 or Input.is_action_just_pressed("restart"):
		$"..".playing = false
		$"..".show_death_screen()
		
func reset() -> void:
	free_blocks.fill(true)
	for i in block_array:
		i.unput_block(2)
	tweens_working = false
	furthest_block_position_x = 0
	block_spacing = 3.0
	number_free_blocks = NUMBER_OF_BLOCKS
	distance_factor = 1
