extends Control

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _on_level1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Level1.tscn")

func _on_level2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Level2.tscn")

func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
