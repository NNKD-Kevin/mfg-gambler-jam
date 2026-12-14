extends Weapon

@export_file("*.resource") var projectile_path: String

var pull_back_strength: float = 0.2
var charging_strength: float = 0.0
var active_strength: float = 0.2
var is_pulling_back: bool = false
var is_charging: bool = false
#Best game ever
func load_stat():
	super()
	attributes.set_("damage", 11.0)
	attributes.set_("projectile_damage", 15.0)
	attributes.set_("knockback", 5.0)
	attributes.set_("stun_duration", 0.25)
	attributes.set_("critical_chance", 20.0)
	attributes.set_("critical_damage_%", 0.2)

func _process(delta: float) -> void:
	if is_attacking:
		return
	if not is_owned_by_ai and Global.stamina>=1:
		if Input.is_action_pressed("right_c"):
			charge_projectile(delta)
		elif is_charging:
			launch_spear()
			Global.stamina-=1
			print('bruh')
		elif Input.is_action_pressed("left_c"):
			pull_back(delta)
		elif is_pulling_back:
			release_pull_back()
			Global.stamina-=1
			print('bruh')

func launch_spear():
	Global.spear_sound.emit()
	if not is_owned_by_ai:
		Global.player_weapon_durability-=5
	if durability<=0 and not is_owned_by_ai:
		_owner.equip_weapon(null)
		Global.weapon_num-=1
		queue_free()
		return
	var projectile_scene = load(projectile_path) as PackedScene
	var proj = projectile_scene.instantiate()
	get_tree().current_scene.add_child(proj)
	proj.global_position = hitbox.global_position
	proj.durability=durability-5
	var mous_pos: Vector2 = _owner.get_global_mouse_position()
	var damage = (attributes.get_("projectile_damage")) * charging_strength
	var critical = check_critical()
	if critical:
		damage *= 1 + owner_attributes.get_("critical_damage_%")
	var take_dam=true
	if not Global.affect_by_long_range:
		take_dam=false
	var aim_direction: Vector2 = (mous_pos - proj.global_position).normalized()
	if Data.DEBUFFS['bad_aim']['state']:
		aim_direction=aim_direction.rotated(0.3)
	proj.load_(_owner, aim_direction, 600.0 * charging_strength, randf_range(-0.2, 0.2), damage, round(charging_strength * 2),critical,'spear',take_dam)
	_owner.equip_weapon(null)
	_owner.current_weapon=null
	is_charging = false

func charge_projectile(delta: float):
	if !is_charging:
		is_charging = true
		anim_player.play("pulling_back")
		
	charging_strength = min(charging_strength + delta * (1/0.8+owner_attributes.get_("throw_damage")), 1.0)

func release_pull_back():
	is_pulling_back = false
			
	active_strength = pull_back_strength
	pull_back_strength = 0.2
			
	var anim: Animation = anim_player.get_animation(anim_names[0])
	var track_idx: int = anim.find_track("Hitbox:position", Animation.TYPE_VALUE) # <-- Match your Hitbox node name!
	if track_idx != -1:
		var key_pos: Vector2 = anim.track_get_key_value(track_idx, 0)
		key_pos.x = hitbox.position.x
		anim.track_set_key_value(track_idx, 0, key_pos)
				
	attack()
	if not is_owned_by_ai:
		Global.spear_sound.emit()

func cancel_pull():
	is_pulling_back = false
	pull_back_strength = 0.2
	anim_player.play(&"RESET")

func pull_back(delta: float):
	if !is_pulling_back:
		is_pulling_back = true
		anim_player.play("pulling_back")
		
	pull_back_strength = min(pull_back_strength + delta, 1.0)

func calculate_damage(critical: bool) -> float:
	var weapon_damage: float = attributes.get_("damage")
	var owner_damage: float = owner_attributes.get_("damage")
	var damage: float = (weapon_damage + owner_damage) * active_strength
	
	if critical:
		damage *= 1 + (owner_attributes.get_("critical_damage_%") + attributes.get_("critical_damage_%"))
	
	return damage
	
func check_critical() -> bool:
	var crit_chance = (owner_attributes.get_("critical_chance") + attributes.get_("critical_chance")) * active_strength
	var is_crit = randf() * 100.0 <= crit_chance
	return is_crit

func apply_recoil(area: Area2D):
	var from_area = area.global_position - _owner.global_position
	_owner.apply_knockback(from_area, -recoil * active_strength)
	_owner.apply_stun(recoil_duration * active_strength)

func kb_force() -> float:
	return (attributes.get_("knockback") + owner_attributes.get_("knockback")) * 64 * active_strength
