extends Interactable
@export var light : NodePath
@export var on_by_default = true
@export var energy_when_on = 10
@export var energy_when_off = 3
@onready var light_node : Light3D = get_node(light)
var on = on_by_default

func _ready():
	light_node.light_energy = energy_when_on if on else energy_when_off

func interact():
	on = !on
	light_node.light_energy = energy_when_on if on else energy_when_off
	
	var button = get_parent() as Node3D
	var tween = create_tween()
	
	if on:
		tween.tween_property(button, "position:z", button.position.z - 0.3, 0.1)
	else:
		tween.tween_property(button, "position:z", button.position.z + 0.3, 0.1)
