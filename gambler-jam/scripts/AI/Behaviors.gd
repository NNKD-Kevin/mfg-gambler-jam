extends Node
class_name Behaviors

static func chase_player(player:CharacterBody2D, enemy:CharacterBody2D, offset:float=0.0, value:float=1.0):
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	var to_p: Vector2 = player.global_position - enemy.global_position
	if to_p.is_zero_approx():
		return weights

	var dir_to_p: Vector2 = to_p.normalized()

	for i in range(16):
		var direction: Vector2 = EnemyAIUtils.get_direction_of_index(i)
		var dot: float = direction.dot(dir_to_p)
		weights[i] = dot + offset
	
	weights = weights.map(func(n): return n * value)

	return weights

static func avoid_player(player:CharacterBody2D, enemy:CharacterBody2D, offset:float=0.0, value:float=1.0):
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	var to_p: Vector2 = player.global_position - enemy.global_position
	if to_p.is_zero_approx():
		return weights

	var dir_to_p: Vector2 = to_p.normalized()

	for i in range(16):
		var direction: Vector2 = EnemyAIUtils.get_direction_of_index(i)
		var dot: float = direction.dot(dir_to_p)
		weights[i] = -dot + offset
	
	weights = weights.map(func(n): return n * value)

	return weights

static func strafe(target: CharacterBody2D, enemy: CharacterBody2D, strafe_offset:float=0.0, offset:float=0.0, value:float=1.0):
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	var to_target: Vector2 = target.global_position - enemy.global_position
	if to_target.is_zero_approx():
		return weights

	var dir_to_target: Vector2 = to_target.normalized()

	for i in range(16):
		var direction: Vector2 = EnemyAIUtils.get_direction_of_index(i)
		var dot: float = direction.dot(dir_to_target)
		weights[i] = 1.0 - absf(dot + strafe_offset) + offset
	
	weights = weights.map(func(n): return n * value)

	return weights

static func go_around_group(enemy: CharacterBody2D, group:String, space:Area2D, shaping_offset:float = 0.65, value:float=1.0):
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	if !space or !is_instance_valid(space):
		return weights

	for body: Node2D in space.get_overlapping_bodies():
		if body == enemy:
			continue
		if not body.is_in_group(group):
			continue

		
		var to_target: Vector2 = body.global_position - enemy.global_position
		if to_target.is_zero_approx():
			continue

		var dir_to_target: Vector2 = to_target.normalized()

		for i in range(16):
			var direction: Vector2 = EnemyAIUtils.get_direction_of_index(i)
			var dot: float = direction.dot(dir_to_target)
			weights[i] += 1.0 - absf(dot + shaping_offset)

	weights = weights.map(func(n): return n * value)

	return weights

static func avoid_group(enemy: CharacterBody2D, group:String, space:Area2D, offset:float=0.0, value:float=1.0):
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	if !space or !is_instance_valid(space):
		return weights

	for body: Node2D in space.get_overlapping_bodies():
		if body == enemy:
			continue
		if not body.is_in_group(group):
			continue

		
		var to_target: Vector2 = body.global_position - enemy.global_position
		if to_target.is_zero_approx():
			continue

		var dir_to_target: Vector2 = to_target.normalized()

		for i in range(16):
			var direction: Vector2 = EnemyAIUtils.get_direction_of_index(i)
			var dot: float = direction.dot(dir_to_target)
			weights[i] += -dot + offset

	weights = weights.map(func(n): return n * value)

	return weights
