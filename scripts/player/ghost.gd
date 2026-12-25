class_name Ghost
extends AnimatedGridMover

## Píxeles que sube el sprite al flotar.
@export var altura_flotacion: float = 3.0
## Segundos que tarda en subir y volver a bajar.
@export var duracion_flotacion: float = 1.8

func _ready() -> void:
	is_soul = true
	super()
	_flotar()

## Mueve solo el sprite: la posición del nodo la usa el tablero para las casillas.
func _flotar() -> void:
	var y_inicial: float = anim.position.y
	var flotacion: Tween = create_tween().set_loops()
	flotacion.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	flotacion.tween_property(anim, "position:y", y_inicial - altura_flotacion, duracion_flotacion * 0.5)
	flotacion.tween_property(anim, "position:y", y_inicial, duracion_flotacion * 0.5)
