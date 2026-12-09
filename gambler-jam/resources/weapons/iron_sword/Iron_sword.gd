extends Weapon

func load_stat():
	super()
	
	attributes.set_("damage", 10.0)
	attributes.set_("knockback", 5.0)

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_c"):
		request_attack()

func attack():
	if _owner.get_global_mouse_position().x < _owner.global_position.x:
		anim_name = &"attack_2"
	else:
		anim_name = &"attack"
	super()
	
