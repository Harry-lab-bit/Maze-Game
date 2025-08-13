extends CanvasLayer


func _unhandled_key_input(event):
	if event.is_action_pressed("ui_select"):
		get_tree().paused = true
		$Pause/ui.show()

func _on_continue_pressed() -> void:
	get_tree().paused = false
	$Pause/ui.hide()


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene() 


func _on_mobile_pause_button_pressed() -> void:
		get_tree().paused = true
		$Pause/ui.show()


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_texture_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/dialogue.tscn")
