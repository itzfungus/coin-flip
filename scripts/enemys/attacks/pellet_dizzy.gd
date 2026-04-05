extends Area2D

var travelled_distance : float

func _physics_process(delta: float) -> void:
	if not PlayerProperties.game_paused:
		var direction := Vector2.RIGHT.rotated(rotation)
		position += direction * Stats.dizzy_pellet_speed * delta # change this value with the attack speed PLEASE PLEASE PLEASE
		
		travelled_distance += int(Stats.dizzy_pellet_speed) * delta
		if travelled_distance > Stats.dizzy_pellet_range:
			queue_free()
			travelled_distance = 0
		
		
	

func _on_body_entered(body: Node2D) -> void:
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage(Stats.dizzy_pellet_damage, Stats.dizzy_pellet_knockback) #CHANGE THIS VALUE WITH THE DAMAGE OMFG
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	queue_free()
	if area.has_method("take_damage"):
		area.take_damage(Stats.dizzy_pellet_damage) #CHANGE THIS VALUE WITH THE DAMAGE OMFG
		queue_free()
