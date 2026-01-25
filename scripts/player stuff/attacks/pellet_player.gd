extends Area2D

var travelled_distance : float

func _physics_process(delta: float) -> void:
	var direction := Vector2.RIGHT.rotated(rotation)
	position += direction * 100.0 * delta # change this value with the attack speed PLEASE PLEASE PLEASE
	
	travelled_distance += 100 * delta
	if travelled_distance > 1200:
		queue_free()
		travelled_distance = 0
	

func _on_body_entered(body: Node2D) -> void:
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage(3) #CHANGE THIS VALUE WITH THE DAMAGE OMFG
