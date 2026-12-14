extends Entity
class_name Player
@onready var camera_2d: Camera2D = $Camera2D
@onready var pickup: AudioStreamPlayer2D = $Pickup

@onready var pickup_region: Area2D = $PickupRegion
@onready var dash_timer: Timer = $"Dash Timer"

var current_pickup: Ground_item = null
var own_speed=120.0
var own_max_health=100.0
var own_damage=12.0
var own_throw_damage=20
var own_shoot_damage=10.0
var own_critical_chance= 5.0
var own_critical_damage_percent=0.5
var durability=20
var proj_dmg = 5.0
var current_weapon=null
var boss=preload("res://resources/boss/boss.tscn")

func set_stats() -> void:
	pass

func load_stats() -> void:
	super()
	set_stats()
	attributes.set_("speed", own_speed)
	attributes.set_("max_health", own_max_health)
	attributes.set_("damage", own_damage)
	attributes.set_("throw_damage",own_throw_damage)
	attributes.set_("shoot_damage",own_shoot_damage)
	attributes.set_("critical_chance", own_critical_chance)
	attributes.set_("critical_damage_%", own_critical_damage_percent)

func _on_physics_process(_delta: float) -> void:
	if Global.born_boss: 
		var boss_go=boss.instantiate()
		boss_go.target = self
		get_parent().add_child(boss_go)
		Global.thunder_sound.emit()
		Global.born_boss=false
	super(_delta)
	camera_2d.zoom=Vector2(1.5,1.5) if Data.DEBUFFS['short_sight']['state'] else Vector2(1.0,1.0)
	dash_timer.wait_time=1.0 if not Data.DEBUFFS['crippled']['state'] else 0.5
	handle_pick_and_drop()
	
	if can_flip_sprite:
		var mouse_pos: Vector2 = get_global_mouse_position()
		var dir_x_of_mouse: float = mouse_pos.x - global_position.x
		animated_sprite.flip_h = dir_x_of_mouse < 0.0

func handle_pick_and_drop() -> void:
	var nearby_pickup := pickup_region.get_overlapping_areas().filter(func(area): return area is Ground_item)
	
	nearby_pickup.sort_custom(func(a: Area2D, b: Area2D) -> bool:
		var origin: Vector2 = pickup_region.global_position
		return origin.distance_squared_to(a.global_position) < origin.distance_squared_to(b.global_position)
	)
	
	var closest_pickup: Ground_item = nearby_pickup[0] if not nearby_pickup.is_empty() else null
	
	if closest_pickup != current_pickup:
		if is_instance_valid(current_pickup):
			current_pickup.main_canidate = false
		
		current_pickup = closest_pickup
		
		if is_instance_valid(current_pickup):
			current_pickup.main_canidate = true
		
	if Input.is_action_just_pressed("drop_weapon") and current_weapon_resource:
		durability=Global.player_weapon_durability
		var ground_item: Ground_item = Ground_item.create(current_weapon_resource,durability)
		
		get_tree().current_scene.add_child(ground_item)
		ground_item.global_position = global_position
		
		var throw_dir: Vector2 = global_position.direction_to(get_global_mouse_position())
		var throw_speed: float = randf_range(160.0, 200.0)
		ground_item.set_velocity(throw_dir * throw_speed)
		ground_item.weapon_type=current_weapon
		current_weapon=null
		equip_weapon(null)
	
	if current_pickup and Input.is_action_just_pressed("pick_up_item") and not weapon:
		if current_pickup.is_weapon and not current_weapon_resource:
			equip_weapon(current_pickup.resource)
			current_weapon=current_pickup.weapon_type
			current_pickup.picked_up()
			pickup.play()





func _on_dropping_timer_timeout() -> void:
	if Data.DEBUFFS['slippery_hands']['state']:
		var chance=randi_range(1,100)
		if chance>75 and current_weapon!=null:
			durability=Global.player_weapon_durability
			var ground_item: Ground_item = Ground_item.create(current_weapon_resource,durability)
			if ground_item:
				get_tree().current_scene.add_child(ground_item)
				ground_item.global_position = global_position
				
				var throw_dir: Vector2 = global_position.direction_to(get_global_mouse_position())
				var throw_speed: float = randf_range(160.0, 200.0)
				ground_item.set_velocity(throw_dir * throw_speed)
			
			equip_weapon(null)
			
