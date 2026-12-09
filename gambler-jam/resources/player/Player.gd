extends CharacterBody2D
class_name Player

@export var state_machine: State_Machine
@export var starting_weapon: Item_resource
@export var health: float = 100.0

@onready var pickup_region: Area2D = $PickupRegion
@export var hurt_box: Hurtbox

var weapon: Weapon
var attributes: AttributeSet
var current_pickup: Ground_item = null
var current_weapon_resource: Item_resource = null

var latest_attacker: Node2D
var stun_timer: float = 0.0
var stun_duration: float = 0.2
const knockback_friction: float = 1200.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	attributes = AttributeSet.new()
	hurt_box.hurt.connect(_on_hurt)
	equip_weapon(starting_weapon)

func equip_weapon(resource: Item_resource) -> void:
	for child: Node2D in $WeaponHolder.get_children():
		child.queue_free()
	if not resource or not resource.packed_scene:
		return
	
	current_weapon_resource = resource
	var weapon_scene: Weapon = resource.packed_scene.instantiate()
	
	if weapon_scene.has_signal("attacked"):
		weapon_scene.attacked.connect(_on_attack)
		
	weapon_scene._owner = self
		
	$WeaponHolder.add_child(weapon_scene)
	weapon = $WeaponHolder.get_child(0)
	
func _physics_process(delta: float) -> void:
	if health<=0:
		get_tree().change_scene_to_file("res://scenes/lose.tscn")
	if stun_timer >= 0:
		velocity = velocity.move_toward(Vector2.ZERO, knockback_friction * delta)
		move_and_slide()
		
		stun_timer -= delta
	else:
		if state_machine.disabled:
			state_machine.disabled = false
	
	if health <= 0 and stun_timer <= 0:
		queue_free()
	
	if weapon and is_instance_valid(weapon):
		var mouse_pos: Vector2 = get_global_mouse_position()
		if not weapon.is_attacking:
			var target_angle: float = (mouse_pos - $WeaponHolder.global_position).angle()
			$WeaponHolder.rotation = rotate_toward($WeaponHolder.rotation, target_angle, 12.0 * delta)
		
	var nearby_pickup = pickup_region.get_overlapping_areas().filter(func(area): return area is Ground_item)
	
	nearby_pickup.sort_custom(func(a: Area2D, b: Area2D) -> bool:
		var origin: Vector2 = pickup_region.global_position
		return origin.distance_squared_to(a.global_position) < origin.distance_squared_to(b.global_position)
	)
	
	var closest_pickup: Ground_item = nearby_pickup[0] if not nearby_pickup.is_empty() else null
	
	if closest_pickup != current_pickup:
		if is_instance_valid(current_pickup):
			current_pickup.main_canidate = false
		
		current_pickup = closest_pickup
		
		if is_instance_valid(current_pickup):
			current_pickup.main_canidate = true
		
	if Input.is_action_just_pressed("drop_weapon") and current_weapon_resource:
		var ground_item: Ground_item = Ground_item.create(current_weapon_resource)
		
		get_tree().current_scene.add_child(ground_item)
		ground_item.global_position = global_position
		
		var throw_dir: Vector2 = global_position.direction_to(get_global_mouse_position())
		var throw_speed: float = randf_range(180.0, 220.0)
		ground_item.set_velocity(throw_dir * throw_speed)
		
		current_weapon_resource = null
		equip_weapon(current_weapon_resource)
	
	if current_pickup and Input.is_action_just_pressed("pick_up_item") and not weapon:
		if current_pickup.is_weapon and not current_weapon_resource:
			equip_weapon(current_pickup.resource)
			current_pickup.picked_up()

func _on_hurt(damage: float, kb: Vector2, attacker: Node2D) -> void:
	if attacker == self:
		return
	
	health -= damage
	latest_attacker = attacker
	
	state_machine.disabled = true
	
	stun_timer = stun_duration
	velocity = kb
	
	animated_sprite.modulate = Color(10.0, 10.0, 10.0, 1.0)
	var tween = create_tween()
	tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.15)

func _on_attack():
	transit_state("Attacking")

func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)
