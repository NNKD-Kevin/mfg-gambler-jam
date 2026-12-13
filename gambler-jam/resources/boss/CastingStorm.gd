extends State

@onready var enemy = owner
@export var animated_sprite: AnimatedSprite2D
@export var lightning_scene: PackedScene

var timer = 0.0
var count = 5.0

func on_enter() -> void:
	timer = 0.8
	count = 5.0

func on_physics_process(_delta: float) -> void:
	
	animated_sprite.play("swinging")
	
	timer -= _delta
	if timer <= 0.0:
		count -= 1
		for i in range(5):
			var pos = Vector2(randi_range(-350,225),randi_range(-175,330))
			summon_lightnining(pos)
			
		timer = 0.8

func summon_lightnining(pos: Vector2):
	var lightning: Node2D = lightning_scene.instantiate()
	lightning._owner = enemy
	get_tree().current_scene.add_child(lightning)
	lightning.global_position = pos

func check_transit_condition() -> void:
	if count <= 0.0:
		transition.emit("Normal")
