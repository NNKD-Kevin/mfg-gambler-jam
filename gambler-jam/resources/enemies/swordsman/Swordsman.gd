extends EnemyAI
var current_weapon='sword'
func load_stats():
	super()
	
	attributes.set_("max_health", 20) 
	attributes.set_("speed", 50)
	attributes.set_("aggressive_speed", 65)
	attributes.set_("turn_speed", 4.0)
	attributes.set_("aggressive_turn_speed", 8.0)
