class_name Fan
extends Node2D

@export var wind_scene: PackedScene
@export var board: Board
@export var start_cell: Vector2i = Vector2i.ZERO
@export var wind_dir: Vector2i = Vector2i.RIGHT
@export var range_cells: int = 5

func _ready() -> void:
	await get_tree().process_frame
	board = get_tree().current_scene.find_child("Board", true, false) as Board
	
	if board == null:
		for node in get_tree().current_scene.find_children("*", "Node2D", true, false):
			if node is Board:
				board = node
				break
	
	if board != null:
		var fan_cell := start_cell - wind_dir
		global_position = board.to_global(Vector2(fan_cell) * 64.0 + Vector2(32.0, 32.0))
				
	spawn_wind()

func spawn_wind() -> void:
	if wind_scene == null or board == null:
		return

	var current_cell := start_cell
	for i in range(range_cells):
		var wind := wind_scene.instantiate() as Wind
		wind.push_dir = wind_dir
		board.add_object(wind, current_cell)
		current_cell += wind_dir
