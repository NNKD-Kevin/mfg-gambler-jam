extends CharacterBody2D
class_name Player
#@onready var weapon: AnimatedSprite2D = $weapon
#
@export var state_machine: State_Machine
@export var starting_weapon: Weapon

var attributes: AttributeSet

func _ready() -> void:
	attributes = AttributeSet.new()

func equip_weapon(weapon: Weapon) -> void:
	for child: Node2D in $WeaponHolder.get_children():
		child.queue_free()
	if !Weapon:
		return
	var weapon_scene: Node2D = weapon.packed_scene.new()
	$WeaponHolder.add_child(weapon_scene)
	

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



func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)
