extends CharacterBody2D
@export var player: Player


var speed = 100
var test='none'

func _physics_process(delta: float) -> void:
	var direction=player.global_position-global_position
	velocity=direction.normalized()*speed
	var velocity_x=Vector2(velocity.x,0)
	var velocity_y=Vector2(0,velocity.y)
	if test=='x':
		velocity_x=Vector2(1,0)*speed
	elif test=='y':
		velocity_y=Vector2(0,1)*speed
	var collision_x=move_and_collide(velocity_x*delta)
	if collision_x and test=='none':
		var collider_x=collision_x.get_collider()
		if collider_x!=player:
			velocity_y=velocity_y.normalized()*speed
	var collision_y=move_and_collide(velocity_y*delta)
	if collision_y and test=='none':
		var collider_y=collision_y.get_collider()
		if collider_y!=player:
			velocity_x=velocity_x.normalized()*speed
			collision_x=move_and_collide(velocity_x*delta)
	if collision_x and round(player.global_position.y)==round(global_position.y):
		test='y'
	elif collision_y and round(player.global_position.x)==round(global_position.x):
		test='x'
	elif not collision_x and test=='y':
		test='none'
	elif not collision_y and test=='x':
		test='none'
	
