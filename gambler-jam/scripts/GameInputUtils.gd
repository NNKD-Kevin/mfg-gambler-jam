extends Node
class_name GameInputUtils

static func movement_inputs() -> Vector2:
	var input_vector = Input.get_vector("left","right","up","down")
	return input_vector
	
static func is_inputing_movement() -> bool:
	return movement_inputs() != Vector2.ZERO
	
static func dash_check() -> bool:
	return Input.is_action_just_pressed("dash")
