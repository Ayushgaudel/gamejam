extends StaticBody2D
class_name rock
var health: int
const ORE_SCENE := preload("res://scene/ore.tscn")

 
@export var data: rockdata

@onready var sprite_2d: Sprite2D = $Sprite2D



func _ready() -> void:
	health = data.max_health
	sprite_2d.texture = data.texture


func take_damage(amount: int) -> void:
	health -= amount
	if health <= 0:
		_drop_ore() 
		_destroy()

func _destroy() -> void:
	queue_free()


func _drop_ore() -> void:
	var ore = ORE_SCENE.instantiate()
	ore.position = position
	ore.ore_data = data.ore_resource
	var level_root = get_parent().get_parent()
	var ore_container =  level_root.get_node("ore container")
	level_root.add_child(ore)
	
