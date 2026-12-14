extends Area2D
class_name Ground_item

const SCENE: PackedScene = preload("res://scenes/items/Ground_item.tscn")
@export var animated_sprite: AnimatedSprite2D

var main_canidate = false

var is_weapon: bool
var velocity: Vector2 = Vector2.ZERO
@export var resource: Item_resource
var weapon_type=null
const FRICTION: float = 400.0

var durability=20
static func create(p_resource: Item_resource,p_durability: int):
	if p_resource:
		var item: Ground_item = SCENE.instantiate()
		item.load_resource(p_resource)
		p_resource.durability=p_durability
		return item

func _ready() -> void:
	if resource:
		load_resource(resource)

func load_resource(p_resource: Item_resource):
	if p_resource:
		var sprite_frames = p_resource.display_textures
		animated_sprite.sprite_frames = sprite_frames
		is_weapon = p_resource.is_weapon
		resource = p_resource

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if velocity != Vector2.ZERO:
		position += velocity * delta
		velocity = velocity.move_toward(Vector2.ZERO, FRICTION * delta)
	
	animated_sprite.play(animated_sprite.sprite_frames.get_animation_names()[0])
	var target_scale := Vector2(1.5, 1.5) if main_canidate else Vector2.ONE
	animated_sprite.scale = animated_sprite.scale.lerp(target_scale, 15.0 * delta)
	

func set_velocity(new_velocity: Vector2) -> void:
	velocity = new_velocity

func picked_up():
	queue_free()
