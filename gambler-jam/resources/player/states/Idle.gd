extends State

@onready var player: Player = owner
@export var animated_sprite: AnimatedSprite2D

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("idle")
	
	#handle sprite direction
	var mouse_pos = player.get_global_mouse_position()
	var dir_x_of_mouse = mouse_pos.x - player.global_position.x
	if dir_x_of_mouse < 0:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false
	
func check_transit_condition() -> void:
	if player.is_inputing_movement():
		transition.emit("Running")
		
