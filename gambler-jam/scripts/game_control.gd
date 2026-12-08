extends Node2D
@onready var options: Panel = $CanvasLayer/Options
@onready var label: Label = $CanvasLayer/Options/Label
var weapon=preload("res://resources/weapons/weapon.tscn")


#func _ready() -> void:
	#options.visible=false
	#for i in range(5):
		#spawn_weapon()
	
func spawn_weapon():
	var a=weapon.instantiate()
	a.position=Vector2(randi_range(-320,320),randi_range(-170,170))
	add_child(a)
