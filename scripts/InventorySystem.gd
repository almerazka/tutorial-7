extends CanvasLayer

class_name InventorySystem

const MAX_SLOTS: int = 8

var slots: Array = [] 

@onready var slot_nodes: Array[TextureRect] = []

func _ready():
	add_to_group("inventory")
	
	var grid = get_node_or_null("GridContainer")
	if grid:
		for child in grid.get_children():
			if child is TextureRect:
				_setup_slot_node(child)
				slot_nodes.append(child)
	else:
		for child in find_children("*", "TextureRect", true, false):
			_setup_slot_node(child)
			slot_nodes.append(child)
	
	slots.resize(MAX_SLOTS)
	
	_refresh_ui()

func add_item(item_name: String, item_icon: Texture2D) -> bool:
	for i in MAX_SLOTS:
		if slots[i] == null:
			slots[i] = {"name": item_name, "icon": item_icon}
			_refresh_ui()
			_flash_slot(i)
			print("Item ditambahkan: ", item_name, " ke slot ", i)
			return true
	return false

func remove_item(item_name: String) -> bool:
	for i in MAX_SLOTS:
		if slots[i] != null and slots[i]["name"] == item_name:
			slots[i] = null
			_refresh_ui()
			return true
	return false

func has_item(item_name: String) -> bool:
	for slot in slots:
		if slot != null and slot["name"] == item_name:
			return true
	return false

func get_item_count() -> int:
	var count = 0
	for slot in slots:
		if slot != null:
			count += 1
	return count

func _refresh_ui():
	for i in slot_nodes.size():
		if i < MAX_SLOTS and slots[i] != null:
			if slots[i]["icon"] != null:
				slot_nodes[i].texture = slots[i]["icon"]
				slot_nodes[i].modulate = Color.WHITE
				_setup_slot_node(slot_nodes[i])
			else:
				slot_nodes[i].texture = null
				slot_nodes[i].modulate = Color(0.2, 0.9, 0.4, 1.0)
		else:
			slot_nodes[i].texture = null
			slot_nodes[i].modulate = Color(1, 1, 1, 0.3)

func _setup_slot_node(node: TextureRect) -> void:
	node.custom_minimum_size = Vector2(60, 60)
	node.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	node.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

func _flash_slot(index: int):
	if index >= slot_nodes.size():
		return
	var tween = create_tween()
	tween.tween_property(slot_nodes[index], "modulate", Color(1, 1, 0, 1), 0.15)
	tween.tween_property(slot_nodes[index], "modulate", Color(0.2, 0.9, 0.4, 1), 0.15)
