class_name Dog
extends GridMover

const ESCENA_FANTASMA := preload("res://game/ghost.tscn")

@onready var camara: Camera2D = $Camera2D

var fantasma: GridMover = null

func _ready() -> void:
	super()
	camara.make_current()

func salir_del_cuerpo() -> void:
	if not activo or fantasma != null or board == null:
		return

	activo = false
	fantasma = ESCENA_FANTASMA.instantiate() as GridMover
	board.add_object(fantasma, cell)
	fantasma.get_node("Camera2D").make_current()

func volver_al_cuerpo() -> void:
	if fantasma == null:
		return

	camara.make_current()
	board.remove_object(fantasma)
	fantasma = null
	activo = true

func on_entered(mover: GridObject) -> void:
	if mover == fantasma:
		volver_al_cuerpo()
