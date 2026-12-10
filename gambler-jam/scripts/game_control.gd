extends Node2D
var weapon=preload("res://scenes/items/Ground_item.tscn")
var sword_res=preload("res://resources/weapons/iron_sword/Iron_sword.tres")
var spear_res=preload("res://resources/weapons/spear/Spear.tres")
var mayan_res=preload("res://resources/weapons/mayan/Mayan.tres")
var bow_res=preload("res://resources/weapons/bow_and_arow_e/Bow.tres")
var weapon_resources=[sword_res,spear_res,mayan_res,bow_res]
var brute_path=preload("res://resources/enemies/brute/Brute.tscn")
var swordman_path=preload("res://resources/enemies/swordsman/Swordsman.tscn")
var melee_enemies=[brute_path,swordman_path]
var enemy_archer_path=preload("res://resources/enemies/archer/Archer.tscn")
var spawnpoints=[Vector2(-335,-170),Vector2(-45,-280),Vector2(250,-160),Vector2(375,100),Vector2(240,340),Vector2(-50,420),Vector2(-320,330)]
var player_path=preload("res://resources/player/Player.tscn")
@onready var player: Player = $Player
var spawning=false
var enemy_list=[]
var num=0
func _ready() -> void:
	for i in range(4):
		spawn_weapon()
		
		
		
func spawn_weapon():
	var ground_item:Ground_item = Ground_item.create(weapon_resources[randi_range(0,len(weapon_resources)-1)])
	ground_item.global_position=Vector2(randi_range(-350,225),randi_range(-175,330))
	add_child(ground_item)

func spawn_enemies(type:String):
	var enemy=null
	if type=='normal':
		enemy=melee_enemies[randi_range(0,len(melee_enemies)-1)].instantiate()
	elif type=='archer':
		enemy=enemy_archer_path.instantiate()
	enemy.global_position=spawnpoints[randi_range(0,len(spawnpoints)-1)]
	if player: enemy.target=player
	add_child(enemy)
	Global.enemy_count+=1


func _on_spawning_smoothener_timeout() -> void:
	if not player:
		var character=player_path.instantiate()
		add_child(character)
	if spawning:
		spawn_enemies(enemy_list[num])
		num+=1
		if num==len(enemy_list):
			spawning=false
			num=0
		queue_redraw()
	if Global.enemy_count<=0:
		Global.enemy_count=0
		spawning=true
		if Global.wave<5: Global.wave+=1
		enemy_list=Global.enemy_list[Global.wave]
		

		
		
		
