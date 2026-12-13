extends State

var timer = 0.0
var ability_timer = 0.0
@export var animated_sprite: AnimatedSprite2D
@export var lightning_scene: PackedScene
@onready var enemy: EnemyAI = owner

func on_enter() -> void:
	timer = randf_range(2.0, 4.0)
	ability_timer = 4.0

func on_physics_process(_delta: float) -> void:
	timer -= _delta
	animated_sprite.play("idle")
	
	if ability_timer > 0:
		ability_timer -= _delta
	else:
		if enemy.global_position.distance_to(enemy.target.global_position) <= 50.0:
			ability_timer = 4.0
			summon_lightnining()
			

func summon_lightnining():
	var lightning: Node2D = lightning_scene.instantiate()
	lightning._owner = enemy
	lightning.scale = Vector2(4.0,4.0)
	get_tree().current_scene.add_child(lightning)
	lightning.global_position = enemy.global_position

func check_transit_condition() -> void:
	if timer <= 0.0:
		if not enemy.global_position.distance_to(enemy.target.global_position) <= 60.0:
			var rand = randi_range(1,4)
			if rand == 1:
				transition.emit("CastingStorm")
			else:
				transition.emit("CastingLightning")
		else:
			timer >= 0.0
