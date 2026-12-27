extends CanvasLayer

const MAIN_MENU: String = "res://game/levels/main_menu.tscn"

var _board: Board = null

@onready var _pause_button: Button = %PauseButton
@onready var _menu: Control = %Menu
@onready var _main_panel: Control = %MainPanel
@onready var _settings_panel: Control = %SettingsPanel
@onready var _continue_button: Button = %ContinueButton
@onready var _settings_button: Button = %SettingsButton
@onready var _music_slider: HSlider = %MusicSlider
@onready var _sfx_slider: HSlider = %SfxSlider
@onready var _fullscreen_check: CheckButton = %FullscreenCheck


func _ready() -> void:
	_menu.hide()
	_pause_button.hide()
	_music_slider.value = Settings.music_volume
	_sfx_slider.value = Settings.sfx_volume
	_pause_button.pressed.connect(open)
	_continue_button.pressed.connect(close)
	%RestartButton.pressed.connect(_on_restart_pressed)
	_settings_button.pressed.connect(_show_settings)
	%MainMenuButton.pressed.connect(_on_main_menu_pressed)
	%BackButton.pressed.connect(_show_main)
	_music_slider.value_changed.connect(Settings.set_music_volume)
	_sfx_slider.value_changed.connect(_on_sfx_changed)
	_fullscreen_check.toggled.connect(_on_fullscreen_toggled)


func _process(_delta: float) -> void:
	_pause_button.visible = _can_pause()


func _input(event: InputEvent) -> void:
	if not event.is_action_pressed("pause"):
		return
	if not _menu.visible:
		open()
	elif _settings_panel.visible:
		_show_main()
	else:
		close()


func enter_level(board: Board) -> void:
	_board = board
	if board.owner != null:
		Settings.save_level(board.owner.scene_file_path)


func leave_level(board: Board) -> void:
	if _board == board:
		_board = null


func open() -> void:
	if not _can_pause():
		return
	get_tree().paused = true
	_menu.show()
	_show_main()


func close() -> void:
	Settings.save_file()
	_menu.hide()
	get_tree().paused = false


func _can_pause() -> bool:
	return (
		_board != null and not _menu.visible
		and not Transition.en_curso and not LevelTransition._waiting_for_input
	)


func _show_main() -> void:
	_settings_panel.hide()
	_main_panel.show()
	_continue_button.grab_focus()


func _show_settings() -> void:
	_fullscreen_check.set_pressed_no_signal(_is_fullscreen())
	_main_panel.hide()
	_settings_panel.show()
	_music_slider.grab_focus()


func _on_restart_pressed() -> void:
	close()
	_board._reiniciar()


func _on_main_menu_pressed() -> void:
	close()
	get_tree().change_scene_to_file(MAIN_MENU)


func _on_sfx_changed(value: float) -> void:
	Settings.set_sfx_volume(value)
	Sounds.wood_step.play()


func _on_fullscreen_toggled(is_on: bool) -> void:
	var mode: DisplayServer.WindowMode = DisplayServer.WINDOW_MODE_FULLSCREEN if is_on else DisplayServer.WINDOW_MODE_WINDOWED
	DisplayServer.window_set_mode(mode)


func _is_fullscreen() -> bool:
	return DisplayServer.window_get_mode() >= DisplayServer.WINDOW_MODE_FULLSCREEN
