extends Weapon

@export_file("*.tscn") var projectile_path: String
@onready var sword: AudioStreamPlayer2D = $Sword

var is_charging = false
var pull_back_strength = 0.0

func load_stat():
	super()
	
	attributes.set_("damage", 10.0)
	attributes.set_("projectile_damage", 15.0)
	attributes.set_("knockback", 5.0)
	attributes.set_("stun_duration", 0.25)

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	
	if not is_owned_by_ai and Global.stamina>=1:
		if Input.is_action_pressed("right_c"):
			charge_projectile(delta)
		elif is_charging:
			launch_axe()
			Global.stamina-=1
		elif Input.is_action_just_pressed("left_c"):
			request_attack()
			Global.stamina-=1

func cancel_charge():
	is_charging = false
	pull_back_strength = 0.0
	anim_player.play(&"RESET")

func charge_projectile(delta: float):
	if !is_charging:
			is_charging = true
			anim_player.play("pull_back")
	
	if not is_owned_by_ai:
		pull_back_strength = min(pull_back_strength + delta * 2, 1.0)
	else:
		pull_back_strength = min(pull_back_strength + delta * 0.4, 1.0)

	
func launch_axe():
	if not is_owned_by_ai: 
		durability-=5
		print(durability)
	if durability<=0 and not is_owned_by_ai:
		_owner.equip_weapon(null)
		_owner.current_weapon=null
		Global.weapon_num-=1
		queue_free()
		return
	var projectile_scene = load(projectile_path) as PackedScene
	var proj = projectile_scene.instantiate()
	get_tree().current_scene.add_child(proj)
	proj.global_position = hitbox.global_position
	proj.durability=durability
	var mous_pos: Vector2 = _owner.get_global_mouse_position()
	var damage = (attributes.get_("projectile_damage")+owner_attributes.get_("throw_damage")) * pull_back_strength
	var critical = check_critical()
	if critical:
		damage *= 1 + owner_attributes.get_("critical_damage_%")
	var take_dam=true
	if not Global.affect_by_long_range:
		take_dam=false
	var aim_direction: Vector2 = (mous_pos - proj.global_position).normalized()
	if Data.DEBUFFS['bad_aim']['state']:
		aim_direction=aim_direction.rotated(0.3)
	proj.load_(_owner, aim_direction, 600.0 * pull_back_strength, 5, damage, 5.0,critical,'axe',take_dam)
	sword.play()
	is_charging = false
	_owner.current_weapon=null
	_owner.equip_weapon(null)

func attack():
	is_attack_queued = false
	is_attacking = true
	sword.play()
	hurtbox_hit.clear()
	
	if _owner.get_global_mouse_position().x < _owner.global_position.x:
		anim_player.play(anim_names[1])
	else:
		anim_player.play(anim_names[0])
	if not is_owned_by_ai: 
		durability-=1
		Global.player_weapon_durability-=1
	if durability<=0 and not is_owned_by_ai:
		_owner.equip_weapon(null)
		_owner.current_weapon=null
		Global.weapon_num-=1
		queue_free()
		return
	

	
