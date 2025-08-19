extends Marker2D

@export var bullet_scene : PackedScene

@rpc("call_local")
func shoot() -> void:
	var bullet = bullet_scene.instantiate() as Bullet
	bullet.top_level = true
	bullet.global_transform = global_transform
	bullet.set_multiplayer_authority(multiplayer.get_remote_sender_id())
	add_child(bullet)

func _process(delta: float) -> void:
	if !is_multiplayer_authority():
		return
	
	if Input.is_action_just_pressed("shoot"):
		shoot.rpc()
