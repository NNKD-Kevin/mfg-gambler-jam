extends Area2D
class_name Hurtbox

# Emits whenever a hitbox touches this hurtbox
signal hurt(damage: float, knockbacK: Vector2, attacker: Node2D)

func receive_hit(damage: float, knockback: Vector2, attacker: Node2D) -> void:
	hurt.emit(damage, knockback, attacker)
