extends Control
@export var sell_card: PackedScene
@export var card_container: HBoxContainer

func _ready() -> void:
	for i in range(5):
		var sell_card_instance = sell_card.instantiate()
		card_container.add_child(sell_card_instance)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("E") and get_tree().current_scene == self:
		get_tree().change_scene_to_file("res://scene/level.tscn")


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/menu.tscn")
