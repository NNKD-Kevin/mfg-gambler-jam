extends CharacterBody2D
class_name EnemyAI

@export var target: CharacterBody2D
@export var state_machine: State_Machine
@export var hurtbox: Hurtbox
@export var health = 100.0

var latest_attacker: Node2D
var knockback_vector: Vector2

func _ready() -> void:
	hurtbox.hurt.connect(_on_hurt)

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if health <= 0:
		queue_free()

func _on_hurt(damage: float, knockback: Vector2, attacker: Node2D) -> void:
	#calculate armor here later
	health -= damage
	latest_attacker = attacker
	knockback_vector = knockback
	transit_state("Hurting")

func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)
