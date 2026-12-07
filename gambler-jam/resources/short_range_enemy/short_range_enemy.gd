extends CharacterBody2D
@export var player: Player


var speed = 100
var test='none'
var collide_x=false
var collide_y=false
var a

func _physics_process(delta: float) -> void:
	var direction=player.global_position-global_position
	if collide_x:
		direction.y=global_position.y
		collide_x=false
	if collide_y:
		direction.x=global_position.x
		collide_y=false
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
			collide_x=true
	var collision_y=move_and_collide(velocity_y*delta)
	if collision_y and test=='none':
		var collider_y=collision_y.get_collider()
		if collider_y!=player:
			collide_y=true
	if collision_x and not collision_y and round(player.global_position.y)==round(global_position.y) and round(player.global_position.x)!=round(global_position.x):
		if test=='none': test='y'
	elif collision_y and not collision_y and round(player.global_position.x)==round(global_position.x) and round(player.global_position.y)!=round(global_position.y):
		if test=='none': test='x'
	elif not collision_x and test=='y':
		test='none'
	elif not collision_y and test=='x':
		test='none'
	
