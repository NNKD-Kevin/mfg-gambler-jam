extends Entity
class_name EnemyAI

@export var target: CharacterBody2D
@export var weapon_resource: Item_resource

const stun_duration: float = 0.25
const knockback_friction: float = 1200.0

var latest_attacker: Node2D

func _ready() -> void:
	hurtbox.hurt.connect(_on_hurt)
	equip_weapon(weapon_resource)

func equip_weapon(resource: Item_resource) -> void:
	for child: Node2D in $WeaponHolder.get_children():
		child.queue_free()
	if not resource or not resource.packed_scene:
		return
	var weapon_scene: Weapon = resource.packed_scene.instantiate()
		
	weapon_scene._owner = self
		
	$WeaponHolder.add_child(weapon_scene)
	weapon = $WeaponHolder.get_child(0)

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

func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)

func get_weapon_holder() -> Node2D:
	return $WeaponHolder
