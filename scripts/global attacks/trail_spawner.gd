extends Marker2D

@onready var spawnpoint: Marker2D = $spawnpoint

func spawn_trail_as_ink() -> void:
	const trail = preload("res://scenes/enemys/attacks/trail_ink.tscn")
	var new_trail = trail.instantiate()
	new_trail.global_position = spawnpoint.global_position
	new_trail.global_rotation = spawnpoint.global_rotation
	spawnpoint.add_child(new_trail)

func spawn_trail_as_rook() -> void:
	const trail = preload("res://scenes/enemys/attacks/trail_ink.tscn")
	var new_trail = trail.instantiate()
	new_trail.global_position = spawnpoint.global_position
	new_trail.global_rotation = spawnpoint.global_rotation
	new_trail.collision_layer = 8
	spawnpoint.add_child(new_trail)
