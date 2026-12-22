class_name Wood
extends GridObject

var element: ElementEffect = null

@onready var _sprite: Sprite2D = %Sprite

func can_receive_element() -> bool:
	return element == null

func is_charged() -> bool:
	return element != null and element.gives_power()

func receive_element(new_element: ElementEffect) -> void:
	element = new_element
	if element.wood_texture != null:
		_sprite.texture = element.wood_texture
	else:
		_sprite.modulate = element.color


func on_bump(other: GridObject) -> void:
	if element != null:
		element.on_bump(self, other)
