extends "res://scripts/grid_mover.gd"

const ESCENA_FANTASMA := preload("res://game/ghost.tscn")

@onready var camara: Camera2D = $Camera2D
@onready var zona_retorno: Area2D = $ZonaRetorno

var fantasma = null  # instancia de ghost.tscn mientras está fuera del cuerpo
var puede_volver: bool = false

func _ready() -> void:
	super()
	zona_retorno.body_entered.connect(_on_zona_retorno_body_entered)
	zona_retorno.body_exited.connect(_on_zona_retorno_body_exited)
	camara.make_current()

## La llama ObjetoT (Trap) con call_deferred.
func salir_del_cuerpo() -> void:
	if not activo or fantasma != null:
		return

	activo = false
	puede_volver = false

	fantasma = ESCENA_FANTASMA.instantiate()
	fantasma.tile_size = tile_size
	fantasma.grid_size = grid_size
	fantasma.grid_pos = grid_pos
	get_parent().add_child(fantasma)
	fantasma.get_node("Camera2D").make_current()

func volver_al_cuerpo() -> void:
	if fantasma == null:
		return

	camara.make_current()
	fantasma.queue_free()
	fantasma = null
	puede_volver = false
	activo = true

func _on_zona_retorno_body_entered(body: Node2D) -> void:
	if body == fantasma and puede_volver:
		volver_al_cuerpo()

func _on_zona_retorno_body_exited(body: Node2D) -> void:
	if body == fantasma:
		puede_volver = true
