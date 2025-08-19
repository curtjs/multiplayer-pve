class_name Enemy
extends CharacterBody2D

signal killed(enemy: Enemy)

@export var speed: float = 150

var target_player: Player
var health = 1

func _ready() -> void:
	if !is_multiplayer_authority():
		return
	
	target_player = get_tree().get_nodes_in_group("Players").pick_random()
	speed = randf_range(100, 250)

func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority():
		return
	
	look_at(target_player.global_position)
	velocity = transform.x * speed
	
	move_and_slide()

@rpc("any_peer", "call_local", "reliable")
func hit() -> void:
	health -= 1
	
	if health <= 0:
		queue_free()
		killed.emit(self)
