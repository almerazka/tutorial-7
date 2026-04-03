extends Control

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _on_try_again_pressed() -> void:
	var target_scene = GameState.current_level_scene
	if target_scene == "":
		target_scene = "res://scenes/Level1.tscn"
	get_tree().change_scene_to_file(target_scene)
