extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

var player: Node2D
var safe_distance: float

var timer: float

func on_enter() -> void:
	player = enemy.target
	var current_distance: float = enemy.global_position.distance_to(player.global_position)
	timer = randf_range(1.5, 2.0)

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")

	if enemy.velocity.x < 0:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false
	
	timer -= _delta
	
	#get context behavior
	var w1: Array[float] = Behaviors.avoid_target(player, enemy)
	var w2: Array[float] = Behaviors.avoid_group(enemy, "ENEMY", personal_space)
	var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2)
	combined = EnemyAIUtils.normalize_array_neg1_1(combined)
	
	
	#movement
	var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
	var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, enemy.aggressive_turn_speed, _delta)

	enemy.velocity = steer_dir * enemy.aggressive_speed
	enemy.move_and_slide()

func check_transit_condition() -> void:
	var distance_to_player: float = enemy.global_position.distance_to(player.global_position)
	if timer <= 0:
		transition.emit("Chasing")
	
	
