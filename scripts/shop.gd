extends Control
@export var sell_card: PackedScene
@export var card_container: HBoxContainer

func _ready() -> void:
	for i in range(5):
		var sell_card_instance = sell_card.instantiate()
		card_container.add_child(sell_card_instance)

	if Input.is_action_just_pressed("E") and get_tree().paused:
		get_tree().paused = false
		get_parent().get_parent().queue_free()

func _on_back_pressed() -> void:
	if get_tree().paused:
		queue_free()
	else:
		get_tree().change_scene_to_file("res://scene/menu.tscn")
