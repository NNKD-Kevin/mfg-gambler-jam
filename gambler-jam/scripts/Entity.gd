extends CharacterBody2D
class_name Entity

@export var hurtbox: Hurtbox
@export var animated_sprite: AnimatedSprite2D
@export var state_machine: State_Machine
@export var s_weapon: Item_resource
@export var weapon_holder: Node2D
@export var ally_groups: Array[String] = []


var boss_borned=false


var attributes: AttributeSet
var health: float
var last_attacker: Entity
var stun_period: float = 0.25
var stun_timer: float = 0.0
var current_weapon_resource: Item_resource
var weapon: Weapon
var can_flip_sprite: bool = true
var speed: float
var knockback_velocity: Vector2 = Vector2.ZERO
var hit_tween: Tween
var is_player=not is_in_group("ENEMY")
const KNOCKBACK_FRICTION: float = 1200.0
var cycle=0
func _ready() -> void:
	_on_ready()
	is_player=not is_in_group("ENEMY")
	if is_player:
		Global.add_health.connect(_add_health)
func _add_health(value:int):
	health=min(100,health+value)
func plus_health(value:int):
	health+=value
func _on_ready() -> void:
	# Run after state machine nodes so knockback layers cleanly on top of movement
	process_physics_priority = 10
	load_stats()
	health = attributes.get_("max_health") if attributes.get_("max_health") != 0.0 else 100.0
	#health+=cycle*5
	speed = attributes.get_("speed") if attributes.get_("speed") != 0.0 else 100.0
	equip_weapon(s_weapon)
	hurtbox.hurt.connect(_on_hurt)

func load_stats() -> void:
	attributes = AttributeSet.new()
	attributes.clear_()

func equip_weapon(resource: Item_resource) -> void:
	if not weapon_holder or not is_instance_valid(weapon_holder):
		return
	
	for child in weapon_holder.get_children():
		weapon_holder.remove_child(child)
		child.queue_free()
	
	current_weapon_resource = null
	weapon = null
	
	if not resource or not resource.packed_scene:
		return
	
	# Duplicate the resource so each entity gets its own independent copy
	current_weapon_resource = resource.duplicate(true)
	
	var weapon_scene := current_weapon_resource.packed_scene.instantiate() as Weapon
	if not weapon_scene:
		return
	
	weapon_scene._owner = self
	weapon = weapon_scene
	weapon_holder.add_child(weapon)
	weapon.durability=resource.durability
	Global.player_weapon_durability=weapon.durability

func _process(delta: float) -> void:
	_on_process(delta)
	if is_player:
		Global.player_health=health
	var a=int(cycle)
	if Global.wave>4 and not Global.have_boss:
		if cycle<10:
			cycle+=delta/15
		else:
			cycle+=delta/5
		if int(cycle)>a and not is_player:
			Global.crank_sound.emit()
	if cycle>=11 and is_in_group("ENEMY") and not Global.have_boss:
		Global.have_boss=true
		Global.born_boss=true
		boss_borned=true
		return
func _physics_process(delta: float) -> void:
	_on_physics_process(delta)

func _on_process(_delta: float) -> void:
	handle_weapon(_delta)
	speed = attributes.get_("speed")
	if is_instance_valid(weapon):
		speed += weapon.attributes.get_("speed")
		
		
func _on_physics_process(_delta: float) -> void:
	# Always decay knockback every frame so residual force never lingers or stacks
	knockback_velocity = knockback_velocity.move_toward(Vector2.ZERO, KNOCKBACK_FRICTION * _delta)

	if stun_timer > 0.0:
		stun_timer -= _delta
		velocity = knockback_velocity
		move_and_slide()
	else:
		if state_machine.disabled:
			state_machine.disabled = false
		if health <= 0.0:
			if is_in_group("ENEMY"):
				Global.enemy_count-=1
				if int(cycle)>Global.cycle_max:
					Global.cycle_max=int(cycle)
					print(Global.cycle_max)
				queue_free()
				return
			else:
				queue_free()
				if not Global.lose:
					Global.losing.emit()
			
		
		# Apply any remaining knockback on top of state machine velocity without accumulating it
		if knockback_velocity != Vector2.ZERO:
			velocity += knockback_velocity
			move_and_slide()
			velocity -= knockback_velocity
			
func handle_weapon(_delta: float) -> void:
	can_flip_sprite = true

	if is_instance_valid(weapon):
		var is_attacking: bool = weapon.is_attacking
		can_flip_sprite = not is_attacking or weapon.can_rotate_sprite_while_attack

		if not is_attacking or weapon.can_rotate_weapon_while_attack:
			var mouse_pos: Vector2 = get_global_mouse_position()
			var target_angle: float = (mouse_pos - weapon_holder.global_position).angle()
			weapon_holder.rotation = rotate_toward(weapon_holder.rotation, target_angle, 12.0 * _delta)
			
func _on_hurt(damage: float, kb_dir: Vector2, force: float, stun_duration: float, critical: bool, attacker: Node2D, take_damage:bool) -> void:
	if take_damage or attributes.get_('max_health')<1000:
		if attacker == self or is_arrays_intersect(attacker.get_groups(), ally_groups):
			return
		if attacker.current_weapon=='sword':
			Global.sword_sound.emit()
		elif attacker.current_weapon=='axe':
			Global.axe_sound.emit()
		if is_player and Global.armor_left>0:
			Global.armor_left-=1
			print('Blocked')
			apply_knockback(kb_dir, force)
			return
		else:
			health -= damage 
		last_attacker = attacker
		
		apply_knockback(kb_dir, force)
		apply_stun(stun_duration)
		
		if hit_tween:
			hit_tween.kill()
		animated_sprite.modulate = Color(10.0, 2.0, 2.0, 1.0) if critical else Color(10.0, 10.0, 10.0, 1.0)
		hit_tween = create_tween()
		hit_tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.15)

func apply_knockback(direction: Vector2, force: float) -> void:
	# Overwrite instead of += so simultaneous hits don't launch the entity at combined speed
	knockback_velocity = direction.normalized() * max((force - (attributes.get_("kb_resistance") * 64)), 0.0)

func apply_stun(duration: float) -> void:
	stun_timer = maxf(stun_timer, duration)
	state_machine.disabled = true

static func is_arrays_intersect(array_a: Array, array_b: Array) -> bool:
	var set_a = {}
	for item in array_a:
		set_a[item] = true
	
	for item in array_b:
		if set_a.has(item):
			return true
			
	return false
