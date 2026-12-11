extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

const ARRIVAL_THRESHOLD: float = 12.0

var player: Node2D
var target_offset: Vector2

var timer: float = 0.0

func on_enter() -> void:
	player = enemy.target
	timer = 2.0
	
func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	if player:
		animated_sprite.flip_h = player.global_position.x < enemy.global_position.x
	
	timer -= _delta
	
	if enemy.weapon.is_charging and timer >= 0:
		enemy.weapon.charge_projectile(_delta)
	elif timer < 0:
		enemy.weapon.cancel_charge()
	
	var w1: Array[float] = Behaviors.chase_target(player.global_position, enemy)
	var w2: Array[float] = Behaviors.go_around_group(enemy, "ENEMY", personal_space)
	var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2)
	combined = EnemyAIUtils.normalize_array_neg1_1(combined)
	
	var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
	var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, enemy.turn_speed, _delta)

	enemy.velocity = steer_dir * enemy.speed
	enemy.move_and_slide()

func check_transit_condition() -> void:
	var distance_to_p = enemy.global_position.distance_to(player.global_position)
	if distance_to_p <= enemy.attack_range:
		transition.emit("Aiming")
