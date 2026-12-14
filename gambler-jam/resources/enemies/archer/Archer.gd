extends EnemyAI
var current_weapon='bow'
@onready var label: Label = $Label
@onready var gear: Sprite2D = $cycle

func load_stats():
	super()
	
	attributes.set_("max_health", 15) 
	attributes.set_("speed", 55)
	attributes.set_("aggressive_speed", 70)
	attributes.set_("turn_speed", 4.0)
	attributes.set_("aggressive_turn_speed", 8.0)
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
