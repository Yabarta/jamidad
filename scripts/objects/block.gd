class_name Block
extends GridObject

const FLOATING_ALPHA: float = 0.45
const FLOATING_FADE: float = 0.25

var is_floating: bool = false


func start_floating() -> void:
	if is_floating:
		return
	is_floating = true
	blocks_dog = false
	# Se dibuja por encima de lo que pase por debajo.
	z_index = 1
	create_tween().tween_property(self, "modulate:a", FLOATING_ALPHA, FLOATING_FADE)
