extends Node2D
@onready var options: Panel = $CanvasLayer/Options

func _ready() -> void:
	options.visible=false
