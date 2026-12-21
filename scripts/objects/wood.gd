class_name Wood
extends GridObject
## Bloque de madera. Puede quedarse con el elemento de un regalo.

var element: ElementEffect = null

@onready var _sprite: Sprite2D = %Sprite


## Si todavía no tiene ningún elemento.
func can_receive_element() -> bool:
	return element == null


func receive_element(new_element: ElementEffect) -> void:
	element = new_element
	if element.wood_texture != null:
		_sprite.texture = element.wood_texture
	else:
		_sprite.modulate = element.color


func on_bump(other: GridObject) -> void:
	if element != null:
		element.on_bump(self, other)
