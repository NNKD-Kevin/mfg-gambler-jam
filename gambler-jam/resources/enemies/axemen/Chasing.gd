extends State

var throw_upper_range = 200.0
var throw_lower_range = 120.0

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

func on_enter():
	if enemy.weapon:
		enemy.weapon.cancel_charge()

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	if enemy.target:
		if enemy.target.global_position.x < enemy.global_position.x:
			animated_sprite.flip_h = true
		else:
			animated_sprite.flip_h = false

		var distance_to_p = enemy.global_position.distance_to(enemy.target.global_position)		
		if distance_to_p <= enemy.attack_range:
			if enemy.weapon:
				enemy.weapon.request_attack()

		var w1: Array[float] = Behaviors.chase_target(enemy.target.position, enemy)
		var w2: Array[float] = Behaviors.go_around_group(enemy, "ENEMY", personal_space)
		var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2)
		combined = EnemyAIUtils.normalize_array_neg1_1(combined)
		
		var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
		var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, enemy.turn_speed, _delta)

		enemy.velocity = steer_dir * enemy.speed
		enemy.move_and_slide()

func check_transit_condition() -> void:
	var distance_to_player = enemy.global_position.distance_to(enemy.target.global_position)
	if distance_to_player > throw_lower_range and distance_to_player < throw_upper_range:
		transition.emit("Throwing")
