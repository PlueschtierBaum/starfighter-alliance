# projectile.gd
class_name Projectile
extends Area2D

@export var speed = 20
@export var damage = 1

func _physics_process(_delta: float) -> void:
	global_position -= Vector2(0, speed)

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Obstacle"):
		queue_free()
		area.receiveDamage(damage)

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
