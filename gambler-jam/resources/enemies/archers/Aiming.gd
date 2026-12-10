extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

var player: Node2D

var side_bias: float

const danger_distance = 50.0

func on_enter() -> void:
	player = enemy.target
	side_bias = -0.5 if randf() < 0.5 else 0.5

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	
	if player.global_position.x < enemy.global_position.x:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false
	
	enemy.weapon.charge_projectile(_delta)
	if enemy.weapon.charging_strength >= 1.0:
		enemy.weapon.shoot()
	
	#get context behavior
	var w1: Array[float] = Behaviors.strafe(player.position, enemy, side_bias)
	var w2: Array[float] = Behaviors.avoid_group(enemy, "ENEMY", personal_space, 0.0, 1.5)
	var w3: Array[float] = Behaviors.avoid_target(player, enemy, 0.0, 0.4)
	var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2, w3)
	combined = EnemyAIUtils.normalize_array_neg1_1(combined)
	
	
	#movement
	var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
	var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, enemy.turn_speed, _delta)

	enemy.velocity = steer_dir * enemy.speed
	enemy.move_and_slide()

func check_transit_condition() -> void:
	var distance_to_p: float = enemy.global_position.distance_to(player.global_position)
	if distance_to_p <= danger_distance:
		transition.emit("Retreating")
	elif distance_to_p >= enemy.attack_range:
		transition.emit("Chasing")
	
	
