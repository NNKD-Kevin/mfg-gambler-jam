extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D
@export var debug_ray_max_length: float = 36.0
@export var show_all_debug_rays: bool = true

var player: Node2D
var _debug_lines: Array[Line2D] = []

var SPEED: float = 50.0
var turn_speed: float = 4.0


func on_enter() -> void:
	player = enemy.target
	SPEED = enemy.speed

	_setup_debug_rays()


func _setup_debug_rays() -> void:
	for ray_line: Line2D in _debug_lines:
		if is_instance_valid(ray_line):
			ray_line.queue_free()
	_debug_lines.clear()

	for i in range(16):
		var ray_line := Line2D.new()
		ray_line.name = "debug_ray_%d" % i
		ray_line.top_level = true
		ray_line.width = 1.5
		ray_line.z_index = 10
		ray_line.add_point(Vector2.ZERO)
		ray_line.add_point(Vector2.ZERO)
		add_child(ray_line)
		_debug_lines.append(ray_line)


func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")

	if player.global_position.x < enemy.global_position.x:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false

	var chase_weights: Array[float] = get_chase_weights(player)
	var avoid_weights: Array[float] = get_avoid_weights()
	var weights: Array[float] = combine_weights_normalized(chase_weights, avoid_weights)

	_update_debug_rays(weights)

	var canidate_weights: Array[float] = weights.duplicate()
	var chosen_dir: Vector2 = Vector2.ZERO

	while not canidate_weights.is_empty():
		var best_idx: int = EnemyAI.get_highest_index(canidate_weights)
		if best_idx < 0: #-1 basically
			break

		var dir: Vector2 = EnemyAI.get_direction_of_index(best_idx)
		if not enemy.is_direction_obstructed_triple(enemy, dir):
			chosen_dir = dir
			break

		canidate_weights[best_idx] = -INF #nothing can be smaller

	var vel: Vector2 = enemy.velocity
	var steer_dir: Vector2 = chosen_dir

	if not chosen_dir.is_zero_approx():
		if not vel.is_zero_approx():
			var current_dir: Vector2 = vel.normalized()
			var angle_diff: float = current_dir.angle_to(chosen_dir)
			var max_step: float = turn_speed * _delta
			steer_dir = current_dir.rotated(clampf(angle_diff, -max_step, max_step)).normalized()
		else:
			steer_dir = chosen_dir.normalized()

	enemy.velocity = steer_dir * SPEED
	enemy.move_and_slide()


func _update_debug_rays(weights: Array[float]) -> void:
	if _debug_lines.is_empty():
		return

	var origin: Vector2 = enemy.global_position

	for i in range(16):
		var ray_line: Line2D = _debug_lines[i]
		ray_line.visible = show_all_debug_rays

		var dir: Vector2 = EnemyAI.get_direction_of_index(i)
		var w: float = weights[i] if i < weights.size() else 0.0
		var mag: float = clampf(absf(w), 0.0, 1.0)
		var len_px: float = mag * debug_ray_max_length

		ray_line.set_point_position(0, origin)
		ray_line.set_point_position(1, origin + dir * len_px)

		if is_zero_approx(w):
			ray_line.default_color = Color(0.6, 0.6, 0.6, 0.35)
		elif w > 0.0:
			ray_line.default_color = Color(0.1, 0.9, 0.2, 0.9)
		else:
			ray_line.default_color = Color(0.95, 0.2, 0.2, 0.9)


func combine_weights_normalized(w1: Array[float], w2: Array[float]) -> Array[float]:
	var combined_weights: Array[float] = []
	combined_weights.resize(16)

	for i in range(16):
		combined_weights[i] = w1[i] + w2[i]

	combined_weights = EnemyAI.normalize_array_neg1_1(combined_weights)

	return combined_weights


func get_chase_weights(target: Node2D) -> Array[float]:
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	var target_vector: Vector2 = target.global_position - enemy.global_position
	if target_vector.is_zero_approx():
		return weights

	var target_direction: Vector2 = target_vector.normalized()

	for i in range(16):
		var direction: Vector2 = EnemyAI.get_direction_of_index(i)
		var dot: float = direction.dot(target_direction)
		weights[i] = 1.0 - abs(dot)

	return weights


func get_avoid_weights() -> Array[float]:
	var weights: Array[float] = []
	weights.resize(16)
	weights.fill(0.0)

	if !personal_space or !is_instance_valid(personal_space):
		return weights

	for body: Node2D in personal_space.get_overlapping_bodies():
		if body == enemy or body == self:
			continue
		if not body.is_in_group("ENEMY"):
			continue

		
		var target_vector: Vector2 = body.global_position - enemy.global_position
		if target_vector.is_zero_approx():
			continue

		var target_direction: Vector2 = target_vector.normalized()

		for i in range(16):
			var direction: Vector2 = EnemyAI.get_direction_of_index(i)
			var dot: float = direction.dot(target_direction)
			weights[i] += 1.0 - absf(dot + 0.65)

	return weights
