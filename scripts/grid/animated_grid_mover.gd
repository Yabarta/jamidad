class_name AnimatedGridMover
extends GridMover

@export var idle_delay_sec: float = 2.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var _idle_timer: Timer = _crear_idle_timer()

var facing: Vector2i = Vector2i.DOWN
var _esperando_cierre: bool = false
var _slide_id: int = 0

func _ready() -> void:
	super._ready()
	if anim != null:
		anim.animation_looped.connect(_on_anim_end)
		anim.animation_finished.connect(_on_anim_end)
	_poner_en_reposo(facing)

func sincronizar_facing(dir: Vector2i) -> void:
	facing = dir
	_esperando_cierre = false
	_idle_timer.stop()
	_poner_en_reposo(facing)

func slide_to(target_position: Vector2) -> void:
	_slide_id += 1
	var current_id := _slide_id
	super(target_position)
	if move_duration <= 0.0:
		_on_move_ended()
	elif _tween != null and _tween.is_running():
		_tween.finished.connect(func() -> void:
			if current_id == _slide_id:
				_on_move_ended()
		, CONNECT_ONE_SHOT)

func _pre_move(dir: Vector2i) -> void:
	facing = dir

func _on_move_started(dir: Vector2i) -> void:
	facing = dir
	_esperando_cierre = false
	_idle_timer.stop()
	_reproducir(_dir_a_anim(dir))

func _on_move_ended() -> void:
	if activo and _get_input_dir() != Vector2i.ZERO:
		return
	if anim != null and anim.is_playing():
		_esperando_cierre = true
		return
	_poner_en_reposo(facing)

func _on_move_blocked(dir: Vector2i) -> void:
	_poner_en_reposo(dir)

func _on_anim_end() -> void:
	if not _esperando_cierre:
		return
	if not activo or _get_input_dir() == Vector2i.ZERO:
		_poner_en_reposo(facing)

func _poner_en_reposo(dir: Vector2i) -> void:
	facing = dir
	_esperando_cierre = false
	_congelar(facing)
	if facing == Vector2i.LEFT or facing == Vector2i.RIGHT:
		_idle_timer.start()
	else:
		_idle_timer.stop()

func _on_idle_timeout() -> void:
	if _esperando_cierre:
		return
	var nombre := "idle_right" if facing == Vector2i.RIGHT else "idle_left"
	_reproducir(nombre)

func _congelar(dir: Vector2i) -> void:
	var nombre := _dir_a_anim(dir)
	if not _tiene_anim(nombre):
		nombre = "idle_right"
	if not _tiene_anim(nombre):
		return
	anim.stop()
	anim.animation = nombre
	anim.frame = 0

func _reproducir(nombre: String) -> void:
	if not _tiene_anim(nombre):
		return
	if anim.animation != nombre or not anim.is_playing():
		anim.play(nombre)

func _tiene_anim(nombre: String) -> bool:
	return anim != null and anim.sprite_frames != null and anim.sprite_frames.has_animation(nombre)

func _dir_a_anim(dir: Vector2i) -> String:
	match dir:
		Vector2i.UP: return "up"
		Vector2i.DOWN: return "down"
		Vector2i.LEFT: return "left"
		Vector2i.RIGHT: return "right"
		_: return "down"

func _crear_idle_timer() -> Timer:
	var t := Timer.new()
	t.wait_time = idle_delay_sec
	t.one_shot = true
	t.timeout.connect(_on_idle_timeout)
	add_child(t)
	return t
