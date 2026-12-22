@abstract
class_name ElementEffect
extends Resource

@export var display_name: String = ""
@export var color: Color = Color.WHITE
@export var gift_texture: Texture2D
@export var wood_texture: Texture2D

func on_received(_wood: Wood) -> void:
	pass

func on_bump(_wood: Wood, _other: GridObject) -> void:
	pass

func gives_power() -> bool:
	return false
