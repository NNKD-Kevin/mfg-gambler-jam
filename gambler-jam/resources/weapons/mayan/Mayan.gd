extends Weapon

func load_stat():
	super()
	attributes.set_("damage", 30.0)
	attributes.set_("knockback", 6.0)
	attributes.set_("stun_duration", 0.25)

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_c") and not is_owned_by_ai:
		request_attack()

func _on_hitbox_area_entered(area: Area2D) -> void:
	if not (area is Hurtbox):
		return

	if area in hurtbox_hit:
		return
	
	if area == _owner.hurtbox:
		return
		
	hurtbox_hit.append(area)
	var max_dist: float = 64.0
	var dist: float = hitbox.global_position.distance_to(area.global_position)
	var falloff: float = clampf(1.0 - (dist / max_dist), 0.2, 1.0) # Change 0.2 to 0.0 if you want full 0% falloff at max range

	var is_crit = check_critical()
	var dmg = calculate_damage(is_crit) * falloff
	
	var stun_duration: float = attributes.get_("stun_duration")
	
	area.receive_hit(dmg, kb_dir(area), kb_force() * falloff, stun_duration, is_crit, _owner)

func attack():
	super()
	apply_recoil(hitbox)

func apply_recoil(area: Area2D):
	var from_area = (area.global_position - _owner.global_position).normalized()
	_owner.apply_knockback(from_area, recoil)
	_owner.apply_stun(recoil_duration)

func kb_dir(t: Node2D):
	return (t.global_position - _owner.global_position).normalized()
