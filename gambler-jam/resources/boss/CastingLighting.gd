extends State

var timer = 0.0
@onready var enemy = owner

@export var lightning_scene: PackedScene
@export var animated_sprite: AnimatedSprite2D

func on_enter() -> void:
	timer = 0.8

func on_physics_process(_delta: float) -> void:
	animated_sprite.play("swinging")
	timer -= _delta

func summon_lightnining(target: Node2D):
	var target_pos = target.global_position
	var lightning: Node2D = lightning_scene.instantiate()
	lightning._owner = enemy
	get_tree().current_scene.add_child(lightning)
	lightning.global_position = target_pos

func check_transit_condition() -> void:
	if timer <= 0.0:
		summon_lightnining(enemy.target)
		transition.emit("Normal")
