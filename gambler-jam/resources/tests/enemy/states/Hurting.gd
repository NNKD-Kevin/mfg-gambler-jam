extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D

@export var stun_duration: float = 0.25
@export var knockback_friction: float = 1200.0

var timer: float = 0.0
var knockback_velocity: Vector2 = Vector2.ZERO


func on_enter() -> void:
	timer = stun_duration
	var from_attacker: Vector2 = (enemy.global_position - enemy.latest_attacker.global_position).normalized()
	knockback_velocity = from_attacker * 300.0
	
	enemy.velocity = knockback_velocity
	
	animated_sprite.modulate = Color(10.0, 10.0, 10.0, 1.0)
	var tween = create_tween()
	tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.15)

func on_physics_process(delta: float) -> void:
	enemy.velocity = enemy.velocity.move_toward(Vector2.ZERO, knockback_friction * delta)
	enemy.move_and_slide()
	
	timer -= delta

func check_transit_condition() -> void:
	if timer <= 0.0:
		transition.emit("Retreating")
