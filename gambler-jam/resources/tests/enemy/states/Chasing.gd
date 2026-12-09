extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D
#@export var debug_ray_max_length: float = 36.0
#@export var show_all_debug_rays: bool = true

var player: Node2D
#var _debug_lines: Array[Line2D] = []

const SPEED: float = 50.0
const TURN_SPEED: float = 4.0

#AI Offsets to randomize behviors
var distance_til_strafing: float

func on_enter() -> void:
	player = enemy.target
	distance_til_strafing = randf_range(100.0, 120.0)
	
	#_setup_debug_rays()
#
#
#func _setup_debug_rays() -> void:
	#for ray_line: Line2D in _debug_lines:
		#if is_instance_valid(ray_line):
			#ray_line.queue_free()
	#_debug_lines.clear()
#
	#for i in range(16):
		#var ray_line := Line2D.new()
		#ray_line.name = "debug_ray_%d" % i
		#ray_line.top_level = true
		#ray_line.width = 1.5
		#ray_line.z_index = 10
		#ray_line.add_point(Vector2.ZERO)
		#ray_line.add_point(Vector2.ZERO)
		#add_child(ray_line)
		#_debug_lines.append(ray_line)


func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")

	if player.global_position.x < enemy.global_position.x:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false

	var w1: Array[float] = Behaviors.chase_target(player, enemy)
	var w2: Array[float] = Behaviors.go_around_group(enemy, "ENEMY", personal_space)
	var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2)
	combined = EnemyAIUtils.normalize_array_neg1_1(combined)
	
	#_update_debug_rays(weights)

	#Movement
	
	var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
	var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, TURN_SPEED, _delta)

	enemy.velocity = steer_dir * SPEED
	enemy.move_and_slide()

func check_transit_condition() -> void:
	var distance_to_p = enemy.global_position.distance_to(player.global_position)
	if distance_to_p <= distance_til_strafing:
		transition.emit("Strafing")

#func _update_debug_rays(weights: Array[float]) -> void:
	#if _debug_lines.is_empty():
		#return
#
	#var origin: Vector2 = enemy.global_position
#
	#for i in range(16):
		#var ray_line: Line2D = _debug_lines[i]
		#ray_line.visible = show_all_debug_rays
#
		#var dir: Vector2 = EnemyAIUtils.get_direction_of_index(i)
		#var w: float = weights[i] if i < weights.size() else 0.0
		#var mag: float = clampf(absf(w), 0.0, 1.0)
		#var len_px: float = mag * debug_ray_max_length
#
		#ray_line.set_point_position(0, origin)
		#ray_line.set_point_position(1, origin + dir * len_px)
#
		#if is_zero_approx(w):
			#ray_line.default_color = Color(0.6, 0.6, 0.6, 0.35)
		#elif w > 0.0:
			#ray_line.default_color = Color(0.1, 0.9, 0.2, 0.9)
		#else:
			#ray_line.default_color = Color(0.95, 0.2, 0.2, 0.9)
