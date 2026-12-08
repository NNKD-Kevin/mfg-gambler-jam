extends State

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D

const stun_duration: float = 0.25
const knockback_friction: float = 1200.0

var timer: float = 0.0
var knockback: Vector2 = Vector2.ZERO


func on_enter() -> void:
	timer = stun_duration
	knockback = enemy.knockback_vector
	
	enemy.velocity = knockback
	
	animated_sprite.modulate = Color(10.0, 10.0, 10.0, 1.0)
	var tween = create_tween()
	tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.15)

func on_physics_process(delta: float) -> void:
	enemy.velocity = enemy.velocity.move_toward(Vector2.ZERO, knockback_friction * delta)
	enemy.move_and_slide()
	
	timer -= delta

func check_transit_condition() -> void:
	if timer <= 0.0:
		if enemy.health <= 0:
			print("hello")
			enemy.queue_free()
		transition.emit("Retreating")
