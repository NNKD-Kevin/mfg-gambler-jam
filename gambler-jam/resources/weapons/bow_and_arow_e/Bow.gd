extends Weapon

@export_file("*.tscn") var projectile_path: String

var charging_strength: float = 0.2
var is_charging: bool = false
#Best game ever
func load_stat():
	super()
	attributes.set_("projectile_damage", 5.0)

func _process(delta: float) -> void:
	if not is_owned_by_ai:
		if Input.is_action_pressed("right_c"):
			charge_projectile(delta)
		elif is_charging:
			shoot()

func shoot():
	if Global.stamina>1 or is_owned_by_ai:
		Global.spear_sound.emit()
		var projectile_scene = load(projectile_path) as PackedScene
		var proj = projectile_scene.instantiate()
		get_tree().current_scene.add_child(proj)
		proj.global_position = hitbox.global_position
		
		var aim_direction: Vector2 = Vector2.ZERO
		var damage = (attributes.get_("projectile_damage")+owner_attributes.get_("shoot_damage")) * charging_strength
		var critical=false
		if not is_owned_by_ai:
			var mous_pos: Vector2 = _owner.get_global_mouse_position()
			aim_direction = (mous_pos - proj.global_position).normalized()
			if Data.DEBUFFS['bad_aim']['state']:
				aim_direction=aim_direction.rotated(0.3)
			critical = check_critical()
			if critical:
				damage *= 1 + owner_attributes.get_("critical_damage_%")
		if not Global.affect_by_long_range:
			damage=0
		else:
			aim_direction = Vector2.RIGHT.rotated(global_rotation)

		if not is_owned_by_ai:
			proj.load_(_owner, aim_direction, 800.0 * charging_strength, randf_range(-0.2, 0.2), damage, 1.0,critical,'arrow')
		else:
			proj.load_(_owner, aim_direction, 800.0 * charging_strength, randf_range(-0.5, 0.5), damage, 1.0,critical,'arrow')
		force_recoil(-aim_direction)
		
		is_charging = false
		charging_strength = 0.0
		anim_player.play(&"RESET")
		if not is_owned_by_ai: 
			durability-=1
			Global.player_weapon_durability-=1
		if durability==0 and not is_owned_by_ai:
			_owner.equip_weapon(null)
			Global.weapon_num-=1
			queue_free()
			return
		
		Global.stamina-=1

func cancel_charge():
	is_charging = false
	charging_strength = 0.0
	anim_player.play(&"RESET")

func force_recoil(dir: Vector2):
	_owner.apply_knockback(dir, -recoil)
	_owner.apply_stun(recoil_duration)

func charge_projectile(delta: float):
	if !is_charging:
			Global.bow_pull.emit()
			is_charging = true
			anim_player.play("pulling_back")
	if not is_owned_by_ai:
		charging_strength = min(charging_strength + delta * (0.8/0.9), 1.0)
	else:
		charging_strength = min(charging_strength + delta * (0.4/0.9), 1.0)
	
