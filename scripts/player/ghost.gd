class_name Ghost
extends AnimatedGridMover

@export var altura_flotacion: float = 3.0
@export var duracion_flotacion: float = 1.8

func _ready() -> void:
	is_soul = true
	super()
	_fly()

func _fly() -> void:
	var y_inicial: float = anim.position.y
	var flotacion: Tween = create_tween().set_loops()
	flotacion.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	flotacion.tween_property(anim, "position:y", y_inicial - altura_flotacion, duracion_flotacion * 0.5)
	flotacion.tween_property(anim, "position:y", y_inicial, duracion_flotacion * 0.5)
