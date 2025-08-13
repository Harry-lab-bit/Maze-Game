extends Control

@onready var grid_scroller := %GridScroller  # Instead of grid_container
@onready var grid_container := %GridScroller.get_child(0)  # First grid if needed

var num_grids := 1
var current_grid := 0  # Start from 0
var grid_width := 266

func _ready() -> void:
	num_grids = grid_scroller.get_child_count()
	setup_level_box()
	connect_level_selected_to_level_box()

func setup_level_box():
	for grid in grid_scroller.get_children():
		for box in grid.get_children():
			box.level_num = box.get_index() + 1 + grid.get_child_count() * grid.get_index()
			box.locked = true
	grid_scroller.get_child(0).get_child(0).locked = false

func connect_level_selected_to_level_box():
	for grid in grid_scroller.get_children():
		for box in grid.get_children():
			box.connect("level_selected", change_to_scene)

func change_to_scene(level_num: int):
	var next_level: String = "res://levels/level" + str(level_num) + ".tscn"
	if FileAccess.file_exists(next_level):
		get_tree().change_scene_to_file(next_level)

func _on_back_button_pressed() -> void:
	if current_grid > 0:
		current_grid -= 1
		animate_grid_position(current_grid * -grid_width)

func _on_next_button_pressed() -> void:
	if current_grid < num_grids - 1:
		current_grid += 1
		animate_grid_position(current_grid * -grid_width)

func animate_grid_position(final_value):
	create_tween().tween_property(
		grid_scroller, "position:x", final_value, 0.5
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
