class_name Item extends StaticBody2D

@export var props : RadialMenuProps = RadialMenuProps.new()
var radial_menu : RadialMenu = RadialMenu.new()

@onready var _sector_angle := TAU / props.sectors_cnt

var _selected_sector := -1
var _eps := deg_to_rad(5)
var _degrees = []
var _mouse_angle := 0.0
var _opening := false

func _ready() -> void:
	radial_menu.on_ready()
	for i in range(props.sectors_cnt):
		_degrees.push_back([
			props.start_angle + _sector_angle * i + _eps,
			props.start_angle + _sector_angle * (i + 1) - _eps
		])
	print(_eps)
	print(_sector_angle)
	print(_degrees)

func _process(_delta: float) -> void:
	if _opening:
		if Vector2.ZERO.distance_to(get_local_mouse_position()) <= props.not_select_distance:
			_selected_sector = -1
		else:
			_mouse_angle = wrapf(get_local_mouse_position().angle(), 0.0, TAU)
			for i in range(len(_degrees)):
				if (_mouse_angle >= _degrees[i][0] and _mouse_angle < _degrees[i][1]) or\
				(_mouse_angle <= _degrees[i][0] and _mouse_angle > _degrees[i][1]):
					_selected_sector = i
					break
			#print(_mouse_angle)
			#print(_selected_sector)
	queue_redraw()

func _draw() -> void:
	if !_opening:
		return
	
	var _start = 0.0
	for i in range(props.sectors_cnt):
		_start = props.start_angle * i + _eps
		if _selected_sector == i:
			draw_arc(
				Vector2.ZERO,
				props.selected_radius,
				_degrees[i][0],
				_degrees[i][1],
				props.detalisation,
				props.selected_color,
				props.selected_width
			)
			draw_char(
				props.font,
				props.selected_radius * Vector2.RIGHT.rotated(lerp(_degrees[i][0], _degrees[i][1], 0.5)),
				str(i),
				props.selected_font_size,
				props.selected_font_color
			)
		else:
			draw_arc(
				Vector2.ZERO,
				props.radius,
				_degrees[i][0],
				_degrees[i][1],
				props.detalisation,
				props.color,
				props.width
			)
			draw_char(
				props.font,
				props.radius * Vector2.RIGHT.rotated(lerp(_degrees[i][0], _degrees[i][1], 0.5)),
				str(i),
				props.font_size,
				props.font_color
			)

func _open_menu() -> void:
	print("Opening...")
	_opening = true

func _close_menu() -> void:
	print("Closing...")
	_opening = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and\
	event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			_open_menu()
		else:
			_close_menu()
	
