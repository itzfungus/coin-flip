extends Marker2D

@onready var shooting_point: Marker2D = $shooting_point


const player_normal_pellet = preload("res://scenes/player stuff/attacks/pellet_player.tscn")
const player_bazooka_pellet = preload("res://scenes/player stuff/attacks/bazooka_player.tscn")
const enemy_pellet = preload("res://scenes/enemys/attacks/pellet_enemy.tscn")

func shoot_as_player_bazooka() -> void:
	var new_pellet = player_bazooka_pellet.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	shooting_point.add_child(new_pellet)

func shoot_as_player() -> void:
	var new_pellet = player_normal_pellet.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	shooting_point.add_child(new_pellet)
	
func shoot_as_enemy(type: String) -> void:
	var new_pellet = enemy_pellet.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	new_pellet.type = type
	shooting_point.add_child(new_pellet)
