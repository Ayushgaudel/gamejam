extends Control




func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/level.tscn")




func _on_shop_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/shop.tscn")


func _on_quite_pressed() -> void:
	get_tree().quit()


func _on_guide_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/guide.tscn")
	
	
	
