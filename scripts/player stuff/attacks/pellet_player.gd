extends Area2D

var travelled_distance

func _physics_process(delta: float) -> void:
	var direction := Vector2.RIGHT.rotated(rotation)
	position += direction * 1000.0 * delta # change this value with the attack speed PLEASE PLEASE PLEASE
	
	travelled_distance += 1000.0 * delta
	if travelled_distance > 1200:
		queue_free()
	
	
