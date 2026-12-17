extends Node2D

var wait: int = 0

func _process(delta):
	var rocks = $"../rock container".get_children()
	if rocks.size() > 0:
		var target = rocks[0]
		if global_position.distance_to(target.global_position) > 16:
			global_position = global_position.move_toward(target.global_position, 40 * delta)
		else:
			wait += delta
			if wait >= 1:
				wait = 0
				target.take_damage(1)
