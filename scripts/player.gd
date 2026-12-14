extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


const speed = 100.0
const JUMP_VELOCITY = -400.0
var last_direction: Vector2 = Vector2.RIGHT

func _physics_process(_delta: float) -> void:
	
	_process_movement()
	process_animation() 
	move_and_slide()





func process_animation() -> void:
	if velocity != Vector2.ZERO:
		player_animation("run", last_direction)
	else:
		player_animation("idle", last_direction)	




func _process_movement() -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	if direction != Vector2.ZERO:
		velocity = direction * speed	
		last_direction = direction 
	else:
		velocity = Vector2.ZERO		

 

func player_animation(prefix: String, dir:Vector2) -> void:
	if dir.x != 0:
		animated_sprite_2d.flip_h = dir.x < 0
		animated_sprite_2d.play(prefix + "_right")
	elif dir.y < 0:
		animated_sprite_2d.play(prefix + "_up")
		

	elif dir.y > 0: 
		animated_sprite_2d.play(prefix + "_down")
		
