extends State

@onready var player: Player = owner

const DURATION: float = 0.25
const PUSH_FORCE: float = 200.0
const FRICTION: float = 1200.0

var timer: float = 0.0

func on_enter() -> void:
	timer = DURATION
	var away_from_mouse: Vector2 = (player.global_position - player.get_global_mouse_position()).normalized()
	player.velocity = away_from_mouse * PUSH_FORCE

func on_physics_process(delta: float) -> void:
	player.velocity = player.velocity.move_toward(Vector2.ZERO, FRICTION * delta)
	player.move_and_slide()
	
	timer -= delta

func check_transit_condition() -> void:
	if timer <= 0.0:
		if GameInputUtils.is_inputing_movement():
			transition.emit("Running")
		else:
			transition.emit("Idle")
