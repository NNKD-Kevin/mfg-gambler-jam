extends EnemyAI
var current_weapon='spear'
@onready var label: Label = $Label
@onready var gear: Sprite2D = $cycle

func load_stats() -> void:
	super()
	attributes.set_("max_health", 35) 
	attributes.set_("speed", 65)
	attributes.set_("aggressive_speed", 75)
	attributes.set_("turn_speed", 4.0)
	attributes.set_("aggressive_turn_speed", 8.0)
	attributes.set_("kb_resistance", 4.0)
	if Global.wave>4:
		label.visible=true
		gear.visible=true
	else:
		label.visible=false
		gear.visible=false

func _process(delta: float) -> void:
	super(delta)
	label.text=str(int(cycle))
	gear.rotation=(cycle-int(cycle))*TAU
