extends Control

func _ready() -> void:
	get_tree().root.content_scale_size = Vector2i(1100, 640)
	LevelMusic.stop()
	FinalMusic.stop()
	if not MenuMusic.playing:
		MenuMusic.play()


func _on_button_play_pressed() -> void:
	MenuMusic.stop()
	get_tree().root.content_scale_size = Vector2i(672, 480)
	get_tree().change_scene_to_file("res://game/levels/levelFinal.tscn")


func _on_button_how_to_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/menu/how_to_play.tscn")


func _on_button_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://game/menu/credits.tscn")


func _on_button_exit_pressed() -> void:
	get_tree().quit()
