class_name GridMover
extends GridObject

@export var hold_delay: float = 0.2
@export var step_cooldown: float = 0.3

var activo: bool = true:
	set(valor):
		activo = valor
		_reiniciar_input()

var _held_dir: Vector2i = Vector2i.ZERO
var _buffered_dir: Vector2i = Vector2i.ZERO
var _step_timer: float = 0.0
var _repeat_timer: float = 0.0

func _pre_move(_dir: Vector2i) -> void:
	pass

func _on_move_started(_dir: Vector2i) -> void:
	pass

func _on_move_ended() -> void:
	pass

func _on_move_blocked(_dir: Vector2i) -> void:
	pass

func _ready() -> void:
	super._ready()
	_reiniciar_input()

func _process(delta: float) -> void:
	if not activo:
		return

	if _step_timer > 0.0:
		_step_timer -= delta

	var dir := _get_input_dir()
	if dir != _held_dir:
		_held_dir = dir
		_repeat_timer = hold_delay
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
	if _step_timer > 0.0 or board == null:
		return
	_pre_move(dir)
	if board.try_move(self, dir):
		_step_timer = step_cooldown
		_on_move_started(dir)
	else:
		_on_move_blocked(dir)

func _reiniciar_input() -> void:
	_held_dir = _get_input_dir()
	_buffered_dir = Vector2i.ZERO
	_repeat_timer = hold_delay
