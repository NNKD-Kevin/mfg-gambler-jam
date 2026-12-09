extends CharacterBody2D
class_name Entity

@export var hurtbox: Hurtbox
@export var animated_sprite: AnimatedSprite2D
@export var state_machine: State_Machine
@export var s_weapon: Item_resource
@export var weapon_holder: Node2D

var attributes: AttributeSet
var health: float
var last_attacker: Entity
var ally_groups: Array[String] = []
var stun_period: float = 0.25
var stun_timer: float = 0.0
var current_weapon_resource: Item_resource
var weapon: Weapon
var can_flip_sprite: bool = true
var can_move: bool = true

var knockback_velocity: Vector2 = Vector2.ZERO

const KNOCKBACK_FRICTION: float = 1200

func _ready() -> void:
	_on_ready()

func _on_ready():
	load_stats()
	health = attributes.get_("max_health") if attributes.get_("max_health") != 0.0 else 100.0
	equip_weapon(s_weapon)
	hurtbox.hurt.connect(_on_hurt)

func load_stats():
	attributes = AttributeSet.new()
	attributes.clear_()

func equip_weapon(resource: Item_resource) -> void:
	for child in weapon_holder.get_children():
		weapon_holder.remove_child(child)
		child.queue_free()
	
	current_weapon_resource = resource
	weapon = null
	
	if not resource or not resource.packed_scene:
		return
	
	var weapon_scene := resource.packed_scene.instantiate() as Weapon
	if not weapon_scene:
		return
	
	weapon_scene._owner = self
	weapon = weapon_scene
	weapon_holder.add_child(weapon)

func _on_process(_delta: float):
	pass

func _on_physics_process(_delta: float):
	if stun_timer >= 0:
		knockback_velocity = knockback_velocity.move_toward(Vector2.ZERO, KNOCKBACK_FRICTION * _delta)
		stun_timer -= _delta
	else:
		if state_machine.disabled:
			state_machine.disabled = false

func handle_weapon(_delta: float):
	if is_instance_valid(weapon):
		var is_attacking: bool = weapon.is_attacking
		can_move = not is_attacking or weapon.can_move_when_attack
		can_flip_sprite = not is_attacking or weapon.can_flip_sprite_when_attack

		if not is_attacking or weapon.can_move_rotate_when_attack:
			var mouse_pos: Vector2 = get_global_mouse_position()
			var target_angle: float = (mouse_pos - weapon_holder.global_position).angle()
			weapon_holder.rotation = rotate_toward(weapon_holder.rotation, target_angle, 12.0 * _delta)
			
func _on_hurt(damage: float, kb_dir: Vector2, force: float, stun_duration: float, critical: bool, attacker: Node2D) -> void:
	if attacker == self or is_arrays_intersect(attacker.get_groups(), ally_groups):
		return
	
	health -= damage 
	last_attacker = attacker
	
	apply_knockback(kb_dir, force)
	apply_stun(stun_duration)
	
	animated_sprite.modulate = Color(10.0, 2.0, 2.0, 1.0) if critical else Color(255.0, 0.0, 0.0, 1.0)
	var tween = create_tween()
	tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.15)

func apply_knockback(direction: Vector2, force: float):
	knockback_velocity += direction * force

func apply_stun(duration: float):
	stun_timer = duration
	state_machine.disabled = true

static func is_arrays_intersect(array_a: Array, array_b: Array) -> bool:
	var set_a = {}
	for item in array_a:
		set_a[item] = true
	
	for item in array_b:
		if set_a.has(item):
			return true
			
	return false
