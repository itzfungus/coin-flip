extends Area2D

var travelled_distance : float

@onready var player = $"."
@onready var damage = Stats.player_pellet_damage
@onready var knockback = Stats.player_pellet_knockback


func _physics_process(delta: float) -> void:
	if not PlayerProperties.game_paused:
		var direction := Vector2.RIGHT.rotated(rotation)
		position += direction * Stats.player_pellet_speed * delta 
		
		travelled_distance += int(Stats.player_pellet_speed) * delta
		if travelled_distance > Stats.player_pellet_range:
			queue_free()
			travelled_distance = 0
	


func _on_area_entered(area: Area2D) -> void:
	queue_free()
	if area.has_method("take_damage"):
		area.take_damage(Stats.player_pellet_damage)
		queue_free()


func _on_impact_detector_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_pellet_damage + Stats.player_base_damage, Stats.player_pellet_knockback)
	queue_free()
