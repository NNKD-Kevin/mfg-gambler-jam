extends CharacterBody2D
class_name Player

@export var state_machine: State_Machine
@export var starting_weapon: Item_resource

var weapon: Weapon
var attributes: AttributeSet

func _ready() -> void:
	attributes = AttributeSet.new()
	equip_weapon(starting_weapon)

func equip_weapon(resource: Item_resource) -> void:
	for child: Node2D in $WeaponHolder.get_children():
		child.queue_free()
	if not resource or not resource.packed_scene:
		return
		
	var weapon_scene: Weapon = resource.packed_scene.instantiate()
	
	if weapon_scene.has_signal("attacked"):
		weapon_scene.attacked.connect(_on_attack)
		
	weapon_scene._owner = self
		
	$WeaponHolder.add_child(weapon_scene)
	weapon = $WeaponHolder.get_child(0)
	
func _physics_process(delta: float) -> void:
	var mouse_pos: Vector2 = get_global_mouse_position()
	if not weapon.is_attacking:
		var target_angle: float = (mouse_pos - $WeaponHolder.global_position).angle()
		$WeaponHolder.rotation = rotate_toward($WeaponHolder.rotation, target_angle, 12.0 * delta)

func _on_attack():
	transit_state("Attacking")

func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)
