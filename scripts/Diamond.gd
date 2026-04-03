extends Node3D

@export var item_name: String = "Diamond"
@export var item_icon: Texture2D = null

@export var bob_height: float = 0.35
@export var bob_speed: float = 2.0
@export var sway_x: float = 0.25

var _base_position: Vector3
var _time: float = 0.0

func _ready():
	add_to_group("diamonds")
	_base_position = position
	var area: Area3D = get_node_or_null("Diamond/Area3D")
	if area == null:
		push_warning("Diamond: Area3D tidak ditemukan pada path 'Diamond/Area3D'")
		return
	area.body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	_time += delta
	position.y = _base_position.y + sin(_time * bob_speed) * bob_height
	position.x = _base_position.x + sin(_time * bob_speed * 0.8) * sway_x

func _on_body_entered(body):
	if body.name != "Player":
		return
	var inventory = _find_inventory()
	if inventory == null:
		push_warning("Diamond: Tidak menemukan node Inventory di scene!")
		return
	var success = inventory.add_item(item_name, item_icon)
	if success:
		queue_free()
	else:
		print("Inventori penuh! Tidak bisa mengambil ", item_name)

func _find_inventory() -> Node:
	var inventories = get_tree().get_nodes_in_group("inventory")
	if inventories.size() > 0:
		return inventories[0]
	return null
