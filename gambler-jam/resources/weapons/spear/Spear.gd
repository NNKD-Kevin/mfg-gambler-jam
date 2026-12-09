extends Weapon

var pull_back_strength: float = 0.2
var active_strength: float = 0.2
var is_pulling_back: bool = false

func load_stat():
	super()
	attributes.set_("damage", 14.0)
	attributes.set_("knockback", 6.0)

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
			
			var anim: Animation = anim_player.get_animation(anim_name)
			var track_idx: int = anim.find_track("Hitbox:position", Animation.TYPE_VALUE) # <-- Match your Hitbox node name!
			if track_idx != -1:
				var key_pos: Vector2 = anim.track_get_key_value(track_idx, 0)
				key_pos.x = hitbox.position.x
				anim.track_set_key_value(track_idx, 0, key_pos)
				
			attack()

func attack():
	super()

func calculate_damage(critical: bool) -> float:
	var weapon_damage: float = attributes.get_("damage")
	var owner_damage: float = owner_attributes.get_("damage")
	var damage: float = (weapon_damage + owner_damage) * active_strength
	
	if critical:
		damage *= 1 + (owner_attributes.get_("critical_damage_%") + attributes.get_("critical_damage_%"))
	
	return damage

func get_kb(t: Node2D) -> Vector2:
	var owner_kb = owner_attributes.get_("knockback")
	if owner_kb == null:
		owner_kb = 0.0
		
	var kb_force: float = (attributes.get_("knockback") + owner_kb) * 64.0
	var kb_vector: Vector2 = (t.global_position - _owner.global_position).normalized() * kb_force * active_strength
	return kb_vector
