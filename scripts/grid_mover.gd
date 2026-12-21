extends CharacterBody2D

@export var tile_size: int = 64
@export var grid_size: Vector2i = Vector2i(18, 12)

@export var move_duration: float = 0.15
@export var dash_delay: float = 0.2
@export var hold_delay: float = 0.2
@export var step_cooldown: float = 0.3

var activo: bool = true:
	set(valor):
		activo = valor
		_reiniciar_input()

var grid_pos: Vector2i = Vector2i.ZERO
var _held_dir: Vector2i = Vector2i.ZERO
var _buffered_dir: Vector2i = Vector2i.ZERO
var _step_timer: float = 0.0
var _repeat_timer: float = 0.0
var _tween: Tween

func _ready() -> void:
	position = _grid_to_world(grid_pos)
	_reiniciar_input()

func _process(delta: float) -> void:
	if not activo:
		return

	if _step_timer > 0.0:
		_step_timer -= delta

	var dir := _get_input_dir()

	if dir != _held_dir:
		_held_dir = dir
		_repeat_timer = dash_delay
		if dir != Vector2i.ZERO:
			if _step_timer > 0.0:
				_buffered_dir = dir
			else:
				_try_move(dir)
		else:
			_buffered_dir = Vector2i.ZERO
	elif dir != Vector2i.ZERO:
		if _step_timer <= 0.0 and _buffered_dir != Vector2i.ZERO:
			var next_dir := _buffered_dir
			_buffered_dir = Vector2i.ZERO
			_try_move(next_dir)
			return

		_repeat_timer -= delta
		if _repeat_timer <= 0.0:
			_repeat_timer = hold_delay
			_try_move(dir)

func _get_input_dir() -> Vector2i:
	if Input.is_action_pressed("move_up"): return Vector2i.UP
	if Input.is_action_pressed("move_down"): return Vector2i.DOWN
	if Input.is_action_pressed("move_left"): return Vector2i.LEFT
	if Input.is_action_pressed("move_right"): return Vector2i.RIGHT
	return Vector2i.ZERO

func _try_move(dir: Vector2i) -> void:
	if _step_timer > 0.0:
		return

	var next_pos := grid_pos + dir
	if next_pos.x < 0 or next_pos.y < 0 or next_pos.x >= grid_size.x or next_pos.y >= grid_size.y:
		return

	var desde := global_transform
	desde.origin = get_parent().to_global(_grid_to_world(grid_pos))
	if test_move(desde, Vector2(dir) * float(tile_size)):
		return

	_step_timer = step_cooldown
	grid_pos = next_pos
	var target := _grid_to_world(grid_pos)

	if move_duration <= 0.0:
		position = target
		return

	if _tween != null and _tween.is_running():
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(self, "position", target, move_duration)

func _grid_to_world(cell: Vector2i) -> Vector2:
	return Vector2(cell) * float(tile_size) + Vector2.ONE * (float(tile_size) * 0.5)

func _reiniciar_input() -> void:
	_held_dir = _get_input_dir()
	_buffered_dir = Vector2i.ZERO
	_repeat_timer = dash_delay
