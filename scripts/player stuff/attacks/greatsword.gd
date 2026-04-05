extends Area2D

var tween : Tween

func attack():
	
	tween = create_tween()
	
	tween.set_ease(Tween.EASE_OUT)
	
	tween.tween_property(
		$"..",
		"global_rotation_degrees",
		$"..".global_rotation_degrees + 129.2,
		0.7
	)
	
	tween.tween_property(
		$CollisionShape2D,
		"disabled",
		false,
		0.2
	)
	
	tween.set_ease(Tween.EASE_IN)
	
	tween.tween_property(
		$"..",
		"global_rotation_degrees",
		$"..".global_rotation_degrees - 47.1,
		0.8
	)
	
	tween.tween_property(
		$CollisionShape2D,
		"disabled",
		false,
		0.78
	)

func _process(_delta: float) -> void:
	if not PlayerProperties.game_paused:
		pass

func _on_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_greatsword_damage + Stats.player_base_damage, Stats.player_clutch_knockback)
