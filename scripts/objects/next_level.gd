class_name NextLevel
extends GridObject

@export var target_level: String = ""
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
