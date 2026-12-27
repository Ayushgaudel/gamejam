extends Control



func _on_quite_pressed() -> void:
	get_tree().quit()


func _on_resume_pressed() -> void:
	get_tree().paused = false
	get_parent().queue_free()



func _on_shop_pressed() -> void:
	var shop = load("res://scene/shop.tscn").instantiate()
	add_child(shop)



func _on_guide_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/guide.tscn")
	
	
	
