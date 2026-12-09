extends Node2D
class_name Ground_item

@export var animated_sprite: AnimatedSprite2D

var is_weapon: bool

static func create(resource: Item_resource) -> Ground_item:
	var item = Ground_item.new()
	item.load_resource(resource)
	return item

func load_resource(resource: Item_resource):
	var sprite_frames = resource.display_textures
	animated_sprite.sprite_frames = sprite_frames
	is_weapon = resource.is_weapon

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	animated_sprite.play(animated_sprite.sprite_frames.get_animation_names()[0])
