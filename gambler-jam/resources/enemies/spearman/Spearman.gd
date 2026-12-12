extends EnemyAI
var current_weapon='spear'
func load_stats() -> void:
	super()
	attributes.set_("max_health", 35) 
	attributes.set_("speed", 65)
	attributes.set_("aggressive_speed", 75)
	attributes.set_("turn_speed", 4.0)
	attributes.set_("aggressive_turn_speed", 8.0)
	attributes.set_("kb_resistance", 4.0)
