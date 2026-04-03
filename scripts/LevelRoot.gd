extends Node3D

@export var level_name: String = ""
@export var level_scene_path: String = ""

func _ready() -> void:
	if level_name != "" and level_scene_path != "":
		GameState.set_current_level(level_name, level_scene_path)
