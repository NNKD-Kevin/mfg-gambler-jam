extends CharacterBody2D

@export var wdai: WDAI
@export var speed = 100.0

func _physics_process(delta: float) -> void:
	
	var dir = wdai.get_desired_vector()
	
	velocity = dir * speed
	
	move_and_slide()
