extends Area2D
class_name Hurtbox

# Emits whenever a hitbox touches this hurtbox
signal hurt(damage: float, kb_dir: Vector2, kb_force: float, stun_duration: float, critical: bool, attacker: Node2D)

func receive_hit(damage: float, kb_dir: Vector2, kb_force: float, stun_duration: float, critical: bool, attacker: Node2D) -> void:
	hurt.emit(damage, kb_dir, kb_force, stun_duration, critical, attacker)
