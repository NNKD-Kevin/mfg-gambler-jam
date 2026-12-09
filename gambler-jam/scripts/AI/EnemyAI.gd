extends CharacterBody2D
class_name EnemyAI

@export var target: CharacterBody2D
@export var state_machine: State_Machine
@export var hurtbox: Hurtbox
@export var health = 100.0
@export var animated_sprite: AnimatedSprite2D

const stun_duration: float = 0.25
const knockback_friction: float = 1200.0

var stun_timer: float = 0.0
var latest_attacker: Node2D

func _ready() -> void:
	hurtbox.hurt.connect(_on_hurt)

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if stun_timer >= 0:
		velocity = velocity.move_toward(Vector2.ZERO, knockback_friction * delta)
		move_and_slide()
		
		stun_timer -= delta
	else:
		if state_machine.disabled:
			state_machine.disabled = false
	
	if health <= 0 and stun_timer <= 0:
		queue_free()

func _on_hurt(damage: float, kb: Vector2, attacker: Node2D) -> void:
	#calculate armor here later
	health -= damage
	latest_attacker = attacker
	
	state_machine.disabled = true
	
	stun_timer = stun_duration
	velocity = kb
	
	animated_sprite.modulate = Color(10.0, 10.0, 10.0, 1.0)
	var tween = create_tween()
	tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.15)

func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)
