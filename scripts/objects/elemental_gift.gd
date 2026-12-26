class_name ElementalGift
extends GridObject
## Regalo de Papá Noel con un elemento dentro. Si choca con una madera,
## la madera se queda con su elemento y el regalo desaparece.

@export var element: ElementEffect

@onready var _sprite: Sprite2D = %Sprite


func _ready() -> void:
	if element != null:
		_sprite.texture = element.gift_texture


func on_bump(other: GridObject) -> void:
	var wood: Wood = other as Wood
	if wood == null or element == null or not wood.can_receive_element():
		return
	wood.receive_element(element)
	Sounds.power_pickup.play()
	board.remove_object(self)
