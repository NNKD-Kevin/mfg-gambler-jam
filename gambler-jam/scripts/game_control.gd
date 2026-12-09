extends Node2D
var weapon=preload("res://scenes/items/Ground_item.tscn")
var sword_res=preload("res://resources/weapons/iron_sword/Iron_sword.tres")
var spear_res=preload("res://resources/weapons/spear/Spear.tres")
var mayan_res=preload("res://resources/weapons/mayan/Mayan.tres")
var weapon_resources=[sword_res,spear_res,mayan_res]
var enemy_path=preload("res://resources/tests/enemy/Enemy.tscn")
@onready var player: Player = $Player

func _ready() -> void:
	for i in range(4):
		spawn_weapon()
	for i in range(100):
		spawn_enemies()
func spawn_weapon():
	var ground_item:Ground_item = Ground_item.create(weapon_resources[randi_range(0,len(weapon_resources)-1)])
	ground_item.global_position=Vector2(randi_range(-350,225),randi_range(-175,330))
	add_child(ground_item)

func spawn_enemies():
	var enemy=enemy_path.instantiate()
	enemy.global_position=Vector2(randi_range(-350,225),randi_range(-175,330))
	enemy.target=player
	add_child(enemy)
