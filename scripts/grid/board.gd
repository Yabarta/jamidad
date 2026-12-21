class_name Board
extends Node2D

@export var tile_size: int = 64

@export var size_in_cells: Vector2i = Vector2i(18, 12)

var _objects: Array[GridObject] = []


func _ready() -> void:
	for child: Node in get_children():
		var grid_object: GridObject = child as GridObject
		if grid_object != null:
			_register(grid_object)


func _register(grid_object: GridObject) -> void:
	grid_object.cell = _position_to_cell(grid_object.position)
	grid_object.position = _cell_to_position(grid_object.cell)
	_objects.append(grid_object)


func _position_to_cell(pixel_position: Vector2) -> Vector2i:
	return Vector2i((pixel_position / float(tile_size)).floor())


func _cell_to_position(cell: Vector2i) -> Vector2:
	return Vector2(cell * tile_size)
