extends State

@onready var player: Player = owner
@export var animated_sprite: AnimatedSprite2D
@export var cooldown_timer: Timer

var dash_duration: float = 0.12 if Data.BUFFS['agility']['state'] else 0.08
const dash_speed: float = 900.0
const dash_acceleration: float = 6000.0
const dash_friction: float = 4500.0
const exit_speed: float = 150.0

var dash_direction: Vector2 = Vector2.ZERO
var dash_timer: float

func on_enter() -> void:
	if Global.stamina < 1:
		if GameInputUtils.is_inputing_movement():
			transition.emit("Running")
		else:
			transition.emit("Idle")
	else:
		Global.stamina -= 1
		print('duy gay'+str(Global.stamina))
	animated_sprite.play("rolling")
	
	var input_dir = GameInputUtils.movement_inputs()
	
	if input_dir != Vector2.ZERO:
		dash_direction = input_dir
	else:
		dash_direction = (player.get_global_mouse_position() - player.global_position).normalized()
	
	cooldown_timer.start()
	dash_timer = dash_duration
	
	
func on_physics_process(_delta: float) -> void:
	dash_duration = 0.12 if Data.BUFFS['agility']['state'] else 0.08
	dash_timer -= _delta
	
	var input_dir = GameInputUtils.movement_inputs()
	
	if dash_timer > 0:
		player.velocity = player.velocity.move_toward(dash_direction * dash_speed, _delta * dash_acceleration)
	else:
		player.velocity = player.velocity.move_toward(input_dir * exit_speed, _delta * dash_friction)
	player.move_and_slide()

func check_transit_condition() -> void:
	if dash_timer <= 0 and player.velocity.length() <= exit_speed + 1.0:
		if GameInputUtils.is_inputing_movement():
			transition.emit("Running")
		else:
			transition.emit("Idle")
		
	
