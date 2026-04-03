extends Control

@onready var next_button: Button = $CenterContainer/VBoxContainer/NextButton

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	var is_level1 = GameState.current_level_name == "Level1"
	next_button.visible = is_level1
	next_button.disabled = not is_level1

func _on_next_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Level2.tscn")

func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
