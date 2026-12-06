extends State

@onready var player: Player = owner
@export var animated_sprite: AnimatedSprite2D
@export var dash_timer: Timer
const speed: float = 150.0

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	
	#handle sprite direction
	var mouse_pos = player.get_global_mouse_position()
	var dir_x_of_mouse = mouse_pos.x - player.global_position.x
	if dir_x_of_mouse < 0:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false
	
	var direction: Vector2 = player.movement_inputs_check()
	player.velocity = direction * speed
	player.move_and_slide()
	
func check_transit_condition() -> void:
	if !player.is_inputing_movement():
		transition.emit("Idle")
	if dash_timer.is_stopped() and Input.is_action_just_pressed("dash"):
		transition.emit("Dashing")
		
