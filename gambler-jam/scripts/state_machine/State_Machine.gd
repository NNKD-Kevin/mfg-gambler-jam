extends Node
class_name State_Machine

@export var starting_state: State

var states: Dictionary = {}
var current_state: State
var disabled: bool = false

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.transition.connect(transit_state)
	if starting_state:
		starting_state.on_enter()
		current_state = starting_state

func _process(delta: float) -> void:
	if current_state and not disabled:
		current_state.on_process(delta)

func _physics_process(delta: float) -> void:
	if current_state and not disabled:
		current_state.on_physics_process(delta)
		current_state.check_transit_condition()

func transit_state(state_name: String):
	if state_name.to_lower() == current_state.name.to_lower():
		return
		
	var new_state: State = states.get(state_name.to_lower())
	
	if !new_state:
		return
	
	if current_state:
		current_state.on_exit()
	
	current_state = new_state
	current_state.on_enter()
