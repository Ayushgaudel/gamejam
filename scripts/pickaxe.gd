extends Control
class_name pickaxe
@onready var sword: TextureRect = $sword
var hovering: bool



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_mouse_over_sword():
		hovering = true
		sword.scale = Vector2(1.2, 1.2)
	
	else:
		hovering = false
		sword.scale = Vector2(1, 1)
	
	

func is_mouse_over_sword() -> bool:
	var mouse_pos: Vector2 = get_global_mouse_position()
	var sprite_rect = sword.get_global_rect()
	return sprite_rect.has_point(mouse_pos)	
	 
	
	
func _input(event) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and hovering:
			# Check if player has enough iron
			if Global.iron >= 100:
				# Subtract iron
				Global.iron -= 100
				# Give the sword
				Global.has_sword = true
				get_viewport().set_input_as_handled()
				var bot = load("res://scene/bot.tscn").instantiate()
				get_tree().current_scene.add_child(bot)
				bot.global_position = get_tree().current_scene.get_node("player").global_position
				queue_free()
			else:
				print("not enough iron")
