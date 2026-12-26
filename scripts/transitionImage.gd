extends Node2D

@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var texture_rect: TextureRect = $CanvasLayer/TextureRect
@onready var label: Label = $CanvasLayer/Label

var _next_level_path: String = ""
var _waiting_for_input: bool = false

func _ready() -> void:
	canvas_layer.hide()
	_waiting_for_input = false

func start_transition(image: Texture2D, level_path: String) -> void:
	_next_level_path = level_path
	texture_rect.texture = image
	
	canvas_layer.show()
	_waiting_for_input = true

func _unhandled_input(event: InputEvent) -> void:
	if not _waiting_for_input:
		return
		
	if event.is_action_pressed("ui_accept"):
		_waiting_for_input = false
		canvas_layer.hide()
		get_tree().change_scene_to_file(_next_level_path)
