class_name GridObject
extends Node2D

@export var blocks_dog: bool = true
@export var blocks_soul: bool = false
@export var is_pushable: bool = false
@export var is_pushable_by_soul: bool = false
@export var is_soul: bool = false
@export var move_duration: float = 0.15

var cell: Vector2i = Vector2i.ZERO
var board: Board = null
var _tween: Tween = null

func slide_to(target_position: Vector2) -> void:
	if _tween != null and _tween.is_running():
		_tween.kill()
	if move_duration <= 0.0:
		position = target_position
		return
	_tween = create_tween()
	_tween.tween_property(self, "position", target_position, move_duration)


func is_blocked_by(obstacle: GridObject) -> bool:
	if is_soul:
		return obstacle.blocks_soul
	return obstacle.blocks_dog


func can_be_pushed_by(mover: GridObject) -> bool:
	return is_pushable and not mover.is_soul


func on_entered(_mover: GridObject) -> void:
	pass

func on_bump(_other: GridObject) -> void:
	pass
	
func on_board_changed() -> void:
	pass
