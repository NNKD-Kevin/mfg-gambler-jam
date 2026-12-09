extends Node2D
class_name Weapon

var _owner: CharacterBody2D

signal attacked

@export var anim_player: AnimationPlayer
@export var hitbox: Area2D

var anim_name: StringName = &"attack"
var is_attack_queued: bool = false
var is_attacking: bool = false
var owner_attributes: AttributeSet
var hurtbox_hit: Array[Node2D] = []
var attributes: AttributeSet = AttributeSet.new()
var is_owned_by_ai = false

func _ready() -> void:
	
	load_stat()
	
	if is_instance_valid(_owner) and "attributes" in _owner and _owner.attributes != null:
		owner_attributes = _owner.attributes
	else:
		owner_attributes = AttributeSet.new()
	
	if is_instance_valid(_owner) and _owner is EnemyAI:
		is_owned_by_ai = true
	
	hitbox.area_entered.connect(_on_hitbox_area_entered)
	anim_player.animation_finished.connect(on_anim_finished)

func load_stat():
	attributes.clear_()

func left_click():
	pass

func right_click():
	pass

func request_attack():
	if !is_attacking:
		attack()
	else:
		is_attack_queued = true

func attack():
	is_attack_queued = false
	is_attacking = true
	
	hurtbox_hit.clear()
	
	anim_player.play(anim_name)

func calculate_damage(critical: bool) -> float:
	var weapon_damage: float = attributes.get_("damage")
	var owner_damage: float = owner_attributes.get_("damage")
	var damage: float = weapon_damage + owner_damage
	
	if critical:
		damage *= 1 + (owner_attributes.get_("critical_damage_%") + attributes.get_("critical_damage_%"))
	
	return damage

func _on_hitbox_area_entered(area: Area2D) -> void:
	if not (area is Hurtbox):
		return

	if area in hurtbox_hit:
		return
		
	if hurtbox_hit.is_empty():
		attacked.emit()
		
	hurtbox_hit.append(area)

	var crit_chance = owner_attributes.get_("critical_chance") + attributes.get_("critical_chance")

	var is_crit = randf() * 100.0 <= crit_chance
	var dmg = calculate_damage(is_crit)
	
	var kb: Vector2 = get_kb(area)
	
	area.receive_hit(dmg, kb, _owner)

func get_kb(t: Node2D) -> Vector2:
	var kb_force:float = (attributes.get_("knockback") + owner_attributes.get_("knockback")) * 64 #64 is an arbitrary value no need to worry
	var kb_vector = (t.global_position - _owner.global_position).normalized() * kb_force
	return kb_vector

func on_anim_finished(fname: StringName):
	if fname == anim_name:
		hitbox.monitoring = false
		is_attacking = false
		
		if is_attack_queued:
			attack()
		else:
			anim_player.play(&"RESET")
