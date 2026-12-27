extends CharacterBody2D
class_name player 
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitarea: Area2D = $hitarea
@onready var mining_timer: Timer = $MiningTimer
@onready var pickaxe_hit: AudioStreamPlayer2D = $"pickaxe hit"
@onready var camera_2d: Camera2D = $Camera2D


const speed = 100.0
var is_mining: bool = false
const JUMP_VELOCITY = -400.0
var last_direction: Vector2 = Vector2.RIGHT
var hitarea_offset: Vector2
var pickaxe_strength: int = 1
var detected_rocks: Array = [ ]



func _ready() -> void:
	hitarea_offset = hitarea.position 
	if Global.player_position != Vector2.ZERO:
		set_deferred("position", Global.player_position)


func reset(pos: Vector2) -> void:
	position = pos

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("use_pickaxe") and mining_timer.is_stopped():
		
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
	
	
	match last_direction:
		Vector2.LEFT:
			hitarea.position = Vector2(-x, y)
		Vector2.RIGHT:
			hitarea.position = Vector2(x, y) 
		
		Vector2.UP:
			hitarea.position = Vector2(y, -x)
		Vector2.DOWN: 
			hitarea.position = Vector2(-y, x) 
		
		
		


func process_animation() -> void:
	hitarea.monitoring = false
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
	detected_rocks.clear()
	is_mining = true
	hitarea.monitoring = true
	mining_timer.start()  #cooldown start of a timer
	player_animation("swing_pickaxe", last_direction)
		

# animation of pickaxe is finished
func _on_animated_sprite_2d_animation_finished() -> void:
	if is_mining:
		is_mining = false
		
		if detected_rocks.size() > 0:
			var rock_to_hit =  get_most_overlapping_rock() 
			if rock_to_hit != null:
				rock_to_hit.take_damage(pickaxe_strength)
				pickaxe_hit.play()
				$Camera2D.screen_shake(1, 0.4)
	
	
	
	

func _on_hitarea_body_entered(body: Node2D) -> void:
	if body is rock:
		
		detected_rocks.append(body)
		
		
		
		
func get_most_overlapping_rock() -> rock:
	detected_rocks = detected_rocks.filter(func(r): return is_instance_valid(r))
	if detected_rocks.is_empty():
		return null
	var best_rock = detected_rocks[0]
	var best_distance = hitarea.global_position.distance_to(best_rock.global_position)
		


	for rock in detected_rocks:
		var distance = hitarea.global_position.distance_to(rock.global_position)
		if distance < best_distance:
			best_distance = distance
			best_rock = rock
	return best_rock
	

func add_ore(_data: oredata) -> bool:
	Global.iron += 1

	return true
	
	



func _on_menu_button_pressed() -> void:
	var layer = CanvasLayer.new()
	var menu = load("res://scene/menu_resume.tscn").instantiate()
	menu.process_mode = Node.PROCESS_MODE_ALWAYS
	layer.add_child(menu)
	add_child(layer)
	get_tree().paused = true
