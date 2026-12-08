extends Node
class_name Behaviors

static func chase_target(target:CharacterBody2D, enemy:CharacterBody2D, offset:float=0.0, value:float=1.0):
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
		weights[i] = (dot + offset) * value

	return weights

static func avoid_target(target:CharacterBody2D, enemy:CharacterBody2D, offset:float=0.0, value:float=1.0):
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
		weights[i] = (-dot + offset) * value

	return weights

static func strafe(target: CharacterBody2D, enemy: CharacterBody2D, side_bias:float=0.25, strafe_offset:float=0.0, offset:float=0.0, value:float=1.0):
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	var to_target: Vector2 = target.global_position - enemy.global_position
	if to_target.is_zero_approx():
		return weights

	var dir_to_target: Vector2 = to_target.normalized()
	#perpendicular direction
	var perp_dir: Vector2 = dir_to_target.orthogonal()

	for i in range(16):
		var direction: Vector2 = EnemyAIUtils.get_direction_of_index(i)
		
		var dot: float = direction.dot(dir_to_target)
		var base_strafe: float = 1.0 - absf(dot + strafe_offset)
		
		var side_dot: float = direction.dot(perp_dir)
		var bias: float = side_dot * side_bias
		weights[i] = (base_strafe + bias + offset) * value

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
			weights[i] += (1.0 - absf(dot + shaping_offset)) * value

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
			weights[i] += (-dot + offset) * value

	return weights
