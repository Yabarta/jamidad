class_name Power
extends GridObject

@export var consumed_on_use: bool = false


func apply_to(_block: Block) -> void:
	pass


func is_blocked_by(obstacle: GridObject) -> bool:
	return obstacle.blocks_dog or obstacle.blocks_soul


func can_be_pushed_by(mover: GridObject) -> bool:
	return is_pushable and mover.is_soul


func on_blocked_by(obstacle: GridObject) -> void:
	var block: Block = obstacle as Block
	if block == null:
		return
	apply_to(block)
	if consumed_on_use:
		board.remove_object(self)
