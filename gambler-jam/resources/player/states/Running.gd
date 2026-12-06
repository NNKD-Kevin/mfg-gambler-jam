extends State

@onready var player: Player = owner
@export var animated_sprite: AnimatedSprite2D
@export var dash_timer: Timer
const speed: float = 150.0
const acceleration: float = 4500.0
const friction: float = 3000.0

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
	var v = player.velocity
	
	if direction != Vector2.ZERO:
		v = v.move_toward(direction * speed, acceleration * _delta)
	else:
		v = v.move_toward(Vector2.ZERO, friction * _delta)
	player.velocity = v
	
	player.move_and_slide()
	
func check_transit_condition() -> void:
	if dash_timer.is_stopped() and Input.is_action_just_pressed("dash"):
		transition.emit("Dashing")
	if player.velocity == Vector2.ZERO:
		transition.emit("Idle")
		
