class_name RadialMenu extends Node

var props : RadialMenuProps = RadialMenuProps.new()
signal selected(index : int)

func on_ready() -> void:
	if props.sector_names == null or len(props.sector_names) != props.sectors_cnt:
		print("Warning: sector_names length is not equal to sectors_cnt; numbers will be used instead")
	else:
		props.use_names = true
	props.sector_angle = TAU / props.sectors_cnt
	for i in range(props.sectors_cnt):
		props.degrees.push_back([
			props.start_angle + props.sector_angle * i + props.eps,
			props.start_angle + props.sector_angle * (i + 1) - props.eps
		])
	print(props.eps)
	print(props.sector_angle)
	print(props.degrees)

func on_process(local_mouse_position : Vector2) -> void:
	if props.opening:
		if Vector2.ZERO.distance_to(local_mouse_position) <= props.not_select_distance:
			props.selected_sector = -1
		else:
			props.mouse_angle = wrapf(local_mouse_position.angle(), 0.0, TAU)
			for i in range(len(props.degrees)):
				if (props.mouse_angle >= props.degrees[i][0] and props.mouse_angle < props.degrees[i][1]):
					props.selected_sector = i
					break
			#print(_mouse_angle)
			#print(_selected_sector)

func on_draw(draw_arc : Callable, draw_char : Callable) -> void:
	if !props.opening:
		return
	
	var _start = 0.0
	for i in range(props.sectors_cnt):
		_start = props.start_angle * i + props.eps
		if props.selected_sector == i:
			draw_arc.call(
				Vector2.ZERO,
				props.selected_radius,
				props.degrees[i][0],
				props.degrees[i][1],
				props.detalisation,
				props.selected_color,
				props.selected_width
			)
			draw_char.call(
				props.font,
				props.selected_radius * Vector2.RIGHT.rotated(
					lerp(props.degrees[i][0], props.degrees[i][1], 0.5)),
				str(i),
				props.selected_font_size,
				props.selected_font_color
			)
		else:
			draw_arc.call(
				Vector2.ZERO,
				props.radius,
				props.degrees[i][0],
				props.degrees[i][1],
				props.detalisation,
				props.color,
				props.width
			)
			draw_char.call(
				props.font,
				props.radius * Vector2.RIGHT.rotated(lerp(props.degrees[i][0],
					props.degrees[i][1], 0.5)),
				str(i),
				props.font_size,
				props.font_color
			)

func on_input(event : InputEvent) -> void:
	if event is InputEventMouseButton and\
	event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			_open_menu()

func on_release(event : InputEvent) -> void:
	if event is InputEventMouseButton and\
	event.button_index == MOUSE_BUTTON_LEFT:
		if !event.is_pressed():
			_close_menu()

func _open_menu() -> void:
	print("Opening...")
	props.opening = true

func _close_menu() -> void:
	print("Closing...")
	props.opening = false
	selected.emit(props.selected_sector)
