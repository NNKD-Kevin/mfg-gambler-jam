extends CharacterBody2D
class_name Player
@onready var weapon: AnimatedSprite2D = $weapon

@export var state_machine: State_Machine
var holding=null

func _process(delta: float) -> void:
	weapon.visible=holding!=null
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("drop_weapon"):
		holding=null

func movement_inputs_check() -> Vector2:
	var input_vector = Input.get_vector("left","right","up","down")
	return input_vector
	
func is_inputing_movement() -> bool:
	return movement_inputs_check() != Vector2.ZERO

#use later when player is attacked or smt, basically if the condition
#for changing of state is extenal and cannot use signal from the
#state itself
func transit_state(state_name: String) -> void:
	state_machine.transit_state(state_name)
