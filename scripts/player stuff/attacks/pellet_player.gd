extends Area2D

var travelled_distance : float
@onready var player = $"."

func _physics_process(delta: float) -> void:
	if not PlayerProperties.game_paused:
		var direction := Vector2.RIGHT.rotated(rotation)
		position += direction * Stats.player_pellet_speed * delta 
		
		travelled_distance += int(Stats.player_pellet_speed) * delta
		if travelled_distance > Stats.player_pellet_range:
			queue_free()
			travelled_distance = 0
	

func _on_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_pellet_damage + Stats.player_base_damage, Stats.player_pellet_knockback)
		queue_free()
