extends CanvasLayer
## Fundido a negro al reiniciar. Es un autoload para que siga vivo
## mientras el nivel se vuelve a cargar.

@export var duracion_cierre: float = 0.3
@export var duracion_en_negro: float = 0.1
@export var duracion_apertura: float = 0.3

var en_curso: bool = false

@onready var _negro: ColorRect = $Negro


func reiniciar_nivel() -> void:
	if en_curso:
		return
	en_curso = true
	_negro.modulate.a = 0.0
	_negro.show()
	var tween: Tween = create_tween()
	tween.tween_property(_negro, "modulate:a", 1.0, duracion_cierre)
	tween.tween_callback(get_tree().reload_current_scene)
	tween.tween_interval(duracion_en_negro)
	tween.tween_property(_negro, "modulate:a", 0.0, duracion_apertura)
	await tween.finished
	_negro.hide()
	en_curso = false
