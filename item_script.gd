class_name Item extends StaticBody2D

func _open_menu() -> void:
	pass

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and\
	event.button_index == MOUSE_BUTTON_LEFT and\
	event.is_pressed():
		_open_menu()
