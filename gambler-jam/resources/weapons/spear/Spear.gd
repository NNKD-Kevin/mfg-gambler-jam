extends Weapon

func load_stat():
	super()
	
	attributes.set_("damage", 7.0)
	attributes.set_("knockback", 7.0)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_c"):
		request_attack()
