extends CharacterBody2D

var wait: float = 0

func _process(delta):
	var rocks = $"../rock container".get_children()
	if rocks.size() > 0:
		var target = rocks[0]
		for r in rocks:
			if global_position.distance_to(r.global_position) < global_position.distance_to(target.global_position):
				target = r
		
		if global_position.distance_to(target.global_position) > 32:
			velocity = global_position.direction_to(target.global_position) * 40
			move_and_slide()
		else:
			wait += delta
			if wait >= 1:
				wait = 0
				target.take_damage(1)
