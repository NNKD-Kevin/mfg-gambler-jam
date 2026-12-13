extends Entity
@onready var skill_cooldown_timer: Timer = $skill_cooldown
@export var target: CharacterBody2D
@export var lightning_scene: PackedScene

var skill_cooldown=30
var oppurtunity=0
var own_speed=100.0
var own_max_health=100.0
var own_damage=20
var own_critical_chance= 5.0
var own_critical_damage_percent=0.5
var durability=20
var current_weapon=null
var skill_choose=0
var number_of_skill=3

var timer = 3.0

func load_stats() -> void:
	super()
	attributes.set_("speed", own_speed)
	attributes.set_("max_health", own_max_health)
	attributes.set_("damage", own_damage)
	attributes.set_("critical_chance", own_critical_chance)
	attributes.set_("critical_damage_%", own_critical_damage_percent)
	#scale later
	oppurtunity=int(oppurtunity/5)
	oppurtunity+=randi_range(0,2)
	skill_cooldown_timer.wait_time=skill_cooldown

func summon_lightnining():
	var target_pos = target.global_position
	var lightning: Node2D = lightning_scene.instantiate()
	lightning._owner = self
	get_tree().current_scene.add_child(lightning)
	lightning.global_position = target_pos
	timer = 3.0

func _on_physics_process(_delta: float) -> void:
	if skill_choose!=0:
		skill_choose=0
		if skill_choose==1:
			pass 
	if health<=own_max_health*0.5:
		Global.affect_by_long_range=false
	else:
		Global.affect_by_long_range=true
	
	timer -= _delta
	if timer <= 0.0:
		summon_lightnining()

func _on_skill_cooldown_timeout() -> void:
	skill_choose=randi_range(1,number_of_skill+1)
