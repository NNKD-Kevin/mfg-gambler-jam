extends EnemyAI

func _physics_process(delta: float) -> void:
	if stun_timer >= 0:
		velocity = velocity.move_toward(Vector2.ZERO, knockback_friction * delta)
		move_and_slide()
		
		stun_timer -= delta
	else:
		if state_machine.disabled:
			state_machine.disabled = false
	if weapon and is_instance_valid(weapon):
		var target_pos = target.global_position
		var target_angle: float = (target_pos - $WeaponHolder.global_position).angle()
		$WeaponHolder.rotation = rotate_toward($WeaponHolder.rotation, target_angle, 12.0 * delta)
	if health <= 0 and stun_timer <= 0:
		queue_free()
