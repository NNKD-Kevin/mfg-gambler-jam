extends State

@onready var player: Player = owner
@export var animated_sprite: AnimatedSprite2D
@export var cooldown_timer: Timer

const dash_period = 0.07
const dash_strength: float = 600.0

var dash_vector: Vector2
var dash_timer: float

func on_enter() -> void:
	dash_vector = player.velocity.normalized() * dash_strength
	cooldown_timer.start()
	dash_timer = dash_period
	
func on_physics_process(_delta: float) -> void:
	dash_timer -= _delta
	player.velocity = dash_vector
	player.move_and_slide()

func check_transit_condition() -> void:
	if dash_timer <= 0:
		transition.emit("Running")
		
	
