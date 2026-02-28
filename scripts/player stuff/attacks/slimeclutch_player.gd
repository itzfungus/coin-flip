extends Area2D


func _on_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_clutch_damage + Stats.player_base_damage, Stats.player_clutch_knockback)
	queue_free()

func _on_despawner_timeout() -> void:
	queue_free()

func take_damage(damage):
	pass

func _on_hurtbox_area_entered(area: Area2D) -> void:
	queue_free()


func _on_parrytimeframe_timeout() -> void:
	collision_layer = 3
