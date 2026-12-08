extends Node
class_name AttributeSet

var attributes: Dictionary

func _init(
	p_max_health: float = 100.0,
	p_damage: float = 10.0,
	p_speed: float = 10.0,
	p_critical_chance: float = 5.0,
	p_critical_damage_percent: float = 1.5
) -> void:
	attributes = {
		"max_health": p_max_health,
		"damage": p_damage,
		"speed": p_speed,
		"critical_chance": p_critical_chance,
		"critical_damage_%": p_critical_damage_percent
	}

func get_(attribute_name: String) -> float:
	if  not attribute_name in attributes.keys():
		return 0.0
	return attributes[attribute_name]

func set_(attribute_name: String, value: float):
	attributes[attribute_name] = value

func clear_():
	for key in attributes:
		attributes[key] = 0.0
