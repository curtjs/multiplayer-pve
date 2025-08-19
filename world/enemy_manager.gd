extends Node

@export var enemy_scene: PackedScene

var alive_enemies: Array[Enemy] = []
var wave = 1

func spawn_wave(enemy_count: int) -> void:
	var spawn_point = get_tree().get_nodes_in_group("EnemySpawnpoint").pick_random()
	var grid_size = 64.0
	var enemies_per_row = int(ceil(sqrt(enemy_count)))
	
	for i in range(enemy_count):
		var row = i / enemies_per_row
		var col = i % enemies_per_row
		var offset = Vector2(col * grid_size, row * grid_size)
		var spawn_pos = spawn_point.global_position + offset
		spawn_enemy(spawn_pos)

func spawn_enemy(spawn_pos: Vector2) -> void:
	var enemy = enemy_scene.instantiate() as Enemy
	
	enemy.global_position = spawn_pos
	add_child.call_deferred(enemy, true)
	
	alive_enemies.append(enemy)
	enemy.killed.connect(handle_enemy_death)

func handle_enemy_death(enemy: Enemy) -> void:
	alive_enemies.erase(enemy)
	
	if alive_enemies.is_empty():
		wave += 1
		spawn_wave(5*wave)
