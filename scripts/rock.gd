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
	
	#random horizontal offset
	var random_x = randf_range(-15, 15)
	var target_x = ore.position.x + random_x

  	
	
	
 	
	
	#vertical bounce 
	var tween = ore.create_tween()
	tween.set_parallel(true) # run tween
	tween.tween_property(ore, "position:y", ore.position.y - 20, 0.3)\
	.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(ore, "position:y", ore.position.y , 0.3)\
	.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)#set_delay(0.5)


	#HORIZONTAl  movement
	tween.tween_property(ore, "position:x", target_x,  0.6)\
	.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)	
	 
	
	
	
	
	
	#
