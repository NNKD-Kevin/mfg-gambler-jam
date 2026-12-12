extends Node
class_name GameInputUtils

static func movement_inputs() -> Vector2:
	if not Data.DEBUFFS['crippled']['state']:
		if not Data.DEBUFFS['joint_dislocation']['state']:
			if not Data.DEBUFFS['directionless']['state']:
				var input_vector = Input.get_vector("left","right","up","down") if not Data.DEBUFFS['moonwalk']['state'] else -Input.get_vector("left","right","up","down") 
				return input_vector
			else:
				var input_vector = Input.get_vector("up",'down',"left","right") if not Data.DEBUFFS['moonwalk']['state'] else -Input.get_vector("up",'down',"left","right") 
				return input_vector
		else:
			if not Data.DEBUFFS['directionless']['state']:
				var input_vector = Input.get_vector("left2","right2","up2","down2") if not Data.DEBUFFS['moonwalk']['state'] else -Input.get_vector("left2","right2","up2","down2") 
				return input_vector
			else:
				var input_vector = Input.get_vector("up2",'down2',"left2","right2") if not Data.DEBUFFS['moonwalk']['state'] else -Input.get_vector("up2",'down2',"left2","right2") 
				return input_vector
	return Vector2.ZERO
static func is_inputing_movement() -> bool:
	return movement_inputs() != Vector2.ZERO
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("dash"):
		Global.dash_sound.emit()
static func dash_check() -> bool:
	return Input.is_action_just_pressed("dash")
	
