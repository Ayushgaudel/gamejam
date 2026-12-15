extends Area2D
var ore_data: oredata 
@onready var sprite_2d: Sprite2D = $Sprite2D


func _ready() -> void:
	if ore_data:
		sprite_2d.texture = ore_data.texture
