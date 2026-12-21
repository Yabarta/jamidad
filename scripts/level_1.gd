extends Node2D

@export var tile_size: int = 64
@export var grid_size: Vector2i = Vector2i(18, 12)
@export var bg_color: Color = Color(0.14, 0.16, 0.20)
@export var grid_line_color: Color = Color(1.0, 1.0, 1.0, 0.08)
@export var border_color: Color = Color(0.85, 0.9, 1.0, 0.45)

@onready var dog: Node2D = $dog

func _ready() -> void:
	if dog == null:
		return
	dog.tile_size = tile_size
	dog.grid_size = grid_size
	dog.grid_pos = Vector2i(1, 1)
	dog.position = dog._grid_to_world(dog.grid_pos)
	queue_redraw()

func _draw() -> void:
	var total_size := Vector2(grid_size) * float(tile_size)

	draw_rect(Rect2(Vector2.ZERO, total_size), bg_color, true)

	for x in range(1, grid_size.x):
		var px := float(x * tile_size)
		draw_line(Vector2(px, 0.0), Vector2(px, total_size.y), grid_line_color, 1.0)

	for y in range(1, grid_size.y):
		var py := float(y * tile_size)
		draw_line(Vector2(0.0, py), Vector2(total_size.x, py), grid_line_color, 1.0)

	draw_rect(Rect2(Vector2.ZERO, total_size), border_color, false, 2.0)
