extends CanvasLayer

var collected = 0
var total = 4

func collect():
	collected += 1
	update_slots()

func update_slots():
	var slots = $GridContainer.get_children()
	for i in slots.size():
		if i < collected:
			slots[i].modulate = Color(0, 1, 1)  # cyan = terisi
		else:
			slots[i].modulate = Color(0.3, 0.3, 0.3)  # abu = kosong
			
	for slot in $GridContainer.get_children():
		slot.custom_minimum_size = Vector2(64, 64)
`