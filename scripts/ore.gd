extends Area2D
var ore_data: oredata 
@onready var sprite_2d: Sprite2D = $Sprite2D


func _ready() -> void:
	if ore_data:
		sprite_2d.texture = ore_data.texture


func _on_body_entered(body: Node2D) -> void:
	if body is player:
		if body.add_ore(ore_data):
			queue_free()
