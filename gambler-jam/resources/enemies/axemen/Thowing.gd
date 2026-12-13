extends State

var axe_res=preload("res://resources/weapons/axe/axe.tres")

var throw_upper_range = 200.0
var throw_lower_range = 120.0

@onready var enemy: EnemyAI = owner
@export var animated_sprite: AnimatedSprite2D
@export var personal_space: Area2D

func on_enter():
	if enemy.weapon:
		enemy.weapon.cancel_charge()

func on_exit() -> void:
	if enemy.weapon:
		enemy.weapon.cancel_charge()
func on_physics_process(_delta: float) -> void:
	animated_sprite.play("running")
	if enemy.target:
		if enemy.target.global_position.x < enemy.global_position.x:
			animated_sprite.flip_h = true
		else:
			animated_sprite.flip_h = false
		
		if enemy.weapon:
			enemy.weapon.charge_projectile(_delta)
			if enemy.weapon.pull_back_strength >= 1.0:
				enemy.weapon.launch_axe()
				enemy.equip_weapon(axe_res.duplicate())
				enemy.current_weapon = "axe"
				enemy.weapon.cancel_charge()

func check_transit_condition() -> void:
	if enemy.target:
		var distance_to_player = enemy.global_position.distance_to(enemy.target.global_position)
		if distance_to_player < throw_lower_range or distance_to_player > throw_upper_range:
			transition.emit("Chasing")
