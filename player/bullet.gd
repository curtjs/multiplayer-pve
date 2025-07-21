class_name Bullet
extends Area2D

const SPEED: float = 500

var direction: Vector2

func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	destroy()

func destroy() -> void:
	print("bullet removed")
	queue_free()
