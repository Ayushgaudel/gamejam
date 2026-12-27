extends StaticBody2D
class_name rock
var health: int
var is_broken: bool = false
const ORE_SCENE := preload("res://scene/ore.tscn")
const FLASH_COLOR := Color(0.736, 0.0, 0.338, 1.0)   
@onready var rock_break: AudioStreamPlayer2D = $"rock break"
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@export var data: rockdata
@onready var sprite_2d: Sprite2D = $Sprite2D

@onready var dust: AnimatedSprite2D = $dust






func _ready() -> void:

	health = data.max_health
	sprite_2d.texture = data.texture


func take_damage(amount: int) -> void:
	if is_broken:
		return
	health -= amount
	_flash()
	if health <= 0:
		is_broken = true
		_drop_ore() 
		_destroy()
		
func _destroy() -> void:
	sprite_2d.visible = false
	$dust.visible = true
	$dust.play("dust_")
	
	var fade = create_tween()
	fade.tween_property($dust, "modulate:a", 0.0, 0.8)
	
	collision_shape_2d.set_deferred("disabled", true)
	get_viewport().get_camera_2d().screen_shake(8, 0.7)
	rock_break.play()
	
	await get_tree().create_timer(1.0).timeout
	queue_free()
	queue_free()

func _flash() -> void:
	sprite_2d.modulate = FLASH_COLOR
	var tween = create_tween()
	tween.tween_property(sprite_2d, "modulate", Color.WHITE, 0.2)


func _drop_ore() -> void:
	for i in randi_range(1, 3):
		var ore = ORE_SCENE.instantiate()
		ore.position = position
		ore.ore_data = data.ore_resources.pick_random()
		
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
		 
		
		
	
	
	
