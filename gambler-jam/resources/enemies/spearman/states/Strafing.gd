extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

var player: Node2D

var side_bias: float

var distance_return_to_chase: float
var timer: float

const danger_distance = 50.0

func on_enter() -> void:
	player = enemy.target
	side_bias = -0.5 if randf() < 0.5 else 0.5
	distance_return_to_chase = enemy.global_position.distance_to(enemy.target.global_position) + randf_range(70.0, 80.0)

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	
	if player.global_position.x < enemy.global_position.x:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false
	
	if player and is_instance_valid(player):
		if enemy.weapon: enemy.weapon.pull_back(_delta)
		if enemy.global_position.distance_to(enemy.target.global_position) <= enemy.attack_range and enemy.weapon.pull_back_strength >= 0.5:
			if enemy.weapon: enemy.weapon.release_pull_back()
	
	#get context behavior
	var w1: Array[float] = Behaviors.strafe(player.position, enemy, side_bias)
	var w2: Array[float] = Behaviors.avoid_group(enemy, "ENEMY", personal_space, 0.0, 1.5)
	var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2)
	combined = EnemyAIUtils.normalize_array_neg1_1(combined)
	
	#movement
	var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
	var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, enemy.turn_speed, _delta)

	enemy.velocity = steer_dir * enemy.speed
	enemy.move_and_slide()

func check_transit_condition() -> void:
	var distance_to_p: float = enemy.global_position.distance_to(player.global_position)
	if distance_to_p >= distance_return_to_chase:
		transition.emit("Chasing")
	
	
