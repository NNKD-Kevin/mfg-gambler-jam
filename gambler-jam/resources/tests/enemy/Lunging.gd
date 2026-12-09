extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

var player: Node2D

const SPEED: float = 75.0
const TURN_SPEED: float = 4.0

const attack_distance = 40.0

func on_enter() -> void:
	player = enemy.target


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

	#Movement
	
	var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
	var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, TURN_SPEED, _delta)

	enemy.velocity = steer_dir * SPEED
	enemy.move_and_slide()

func check_transit_condition() -> void:
	var distance_to_p = enemy.global_position.distance_to(player.global_position)
	if distance_to_p <= attack_distance:
		enemy.weapon.request_attack()
		transition.emit("Strafing")
