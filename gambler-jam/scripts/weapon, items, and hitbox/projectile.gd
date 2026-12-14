extends Node2D

@export var hitbox: Area2D
@export var deceleratation: float = 200.0
@export var use_velocty_in_calculating_damage: bool = false
@export var kbforce: float = 400.0
@export var stun_duration: float = 0.2
@export var exit_speed: float = 10.0
@export_file("*.tres") var drop_res_path: String = ""

var hurtbox_hit: Array[Node2D] = []
var is_fired: bool = false
var type=null
var piercing: int = 1
var _owner: Entity
var current_direction: Vector2 = Vector2.ZERO
var current_speed: float = 0.0
var veering: float = 0.0
var damage: float = 10.0
var is_crit=false
var take_damage=true

var durability=20
func load_(o: Entity, d: Vector2, s: float, v: float, dmg: float, p: int,crit: bool,type:String,take_dam: bool):
	_owner = o
	current_direction = d.normalized()
	current_speed = s
	veering = v
	damage = dmg
	piercing = p
	rotation = current_direction.angle()
	is_fired = true
	is_crit=crit
	type=type
	take_damage=take_dam
	

func _ready() -> void:
	hitbox.area_entered.connect(_on_hit)
	hitbox.body_entered.connect(_on_obstructed)
	

func _physics_process(delta: float) -> void:
	if is_fired:
		current_direction = current_direction.rotated(veering * delta)
		rotation = current_direction.angle()
		
		position += current_direction * current_speed * delta
		current_speed = move_toward(current_speed, 0.0, deceleratation * delta)
		
		if current_speed <= exit_speed:
			end()

func _on_obstructed(body: Node2D) -> void:
	if body is TileMapLayer or body is TileMap or body is StaticBody2D:
		end()

func _on_hit(area: Area2D) -> void:
	if not is_fired:
		return
	
	if not (area is Hurtbox):
		return

	if area in hurtbox_hit:
		return
	
	if area == _owner.hurtbox:
		return
	Global.axe_sound.emit()
	if type=='axe' or type=='spear':
		Global.axe_sound.emit()
	elif type=='arrow':
		Global.sword_sound.emit()
	hurtbox_hit.append(area)
	area.receive_hit(damage, current_direction, kbforce, stun_duration, is_crit, _owner,take_damage)
	
	piercing -= 1
	if piercing <= 0:
		end()

func end() -> void:
	if not is_fired:
		return
	is_fired = false
	
	if drop_res_path != "":
		var drop_res := load(drop_res_path) as Item_resource
		if drop_res != null:
			if _owner and is_instance_valid(_owner):
				if _owner is EnemyAI:
					queue_free()
					return
			
			var ground_item: Ground_item = Ground_item.create(drop_res,durability)
			ground_item.global_position = global_position
			ground_item.weapon_type=ground_item.resource.name
			var throw_dir: Vector2 = -current_direction
			var throw_speed: float = randf_range(80.0, 120.0)
			ground_item.set_velocity(throw_dir * throw_speed)
			ground_item.scale=Vector2(1.5,1.5)
			get_tree().current_scene.add_child.call_deferred(ground_item)
	queue_free()
