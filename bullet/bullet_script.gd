class_name Bullet
extends Area2D

const SPEED : float = 500.0

func _physics_process(delta: float) -> void:
	global_position += global_transform.x * SPEED * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	if !is_multiplayer_authority():
		return
	
	if body is Enemy:
		var e = body as Enemy
		e.hit.rpc_id(1)
		queue_free()
