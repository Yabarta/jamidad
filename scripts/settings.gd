extends Node

const SAVE_PATH: String = "user://ajustes.cfg"
const MUSIC_BUS: StringName = &"Musica"
const SFX_BUS: StringName = &"Efectos"

var music_volume: float = 1.0
var sfx_volume: float = 1.0
var last_level: String = ""


func _ready() -> void:
	for music: AudioStreamPlayer in [MenuMusic, LevelMusic, FinalMusic]:
		music.bus = MUSIC_BUS
		music.process_mode = Node.PROCESS_MODE_ALWAYS
	for child: Node in Sounds.get_children():
		var sound: AudioStreamPlayer = child as AudioStreamPlayer
		if sound != null:
			sound.bus = SFX_BUS
	Sounds.process_mode = Node.PROCESS_MODE_ALWAYS
	_load_file()
	_apply_volume(MUSIC_BUS, music_volume)
	_apply_volume(SFX_BUS, sfx_volume)


func set_music_volume(value: float) -> void:
	music_volume = value
	_apply_volume(MUSIC_BUS, value)


func set_sfx_volume(value: float) -> void:
	sfx_volume = value
	_apply_volume(SFX_BUS, value)


func save_level(level_path: String) -> void:
	if level_path == last_level or not level_path.begins_with("res://game/levels/"):
		return
	last_level = level_path
	save_file()


func has_saved_level() -> bool:
	return last_level != "" and ResourceLoader.exists(last_level)


func save_file() -> void:
	var file: ConfigFile = ConfigFile.new()
	file.set_value("volumen", "musica", music_volume)
	file.set_value("volumen", "efectos", sfx_volume)
	file.set_value("partida", "nivel", last_level)
	file.save(SAVE_PATH)


func _load_file() -> void:
	var file: ConfigFile = ConfigFile.new()
	if file.load(SAVE_PATH) != OK:
		return
	music_volume = file.get_value("volumen", "musica", 1.0)
	sfx_volume = file.get_value("volumen", "efectos", 1.0)
	last_level = file.get_value("partida", "nivel", "")


func _apply_volume(bus: StringName, value: float) -> void:
	var index: int = AudioServer.get_bus_index(bus)
	AudioServer.set_bus_volume_linear(index, value)
	AudioServer.set_bus_mute(index, value <= 0.0)
