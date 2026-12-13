extends Node2D
class_name Weapon

var _owner: CharacterBody2D

@export var anim_player: AnimationPlayer
@export var hitbox: Area2D
@export var anim_names: Array[String] = ["attack"]
@export var recoil: float = 100.0
@export var recoil_duration: float = 0.15
@export var can_rotate_weapon_while_attack: bool = true
@export var can_rotate_sprite_while_attack: bool = true

var is_attack_queued: bool = false
var is_attacking: bool = false
var owner_attributes: AttributeSet
var hurtbox_hit: Array[Node2D] = []
var attributes: AttributeSet = AttributeSet.new()
var is_owned_by_ai = false
var durability=20

func _ready() -> void:
	
	load_stat()
	
	owner_attributes = _owner.attributes
	
	if _owner is EnemyAI:
		is_owned_by_ai = true
	
	hitbox.area_entered.connect(_on_hitbox_area_entered)
	anim_player.animation_finished.connect(on_anim_finished)

func load_stat():
	attributes.clear_()

func charge_projectile(delta: float):
	pass

func request_attack():
	if !is_attacking:
		attack()
	else:
		is_attack_queued = true

func attack():
	if Global.stamina>1 or is_owned_by_ai:
		is_attack_queued = false
		is_attacking = true
		
		hurtbox_hit.clear()
		
		anim_player.play(anim_names[0])
		if not is_owned_by_ai: 
			durability-=1
			Global.player_weapon_durability-=1
		if durability==0 and not is_owned_by_ai:
			_owner.equip_weapon(null)
			Global.weapon_num-=1
			queue_free()
			return
		Global.stamina-=1
func _on_hitbox_area_entered(area: Area2D) -> void:
	if not (area is Hurtbox):
		return

	if area in hurtbox_hit:
		return
	
	if area == _owner.hurtbox:
		return
		
	if hurtbox_hit.is_empty():
		apply_recoil(area)
		
	hurtbox_hit.append(area)

	var is_crit = check_critical()
	var dmg = calculate_damage(is_crit)
	
	var stun_duration: float = attributes.get_("stun_duration")
	
	area.receive_hit(dmg, kb_dir(area), kb_force(), stun_duration, is_crit, _owner)

func calculate_damage(critical: bool) -> float:
	var weapon_damage: float = attributes.get_("damage")
	var owner_damage: float = owner_attributes.get_("damage")
	var damage: float = weapon_damage + owner_damage
	
	if critical:
		damage *= 1 + (owner_attributes.get_("critical_damage_%") + attributes.get_("critical_damage_%"))
	
	return damage

func apply_recoil(area: Area2D):
	var from_area = area.global_position - _owner.global_position
	_owner.apply_knockback(from_area, -recoil)
	_owner.apply_stun(recoil_duration)

func check_critical() -> bool:
	var crit_chance = owner_attributes.get_("critical_chance") + attributes.get_("critical_chance")
	var is_crit = randf() * 100.0 <= crit_chance
	return is_crit

func kb_force() -> float:
	return (attributes.get_("knockback") + owner_attributes.get_("knockback")) * 64

func kb_dir(t: Node2D):
	return (t.global_position - _owner.global_position).normalized()

func on_anim_finished(anim_name: StringName):
	if anim_name in anim_names:
		is_attacking = false
		
		if is_attack_queued:
			attack()
		else:
			anim_player.play(&"RESET")

	
