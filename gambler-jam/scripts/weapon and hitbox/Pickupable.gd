extends Node2D
#class_name Pickupable
#
#@export var item_data: Item_resource
#@export var animated_sprite: AnimatedSprite2D
#
#@onready var hover_region: Area2D = $HoverRegion
#@onready var animation_player: AnimationPlayer = $AnimationPlayer
#
#@onready var tooltip: Control = $Tooltip
#@onready var name_label: Label = $Tooltip/VBoxContainer/NameLabel
#@onready var desc_label: Label = $Tooltip/VBoxContainer/DescLabel
#
#static func create(p_item_resource: Item_resource) -> Pickupable:
	#var scene: PackedScene = preload("res://scenes/items/Pickupable.tscn") # <-- Update this path!
	#var instance: Pickupable = scene.instantiate()
	#instance.item_data = p_item_resource
	#return instance
#
#func _ready() -> void:
	#tooltip.visible = false
	#tooltip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	#
	#hover_region.mouse_entered.connect(_on_mouse_entered)
	#hover_region.mouse_exited.connect(_on_mouse_exited)
	#
	#equip_item(item_data)
#
#func equip_item(p_item_resource: Item_resource) -> void:
	#item_data = p_item_resource
	#if not item_data:
		#return
		#
	#name_label.text = item_data.name
	#desc_label.text = item_data.description
	#
	#if item_data.display_textures and animated_sprite:
		#animated_sprite.sprite_frames = item_data.display_textures
		#var anims: PackedStringArray = item_data.display_textures.get_animation_names()
		#if anims.size() > 0:
			#animated_sprite.animation = anims[0]
			#animated_sprite.frame = 0
#
#func _on_mouse_entered() -> void:
	#tooltip.visible = true
	#if animation_player.has_animation("hover"):
		#animation_player.play("hover")
#
#func _on_mouse_exited() -> void:
	#tooltip.visible = false
	#
	#
