extends State

@onready var player: Player = owner
@export var animated_sprite: AnimatedSprite2D
@export var dash_timer: Timer

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("idle")
	
func check_transit_condition() -> void:
	if dash_timer.is_stopped() and GameInputUtils.dash_check():
		transition.emit("Dashing")
	if GameInputUtils.is_inputing_movement():
		transition.emit("Running")
		
