extends Control




func _on_back_pressed() -> void:
	if get_tree().paused:
		queue_free()
	else:
		get_tree().change_scene_to_file("res://scene/menu.tscn")
