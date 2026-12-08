extends CharacterBody2D
class_name Player
#@onready var weapon: AnimatedSprite2D = $weapon
#
@export var state_machine: State_Machine
@export var starting_weapon: Weapon_resource

var attributes: AttributeSet

func _ready() -> void:
	attributes = AttributeSet.new()
	equip_weapon(starting_weapon)

func equip_weapon(weapon: Weapon_resource) -> void:
	for child: Node2D in $WeaponHolder.get_children():
		child.queue_free()
	if not weapon or not weapon.packed_scene:
		return
		
	var weapon_scene: Weapon = weapon.packed_scene.instantiate()
	
	if weapon_scene.has_signal("attacked"):
		weapon_scene.attacked.connect(_on_attack)
		
	weapon_scene._owner = self
		
	$WeaponHolder.add_child(weapon_scene)
	
func _physics_process(delta: float) -> void:
	var mouse_pos: Vector2 = get_global_mouse_position()
	$WeaponHolder.look_at(mouse_pos)
#var holding=null
#
#func _process(delta: float) -> void:
	#weapon.visible=holding!=null
	#
#func _input(event: InputEvent) -> void:
	#if Input.is_action_just_pressed("drop_weapon"):
		#holding=null

#use later when player is attacked or smt, basically if the condition
#for changing of state is extenal and cannot use signal from the
#state itself

func _on_attack():
	transit_state("Attacking")

func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)
