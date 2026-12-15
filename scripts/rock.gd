extends StaticBody2D
class_name rock
var health: int
@export var data: rockdata

@onready var sprite_2d: Sprite2D = $Sprite2D



func _ready() -> void:
	health = data.max_health
	sprite_2d.texture = data.texture


func take_damage(amount: int) -> void:
	health -= amount
	if health <= 0:
		_destroy()

func _destroy() -> void:
	queue_free()
