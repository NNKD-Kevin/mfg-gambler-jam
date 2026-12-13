extends State

@onready var player: Player = owner
@export var animated_sprite: AnimatedSprite2D
@export var dash_timer: Timer
@export var random_timer: Timer
const speed: float = 150.0
const acceleration: float = 4500.0
const friction: float = 3000.0
var random_vector=Vector2.RIGHT.rotated(randf()*TAU)
func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	var direction:Vector2 = GameInputUtils.movement_inputs()
	var v = player.velocity
	
	if direction != Vector2.ZERO:
		v = v.move_toward(direction * speed, acceleration * _delta)
	else:
		v = v.move_toward(Vector2.ZERO, friction * _delta) if not Data.DEBUFFS['restless']['state'] else v.move_toward(random_vector*speed, 0) 
	v=v.rotated(randf()) if Data.DEBUFFS['nauseous']['state'] else v
	if player.current_weapon=='axe':
		v=v*0.5
	if Global.stamina<=1:
		v=v*0.75
	player.velocity = v
	player.move_and_slide()
	
func check_transit_condition() -> void:
	if dash_timer.is_stopped() and GameInputUtils.dash_check():
		transition.emit("Dashing")
	elif player.velocity == Vector2.ZERO:
		transition.emit("Idle")


func _on_dash_timer_timeout() -> void:
	random_vector=Vector2.RIGHT.rotated(randf()*TAU)
