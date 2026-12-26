class_name Item extends StaticBody2D

@export var sectors_cnt := 3
@export var radius := 60
@export var width := 40
@export var selected_radius := 70
@export var selected_width := 45
@export var start_angle := 0.5
@export var detalisation := 10
@export var color := Color.CADET_BLUE
@export var selected_color := Color.YELLOW
@export var not_select_distance := 40
@export var font : Font = SystemFont.new()
@export var font_color : Color = Color.WHITE
@export var selected_font_color : Color = Color.DARK_RED
@export var font_size : int = 16
@export var selected_font_size : int = 20

@onready var _sector_angle := TAU / sectors_cnt

var _selected_sector := -1
var _eps := deg_to_rad(5)
var _degrees = []
var _mouse_angle := 0.0
var _opening := false

func _ready() -> void:
	for i in range(sectors_cnt):
		_degrees.push_back([
			start_angle + _sector_angle * i + _eps, start_angle + _sector_angle * (i + 1) - _eps
		])
	print(_eps)
	print(_sector_angle)
	print(_degrees)

func _process(_delta: float) -> void:
	if _opening:
		if Vector2.ZERO.distance_to(get_local_mouse_position()) <= not_select_distance:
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
	
	for i in range(sectors_cnt):
		var _start = start_angle * i + _eps
		if _selected_sector == i:
			draw_arc(
				Vector2.ZERO,
				selected_radius,
				_degrees[i][0],
				_degrees[i][1],
				detalisation,
				selected_color,
				selected_width
			)
			draw_char(
				font,
				selected_radius * Vector2.RIGHT.rotated(lerp(_degrees[i][0], _degrees[i][1], 0.5)),
				str(i),
				selected_font_size,
				selected_font_color
			)
		else:
			draw_arc(
				Vector2.ZERO,
				radius,
				_degrees[i][0],
				_degrees[i][1],
				detalisation,
				color,
				width
			)
			draw_char(
				font,
				radius * Vector2.RIGHT.rotated(lerp(_degrees[i][0], _degrees[i][1], 0.5)),
				str(i),
				font_size,
				font_color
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
	
