extends Entity
class_name EnemyAI

@export var target: CharacterBody2D
@export var attack_range: float = 40.0

var aggressive_speed: float
var turn_speed: float
var aggressive_turn_speed: float

func handle_weapon(_delta: float) -> void:
	if weapon and target and is_instance_valid(target):
		var target_pos: Vector2 = target.global_position
		var target_angle: float = (target_pos - weapon_holder.global_position).angle()
		weapon_holder.rotation = rotate_toward(weapon_holder.rotation, target_angle, 12.0 * _delta)

func _on_ready() -> void:
	super()
	aggressive_speed = attributes.get_("aggressive_speed")
	turn_speed = attributes.get_("turn_speed")
	aggressive_turn_speed = attributes.get_("aggressive_turn_speed")

func _on_process(_delta: float) -> void:
	super(_delta)
	aggressive_speed = attributes.get_("aggressive_speed")
	turn_speed = attributes.get_("turn_speed")
	
	if not target:
		state_machine.disabled = true
	
	if is_instance_valid(weapon):
		aggressive_speed += weapon.attributes.get_("speed")
