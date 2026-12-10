extends Weapon

var pull_back_strength: float = 0.2
var active_strength: float = 0.2
var is_pulling_back: bool = false
#Best game ever
func load_stat():
	super()
	attributes.set_("damage", 20.0)
	attributes.set_("knockback", 6.0)
	attributes.set_("stun_duration", 0.25)
	attributes.set_("critical_chance", 20.0)
	attributes.set_("critical_damage_%", 0.2)

func _process(delta: float) -> void:
	if is_attacking:
		return
		
	if Input.is_action_pressed("left_c"):
		if !is_pulling_back:
			is_pulling_back = true
			anim_player.play("pulling_back")
		
		pull_back_strength = min(pull_back_strength + delta, 1.0)
	else:
		if is_pulling_back:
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
