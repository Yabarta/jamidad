class_name NextLevel
extends GridObject

@export var target_level: String = ""

func on_entered(mover: GridObject):
	var dog: Dog = mover as Dog
	if dog != null and target_level != "":
		dog.activo = false
		await dog.wait_until_still()
		call_deferred("change_level", target_level)

func change_level(level: String):
	get_tree().change_scene_to_file("res://game/levels/" + level + ".tscn")
