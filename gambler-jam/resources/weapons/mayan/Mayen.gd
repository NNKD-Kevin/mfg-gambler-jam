extends Weapon


func load_stat():
	super()
	attributes.set_("damage", 8.0)
	attributes.set_("knockback", 4.0)

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_c") and not is_owned_by_ai:
		request_attack()

func attack():
	is_attack_queued = false
	is_attacking = true
	
	hurtbox_hit.clear()
	
	anim_player.play(anim_name)

func get_kb(t: Node2D) -> Vector2:
	var kb_force:float = (attributes.get_("knockback") + owner_attributes.get_("knockback")) * 64 #64 is an arbitrary value no need to worry
	var kb_vector = (t.global_position - hitbox.global_position).normalized() * kb_force
	return kb_vector

func on_anim_finished(fname: StringName):
	if fname == anim_name:
		is_attacking = false
		
		if is_attack_queued:
			attack()
		else:
			anim_player.play(&"RESET")
