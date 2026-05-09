extends Area2D

var damage := Stats.player_shockwave_damage
var knockback := Stats.player_shockwave_knockback


func _on_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_shockwave_damage + Stats.player_base_damage, Stats.player_shockwave_knockback)
	#queue_free()

func _on_despawner_timeout() -> void:
	queue_free()

func take_damage(_damage) -> void:
	pass
