extends Node2D
var type='sword'
@onready var skin: AnimatedSprite2D = $skin

func _ready() -> void:
	var gacha=randi_range(1,4)
	type=Data.WEAPONS[str(gacha)].type
	skin.play(type)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		if body.holding==null:
			body.holding=type
			body.weapon.play(type)
			queue_free()
