class_name PowerPlatform
extends GridObject

const POWERED_COLOR: Color = Color(0.4, 1.0, 1.0)

@export var fans: Array[Fan] = []

var _is_powered: bool = false

@onready var _sprite: Sprite2D = %Sprite


func on_board_changed() -> void:
	var has_power: bool = _has_charged_wood()
	if has_power == _is_powered:
		return
	_is_powered = has_power
	if _is_powered:
		Sounds.zap.play()
	_sprite.modulate = POWERED_COLOR if _is_powered else Color.WHITE
	for fan: Fan in fans:
		fan.set_active(not _is_powered)


func _has_charged_wood() -> bool:
	for other: GridObject in board.get_objects_at(cell):
		var wood: Wood = other as Wood
		if wood != null and wood.is_charged():
			return true
	return false
