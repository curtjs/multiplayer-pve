extends Marker2D

@export var bullet_scene: PackedScene

@rpc("call_local")
func shoot(auth_pid: int, loc: Vector2, dir: Vector2) -> void:
	var bullet = bullet_scene.instantiate() as Bullet
	bullet.set_multiplayer_authority(auth_pid)
	add_child(bullet)
	bullet.top_level = true
	bullet.global_position = loc
	bullet.direction = dir

func _ready() -> void:
	set_process(is_multiplayer_authority())

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		shoot.rpc(
			multiplayer.get_unique_id(), 
			global_position, 
			global_position.direction_to(get_global_mouse_position())
		)
