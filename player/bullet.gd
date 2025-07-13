class_name Bullet
extends Area2D

const SPEED: float = 500

var direction: Vector2

func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta
