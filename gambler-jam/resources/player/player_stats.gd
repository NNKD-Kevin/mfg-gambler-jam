extends Node
class_name AttributeSet

var attributes: Dictionary

func _init() -> void:
	attributes = {
		"max_health":0.0,
		"damage":10.0,
		"speed":10.0,
		"critical_chance":5.0,
		"critical_damage_%": 50
	}

func get_(attribute_name: String) -> float:
	if  not attribute_name in attributes.keys():
		return 0.0
	return attributes[attribute_name]

func set_(attribute_name: String, value: float):
	if  not attribute_name in attributes.keys():
		return
	attributes[attribute_name] = value
