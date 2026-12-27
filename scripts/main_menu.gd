extends Control

func _ready() -> void:
	$menuButtons/buttonExit.visible = not OS.has_feature("web")
	$menuButtons/buttonContinue.visible = Settings.has_saved_level()
	LevelMusic.stop()
	FinalMusic.stop()
	if not MenuMusic.playing:
		MenuMusic.play()

func _on_button_continue_pressed() -> void:
	MenuMusic.stop()
	get_tree().change_scene_to_file(Settings.last_level)

func _on_button_play_pressed() -> void:
	MenuMusic.stop()
	get_tree().change_scene_to_file("res://game/levels/levelFinal.tscn")


func _on_button_how_to_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/menu/how_to_play.tscn")


func _on_button_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://game/menu/credits.tscn")


func _on_button_exit_pressed() -> void:
	get_tree().quit()
