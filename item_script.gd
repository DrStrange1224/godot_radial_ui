class_name Item extends StaticBody2D

@export var sectors_cnt := 3
@export var radius := 60
@export var width := 40
@export var selected_radius := 25
@export var selected_width := 45
@export var start_angle := -0.5
@export var detalisation := 10
@export var color := Color.CADET_BLUE
@export var selected_color := Color.YELLOW

@onready var sector_angle := TAU / sectors_cnt

var _selected_sector := 0
var _eps := deg_to_rad(5)
var _degrees = []
var _mouse_angle := 0.0
var _opening := false

func _ready() -> void:
	for i in range(sectors_cnt):
		_degrees.push_back([
			start_angle * i + _eps, start_angle * i + sector_angle - _eps
		])

func _process(_delta: float) -> void:
	if _opening:
		for i in range(len(_degrees)):
			if _mouse_angle > _degrees[i][0] and _mouse_angle < _degrees[i][1]:
				_selected_sector = i
				break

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

func _open_menu() -> void:
	print("Opening...")
	_opening = true
	queue_redraw()

func _close_menu() -> void:
	print("Closing...")
	_opening = false
	queue_redraw()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and\
	event.button_index == MOUSE_BUTTON_LEFT and\
	event.is_pressed():
		_open_menu()
		_mouse_angle = get_angle_to(get_local_mouse_position())
	else:
		_close_menu()
