extends Area3D

@export var sceneName: String

func _on_body_entered(body: Node3D) -> void:
	print("body masuk: ", body.name)
	if body.get_name() == "Player":
		get_tree().change_scene_to_file(str("res://scenes/" + sceneName + ".tscn"))
