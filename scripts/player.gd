extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitarea: Area2D = $hitarea


const speed = 100.0
var is_mining: bool = false
const JUMP_VELOCITY = -400.0
var last_direction: Vector2 = Vector2.RIGHT
var hitarea_offset: Vector2

func _ready() -> void:
	hitarea_offset = hitarea.position 
	print(hitarea_offset)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("use_pickaxe"):
		use_pickaxe()
	if is_mining:
		velocity = Vector2.ZERO
		return
	
	_process_movement()
	process_animation() 
	move_and_slide()
	

# hitarea offset
func update_hitbox_position() -> void:
	var x := hitarea_offset.x
	var y := hitarea_offset.y  
	
	if last_direction == Vector2.LEFT:
		hitarea.position = Vector2(-x, y)
	elif last_direction == Vector2.RIGHT:
		hitarea.position = Vector2(x, y) 


func process_animation() -> void:
	if velocity != Vector2.ZERO:
		player_animation("run", last_direction)
	else:
		player_animation("idle", last_direction)	



#  movement and animation
func _process_movement() -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	if direction != Vector2.ZERO:
		velocity = direction * speed	
		last_direction = direction 
		update_hitbox_position()
	else:
		velocity = Vector2.ZERO		

 
# animation of pickaxe
func player_animation(prefix: String, dir:Vector2) -> void:
	
	if dir.x != 0:
		animated_sprite_2d.flip_h = dir.x < 0
		animated_sprite_2d.play(prefix + "_right")
	elif dir.y < 0:
		animated_sprite_2d.play(prefix + "_up")
		
	elif dir.y > 0: 
		animated_sprite_2d.play(prefix + "_down")
	
# mining	
func use_pickaxe() -> void: 
	
	is_mining = true
	player_animation("swing_pickaxe", last_direction)
		

# animation of pickaxe is finished
func _on_animated_sprite_2d_animation_finished() -> void:
	if is_mining:
		is_mining = false
	
	
	
	
