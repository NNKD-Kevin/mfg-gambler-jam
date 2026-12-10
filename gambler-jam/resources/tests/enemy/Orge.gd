extends EnemyAI

func load_stats():
	super()
	
	attributes.set_("max_health", 150) 
	attributes.set_("speed", 30)
	attributes.set_("aggressive_speed", 50)
	attributes.set_("turn_speed", 4.0)
	attributes.set_("aggressive_turn_speed", 8.0)
