extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

const CONSIDERATE_DISTANCE: float = 12.0

var player: Node2D
var target_offset: Vector2

func on_enter() -> void:
	player = enemy.target
	
	var random_angle: float = randf_range(0.0, TAU)
	var offset_radius: float = randf_range(80.0, 120.0)
	target_offset = Vector2.RIGHT.rotated(random_angle) * offset_radius

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	if player:
		animated_sprite.flip_h = player.global_position.x < enemy.global_position.x
		
		if enemy.global_position.distance_to(enemy.target.global_position) <= enemy.attack_range:
			enemy.weapon.request_attack()
		
		var target_pos: Vector2 = player.global_position + target_offset
		var w1: Array[float] = Behaviors.chase_target(target_pos, enemy)
		var w2: Array[float] = Behaviors.go_around_group(enemy, "ENEMY", personal_space)
		var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2)
		combined = EnemyAIUtils.normalize_array_neg1_1(combined)
		
		var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
		var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, enemy.turn_speed, _delta)

		enemy.velocity = steer_dir * enemy.speed
		enemy.move_and_slide()

func check_transit_condition() -> void:
	if player:
		var target_pos: Vector2 = player.global_position + target_offset
		if enemy.global_position.distance_to(target_pos) <= CONSIDERATE_DISTANCE:
			transition.emit("Strafing")
