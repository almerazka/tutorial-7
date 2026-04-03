extends Node

var current_level_name: String = ""
var current_level_scene: String = ""

func set_current_level(level_name: String, level_scene: String) -> void:
	current_level_name = level_name
	current_level_scene = level_scene
