extends Resource
class_name Weapon_resource

@export var name: String = "Unnamed"
@export var description: String = "none?! pretty bland weapon ain't it?"
@export var packed_scene: PackedScene
@export var display_texture_on_ground: SpriteFrames
@export var display_texture_on_UI: SpriteFrames

#var type='sword'
#@onready var skin: AnimatedSprite2D = $skin
#
#func _ready() -> void:
	#var gacha=randi_range(1,4)
	#type=Data.WEAPONS[str(gacha)].type
	#skin.play(type)
#
#
#func _on_area_2d_body_entered(body: Node2D) -> void:
	#if body is Player:
		#if body.holding==null:
			#body.holding=type
			#body.weapon.play(type)
			#queue_free()
