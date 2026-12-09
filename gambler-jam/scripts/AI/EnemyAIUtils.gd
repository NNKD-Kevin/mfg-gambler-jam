extends Node
class_name EnemyAIUtils

const ANGLE_STEP_SIZE: float = deg_to_rad(22.5)

static func steer_towards(enemy: CharacterBody2D, dir: Vector2, turn_speed: float, _delta: float) -> Vector2:
	var vel: Vector2 = enemy.velocity
	var steer_dir: Vector2 = dir

	if not dir.is_zero_approx():
		if not vel.is_zero_approx():
			var current_dir: Vector2 = vel.normalized()
			var angle_diff: float = current_dir.angle_to(dir)
			var max_step: float = turn_speed * _delta
			steer_dir = current_dir.rotated(clampf(angle_diff, -max_step, max_step)).normalized()
		else:
			steer_dir = dir.normalized()
	
	return steer_dir

static func get_best_unobstructed_path(enemy: CharacterBody2D, weights: Array[float]) -> Vector2:
	var candidate_weights: Array[float] = weights.duplicate()
	var chosen_dir: Vector2 = Vector2.ZERO

	while not candidate_weights.is_empty():
		var best_idx: int = EnemyAIUtils.get_highest_index(candidate_weights)
		if best_idx < 0:
			break

		if candidate_weights[best_idx] == -INF:
			break
		
		var dir: Vector2 = EnemyAIUtils.get_direction_of_index(best_idx)
		if not EnemyAIUtils.is_direction_obstructed_triple(enemy, dir, 8.0, 28.00):
			chosen_dir = dir
			break

		candidate_weights[best_idx] = -INF

	if chosen_dir == Vector2.ZERO and not weights.is_empty():
		var random_idx: int = randi() % weights.size()
		chosen_dir = EnemyAIUtils.get_direction_of_index(random_idx)
	return chosen_dir

static func sum_float_arrays(...arrays: Array) -> Array[float]:
	var max_len := 0
	for arr: Array[float] in arrays:
		max_len = maxi(max_len, arr.size())
	
	var result: Array[float] = []
	result.resize(max_len)
	result.fill(0.0)
	
	for arr: Array[float] in arrays:
		for i in range(arr.size()):
			result[i] += arr[i]
			
	return result

static func get_direction_of_index(index: int) -> Vector2:
	return Vector2.from_angle(index * ANGLE_STEP_SIZE)

static func get_highest_index(arr: Array[float]) -> int:
	if arr.is_empty():
		return -1
	
	var highest_index = 0
	var highest_value = arr[highest_index]
	
	for i in range(arr.size()):
		if arr[i] > highest_value:
			highest_value = arr[i]
			highest_index = i
	
	return highest_index

static func normalize_array_neg1_1(arr: Array, equal_fallback: float = 0.0) -> Array[float]:
	var result: Array[float] = []
	if arr.is_empty():
		return result

	result.resize(arr.size())

	var min_val: float = INF
	var max_val: float = -INF

	for item in arr:
		var val: float = float(item)
		min_val = minf(min_val, val)
		max_val = maxf(max_val, val)

	var span: float = max_val - min_val
	if is_zero_approx(span):
		result.fill(clampf(equal_fallback, -1.0, 1.0))
		return result

	for i in range(arr.size()):
		var val: float = float(arr[i])
		var t: float = clampf((val - min_val) / span, 0.0, 1.0)
		result[i] = t * 2.0 - 1.0

	return result

static func is_direction_obstructed_triple(body: CollisionObject2D, dir: Vector2, ray_spread_offset: float, ray_check_distance: float, obstruction_collision_mask: int = 1) -> bool:
	if !body or !is_instance_valid(body):
		return false

	var space_state: PhysicsDirectSpaceState2D = body.get_world_2d().direct_space_state
	var norm_dir: Vector2 = dir.normalized()
	var perp: Vector2 = Vector2(-norm_dir.y, norm_dir.x)
	var origin: Vector2 = body.global_position

	var offsets: Array[Vector2] = [
		Vector2.ZERO,
		perp * ray_spread_offset,
		-perp * ray_spread_offset,
	]

	for offset: Vector2 in offsets:
		var start: Vector2 = origin + offset
		var end: Vector2 = start + norm_dir * ray_check_distance
		var query := PhysicsRayQueryParameters2D.create(start, end, obstruction_collision_mask)
		query.exclude = [body.get_rid()]

		var hit: Dictionary = space_state.intersect_ray(query)
		if not hit.is_empty():
			return true

	return false
