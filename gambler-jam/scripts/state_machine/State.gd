extends Node
class_name State

@warning_ignore("unused_signal")
signal transition

func on_enter() -> void:
	pass

func on_exit() -> void:
	pass

func check_transit_condition() -> void:
	pass

func on_process(_delta: float) -> void:
	pass

func on_physics_process(_delta: float) -> void:
	pass

func manual_transit(state_name: String) -> void:
	var state_machine: State_Machine = get_parent()
	state_machine.transit_state(state_name)
