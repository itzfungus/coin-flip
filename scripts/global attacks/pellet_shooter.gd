extends Marker2D

@onready var shooting_point: Marker2D = $shooting_point

func shoot_as_player():
	const PELLET = preload("res://scenes/player stuff/attacks/pellet_player.tscn")
	var new_pellet = PELLET.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	shooting_point.add_child(new_pellet)
	
func shoot_as_enemy():
	const PELLET = preload("res://scenes/enemys/attacks/pellet_enemy.tscn")
	var new_pellet = PELLET.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	shooting_point.add_child(new_pellet)

func shoot_as_dizzy():
	const PELLET = preload("res://scenes/enemys/attacks/pellet_dizzy.tscn")
	var new_pellet = PELLET.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	shooting_point.add_child(new_pellet)

func shoot_as_shot():
	const PELLET = preload("res://scenes/enemys/attacks/pellet_shot.tscn")
	var new_pellet = PELLET.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	shooting_point.add_child(new_pellet)

func shoot_as_sunny():
	const PELLET = preload("res://scenes/enemys/attacks/pellet_sunny.tscn")
	var new_pellet = PELLET.instantiate()
	new_pellet.global_position = shooting_point.global_position
	new_pellet.global_rotation = shooting_point.global_rotation
	shooting_point.add_child(new_pellet)
