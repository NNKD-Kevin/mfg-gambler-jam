extends Node2D

@export var hitbox: Area2D
@export var r_time = 0.2
@export var damage: float = 1.0
@export var stun_duration: float = 0.15
@export var animation_player: AnimationPlayer

var _owner = CharacterBody2D

var hurtbox_hit: Array[Node2D] = []

func _ready() -> void:
	hitbox.area_entered.connect(_on_hitbox_area_entered)

func _physics_process(delta: float) -> void:
	if not animation_player.is_playing():
		Global.thunder_sound.emit()
		queue_free()

func _on_hitbox_area_entered(area: Area2D) -> void:
	if not (area is Hurtbox):
		return

	if area in hurtbox_hit:
		return
	
	if area == _owner.hurtbox:
		return
	hurtbox_hit.append(area)
	
	print(damage)
	area.receive_hit(damage, Vector2.ZERO, 0.0, 0.15, false, _owner,true)
