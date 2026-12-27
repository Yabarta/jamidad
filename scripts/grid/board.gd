class_name Board
extends Node2D

@export var tile_size: int = 48
@export var size_in_cells: Vector2i = Vector2i(14, 10)

@export var es_nivel_final: bool = false

@export_group("Colores")
@export var background_color: Color = Color(0.0, 0.0, 0.0, 0.0)
@export var grid_line_color: Color = Color(1.0, 1.0, 1.0, 0.08)
@export var border_color: Color = Color(0.85, 0.9, 1.0, 0.45)

var _objects: Array[GridObject] = []


func _ready() -> void:
	PauseMenu.enter_level(self)
	_poner_musica()
	for child: Node in get_children():
		var grid_object: GridObject = child as GridObject
		if grid_object != null:
			_register(grid_object)
	queue_redraw()

func _exit_tree() -> void:
	PauseMenu.leave_level(self)

func _poner_musica() -> void:
	var musica: AudioStreamPlayer = FinalMusic if es_nivel_final else LevelMusic
	for otra: AudioStreamPlayer in [MenuMusic, LevelMusic, FinalMusic]:
		if otra != musica:
			otra.stop()
	if not musica.playing:
		musica.play()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		_reiniciar()

func _reiniciar() -> void:
	if Transition.en_curso or LevelTransition._waiting_for_input:
		return
	process_mode = Node.PROCESS_MODE_DISABLED
	Transition.reiniciar_nivel()

func _draw() -> void:
	var total_size: Vector2 = Vector2(size_in_cells * tile_size)
	draw_rect(Rect2(Vector2.ZERO, total_size), background_color, true)
	for x: int in range(1, size_in_cells.x):
		var line_x: float = float(x * tile_size)
		draw_line(Vector2(line_x, 0.0), Vector2(line_x, total_size.y), grid_line_color, 1.0)
	for y: int in range(1, size_in_cells.y):
		var line_y: float = float(y * tile_size)
		draw_line(Vector2(0.0, line_y), Vector2(total_size.x, line_y), grid_line_color, 1.0)
	draw_rect(Rect2(Vector2.ZERO, total_size), border_color, false, 2.0)

func try_move(mover: GridObject, direction: Vector2i, can_push: bool = true) -> bool:
	var target: Vector2i = mover.cell + direction
	if not is_inside(target):
		return false
	for other: GridObject in get_objects_at(target):
		if not _blocks(other, mover):
			continue
		mover.on_bump(other)
		if not has_object(mover):
			return true
		if not has_object(other):
			continue
		if not can_push or not _can_push(mover, other):
			return false
		if other.cell_size != Vector2i.ONE:
			return false
		if not try_move(other, direction, false):
			return false
		if mover is Dog:
			Sounds.wood_step.play()
	mover.cell = target
	mover.slide_to(cell_to_position(target))
	for other: GridObject in get_objects_at(target):
		if other != mover:
			other.on_entered(mover)
	_notify_changed()
	return true

func _notify_changed() -> void:
	for grid_object: GridObject in _objects.duplicate():
		grid_object.on_board_changed()

func add_object(grid_object: GridObject, at_cell: Vector2i) -> void:
	add_child(grid_object)
	grid_object.cell = at_cell
	_place_object_at_cell(grid_object, at_cell)
	_register(grid_object)

func has_object(grid_object: GridObject) -> bool:
	return _objects.has(grid_object)

func remove_object(grid_object: GridObject) -> void:
	release_object(grid_object)
	grid_object.queue_free()

func release_object(grid_object: GridObject) -> void:
	_objects.erase(grid_object)

func get_objects_at(cell: Vector2i) -> Array[GridObject]:
	var found: Array[GridObject] = []
	for grid_object: GridObject in _objects:
		if grid_object.occupies_cell(cell):
			found.append(grid_object)
	return found

func is_inside(cell: Vector2i) -> bool:
	return cell.x >= 0 and cell.y >= 0 and cell.x < size_in_cells.x and cell.y < size_in_cells.y

func cell_to_position(cell: Vector2i) -> Vector2:
	return Vector2(cell * tile_size) + Vector2.ONE * (tile_size * 0.5)

func _place_object_at_cell(grid_object: GridObject, at_cell: Vector2i) -> void:
	if grid_object.cell_size == Vector2i.ONE:
		grid_object.position = cell_to_position(at_cell)
	else:
		grid_object.position = Vector2(at_cell * tile_size)

func _can_push(mover: GridObject, other: GridObject) -> bool:
	if mover.is_soul:
		return other.is_pushable_by_soul
	return other.is_pushable

func _blocks(obstacle: GridObject, mover: GridObject) -> bool:
	if mover.is_soul:
		return obstacle.blocks_soul
	if mover is GridMover:
		return obstacle.blocks_dog
	return obstacle.blocks_dog or obstacle.blocks_soul

func _register(grid_object: GridObject) -> void:
	grid_object.board = self
	grid_object.cell = _position_to_cell(grid_object.position)
	_place_object_at_cell(grid_object, grid_object.cell)
	_objects.append(grid_object)

func _position_to_cell(pixel_position: Vector2) -> Vector2i:
	return Vector2i((pixel_position / float(tile_size)).floor())
