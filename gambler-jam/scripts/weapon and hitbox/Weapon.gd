extends Node2D
class_name Weapon

var person: CharacterBody2D

signal attacked

@export var anim_player: AnimationPlayer
@export var anim_name: StringName
@export var hitbox: Area2D
@export var damage: float

var is_attack_queued: bool = false
var is_attacking: bool = false
var p_attributes: AttributeSet
var hurtbox_hit: Array[Node2D] = []


func _ready() -> void:
	hitbox.monitoring = false
	
	if is_instance_valid(person) and "attributes" in person and person.attributes != null:
		p_attributes = person.attributes
	else:
		p_attributes = AttributeSet.new()
	
	hitbox.area_entered.connect(_on_hitbox_area_entered)
	anim_player.animation_finished.connect(on_anim_finished)

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("left_c"):
		left_click()
	elif Input.is_action_pressed("right_c"):
		right_click()

func left_click():
	if Input.is_action_just_pressed("left_c"):
		request_attack()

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
	
	hitbox.monitoring = true
	anim_player.play(anim_name)
	
	attacked.emit()

func calculate_damage(critical: bool) -> float:
	var base_damage: float = p_attributes.get_("damage")
	var critical_damage: float = p_attributes.get_("critical")
	if critical:
		return (base_damage + damage) * critical_damage
	return (base_damage + damage)

func _on_hitbox_area_entered(area: Area2D) -> void:
	if not (area is Hurtbox):
		return

	if area in hurtbox_hit:
		return
		
	hurtbox_hit.append(area)

	var is_crit = randf() * 100.0 <= p_attributes.get_("critical_chance")
	var dmg = calculate_damage(is_crit)
	area.receive_hit(dmg, person)

func on_anim_finished(fname: StringName):
	if fname == anim_name:
		hitbox.monitoring = false
		is_attacking = false
		
		if is_attack_queued:
			attack()
		else:
			anim_player.play(&"RESET")
