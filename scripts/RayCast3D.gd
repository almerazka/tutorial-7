extends RayCast3D

var current_collider

func _ready():
	pass

func _process(delta):
	var collider = get_collider()

	if not is_colliding():
		return

	var interactable: Interactable = null
	if collider is Interactable:
		interactable = collider
	elif collider != null and collider.get_parent() is Interactable:
		interactable = collider.get_parent()

	if interactable != null and Input.is_action_just_pressed("interact"):
		interactable.interact()
