class_name GridObject
extends Node2D

@export var blocks_dog: bool = true
@export var blocks_soul: bool = false
@export var is_pushable: bool = false
@export var is_pushable_by_soul: bool = false
@export var is_soul: bool = false
@export var move_duration: float = 0.15
@export var transparent_in_game: bool = false

@export var cell_size: Vector2i = Vector2i.ONE:
	set(value):
		cell_size = Vector2i(maxi(1, value.x), maxi(1, value.y))
		if is_node_ready():
			_apply_visual_size()

var cell: Vector2i = Vector2i.ZERO
var board: Board = null
var _tween: Tween = null

func _ready() -> void:
	_apply_visual_size()
	if transparent_in_game:
		var sprite := _find_sprite()
		if sprite != null:
			sprite.modulate.a = 0.0

func _apply_visual_size() -> void:
	var sprite := _find_sprite()
	if sprite == null:
		return
	var is_multi_cell := cell_size != Vector2i.ONE
	if not is_multi_cell:
		sprite.centered = true
		sprite.position = Vector2.ZERO
		return

	scale = Vector2.ONE
	sprite.centered = false
	sprite.position = Vector2.ZERO
	var target_px := Vector2(cell_size) * float(get_tile_size())
	var tex_px := Vector2.ZERO
	if sprite.region_enabled:
		tex_px = sprite.region_rect.size
	elif sprite.texture != null:
		tex_px = sprite.texture.get_size()

	if tex_px.x > 0.0 and tex_px.y > 0.0:
		sprite.scale = target_px / tex_px
	else:
		sprite.scale = Vector2(cell_size)

func _find_sprite() -> Sprite2D:
	for child: Node in get_children():
		if child is Sprite2D:
			return child as Sprite2D
	return null

func slide_to(target_position: Vector2) -> void:
	if _tween != null and _tween.is_running():
		_tween.kill()
	if move_duration <= 0.0:
		position = target_position
		return
	_tween = create_tween()
	_tween.tween_property(self, "position", target_position, move_duration)

func wait_until_still() -> void:
	if _tween != null and _tween.is_running():
		await _tween.finished

func on_entered(_mover: GridObject) -> void:
	pass

func on_bump(_other: GridObject) -> void:
	pass

func on_board_changed() -> void:
	pass

func get_tile_size() -> int:
	if board != null:
		return board.tile_size
	var parent_board := get_parent() as Board
	return parent_board.tile_size if parent_board != null else 48

func occupies_cell(target: Vector2i) -> bool:
	return (
		target.x >= cell.x and target.x < cell.x + cell_size.x
		and target.y >= cell.y and target.y < cell.y + cell_size.y
	)
