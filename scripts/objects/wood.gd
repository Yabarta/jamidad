class_name Wood
extends GridObject

const FLOATING_ALPHA: float = 0.45
const FLOATING_FADE: float = 0.4
const FLOATING_HEIGHT: float = 6.0
const FLOATING_TIME: float = 0.6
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
	element.on_received(self)


func start_floating() -> void:
	blocks_dog = false
	z_index = 1
	create_tween().tween_property(self, "modulate:a", FLOATING_ALPHA, FLOATING_FADE)
	var tween: Tween = create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.tween_property(_sprite, "position:y", -FLOATING_HEIGHT, FLOATING_TIME)
	tween.tween_property(_sprite, "position:y", 0.0, FLOATING_TIME)


func on_bump(other: GridObject) -> void:
	if element != null:
		element.on_bump(self, other)
