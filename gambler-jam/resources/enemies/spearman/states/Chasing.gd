extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

const ARRIVAL_THRESHOLD: float = 12.0

var player: Node2D
var target_offset: Vector2

var distance_to_starfe: float


func on_enter() -> void:
	player = enemy.target
	if player:
		var distance_to_p = enemy.global_position.distance_to(player.global_position)
		distance_to_starfe = randf_range(90.0,100.0) 
		if enemy.weapon:
			enemy.weapon.cancel_pull()
	
func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	if player:
		animated_sprite.flip_h = player.global_position.x < enemy.global_position.x
	
		var w1: Array[float] = Behaviors.chase_target(player.global_position, enemy)
		var w2: Array[float] = Behaviors.go_around_group(enemy, "ENEMY", personal_space)
		var combined: Array[float] = EnemyAIUtils.sum_float_arrays(w1, w2)
		combined = EnemyAIUtils.normalize_array_neg1_1(combined)
		
		var chosen_dir: Vector2 = EnemyAIUtils.get_best_unobstructed_path(enemy, combined)
		var steer_dir: Vector2 = EnemyAIUtils.steer_towards(enemy, chosen_dir, enemy.turn_speed, _delta)

		enemy.velocity = steer_dir * enemy.speed
		enemy.move_and_slide()

func check_transit_condition() -> void:
	if player:
		var distance_to_p = enemy.global_position.distance_to(player.global_position)
		if distance_to_p <= distance_to_starfe:
			transition.emit("Strafing")
