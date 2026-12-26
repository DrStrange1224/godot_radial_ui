class_name Item extends StaticBody2D

@export var radial_menu_props : RadialMenuProps = RadialMenuProps.new()
var radial_menu : RadialMenu = RadialMenu.new()

func _ready() -> void:
	radial_menu.props = radial_menu_props
	radial_menu.selected.connect(_on_select)
	radial_menu.on_ready()

func _process(_delta: float) -> void:
	radial_menu.on_process(get_local_mouse_position())
	queue_redraw()

func _draw() -> void:
	radial_menu.on_draw(draw_arc, draw_char)

func _on_select(index : int) -> void:
	print("Selected: ", index)

func _input(event: InputEvent) -> void:
	radial_menu.on_release(event)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	radial_menu.on_input(event)
