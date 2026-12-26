class_name NextLevel
extends GridObject

@export var target_level: String = ""
@export var door_texture: Texture2D
@export var felpudo_texture: Texture2D

@export var is_felpudo: bool = false:
	set(value):
		is_felpudo = value
		if is_node_ready():
			_actualizar_sprite()


func _ready() -> void:
	super._ready()
	_actualizar_sprite()

func _actualizar_sprite() -> void:
	var sprite := _find_sprite()
	if sprite == null:
		return
	var elegida := felpudo_texture if is_felpudo else door_texture
	if elegida != null:
		sprite.texture = elegida
	_apply_visual_size()
@export var transition_image: Texture2D 

func on_entered(mover: GridObject):
	var dog: Dog = mover as Dog
	if dog != null and target_level != "":
		dog.activo = false
		await dog.wait_until_still()
		
		var level_path = "res://game/levels/" + target_level + ".tscn"
		
		if transition_image != null:
			LevelTransition.start_transition(transition_image, level_path)
		else:
			call_deferred("change_level", level_path)

func change_level(level_path: String):
	get_tree().change_scene_to_file(level_path)
