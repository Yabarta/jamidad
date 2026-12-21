extends GridMover

const ESCENA_FANTASMA := preload("res://game/ghost.tscn")

@onready var camara: Camera2D = $Camera2D
@onready var zona_retorno: Area2D = $ZonaRetorno

var fantasma = null 
var puede_volver: bool = false

func _ready() -> void:
	super()
	zona_retorno.body_entered.connect(_on_zona_retorno_body_entered)
	zona_retorno.body_exited.connect(_on_zona_retorno_body_exited)
	camara.make_current()

func salir_del_cuerpo() -> void:
	if not activo or fantasma != null or board == null:
		return

	activo = false
	puede_volver = false

	fantasma = ESCENA_FANTASMA.instantiate()
	board.add_object(fantasma, cell)
	fantasma.get_node("Camera2D").make_current()

func volver_al_cuerpo() -> void:
	if fantasma == null:
		return

	camara.make_current()
	board.remove_object(fantasma)
	fantasma = null
	puede_volver = false
	activo = true

func _on_zona_retorno_body_entered(body: Node2D) -> void:
	if body == fantasma and puede_volver:
		volver_al_cuerpo()

func _on_zona_retorno_body_exited(body: Node2D) -> void:
	if body == fantasma:
		puede_volver = true
