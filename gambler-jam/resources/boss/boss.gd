extends Entity
@onready var skill_cooldown_timer: Timer = $skill_cooldown

var skill_cooldown=30
var oppurtunity=0
var own_speed=100.0
var own_max_health=100.0
var own_damage=20
var own_critical_chance= 5.0
var own_critical_damage_percent=0.5
var durability=20
var current_weapon=null

func load_stats() -> void:
	super()
	attributes.set_("speed", own_speed)
	attributes.set_("max_health", own_max_health)
	attributes.set_("damage", own_damage)
	attributes.set_("critical_chance", own_critical_chance)
	attributes.set_("critical_damage_%", own_critical_damage_percent)
	#scale later
	oppurtunity=int(oppurtunity/5)
	oppurtunity+=randi_range(0,2)
	skill_cooldown_timer.wait_time=skill_cooldown

func _on_physics_process(_delta: float) -> void:
	pass

func equip_weapon(resource: Item_resource) -> void:
	pass
func apply_knockback(direction: Vector2, force: float) -> void:
	pass
func apply_stun(duration: float) -> void:
	pass
