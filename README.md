# RadialMenu

Little addon that allows you to add 2D radial menu on item.

## Prerequirements

Add [radial_menu.gd](./radial_menu.gd) and [radial_menu_props.gd](./radial_menu_props.gd) to your project.

## Example of implementing

```gdscript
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
```

Everything you can set up is in **RadialMenuProps**.

## Some important things

on_input must be called in function that's connected with StaticBody2D's \_on_input_event signal, and on_release must be called in \_input function. (on_input function in \_input will detect mouse click on whole screen)

Instead of using **selected** signal you can use RadialMenuProps.selected_sector value, **BUT it's readonly value**.

RadialMenu using Godot draw functions, so you must call **queue_redraw()** function, otherwise nothing will be shown.

## PS

Also you can change **RadialMenuProps.eps** value, but you should do it carefully.

**eps** is radian value that leaves gap before and after each sector (real_sector_angle = sector_angle - 2 * eps). Don't make it greater than angle of sector, because it's not checked in code.
