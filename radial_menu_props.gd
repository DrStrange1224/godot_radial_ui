class_name RadialMenuProps extends Resource

@export var sectors_cnt : int = 3:
	get():
		return sectors_cnt
	set(val):
		assert(val > 0, "Sectors count can't be equal to 0 or less than 0")
		sectors_cnt = val

@export var sector_names : Array[String]
var use_names : bool = true

## other values will be detected by godot functions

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

var selected_sector := -1
var eps := deg_to_rad(5)
var degrees = []
var mouse_angle := 0.0
var opening := false
var sector_angle := 0.0
