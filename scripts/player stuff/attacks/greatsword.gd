extends Area2D

var tween : Tween
@onready var greatsword: Marker2D = $".."
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func attack():
	
	tween = create_tween()
	
	tween.set_ease(Tween.EASE_OUT)
	
	tween.tween_property(
		collision_shape_2d,
		"disabled",
		false,
		0.1
	)
	
	tween.tween_property(
		greatsword,
		"global_rotation_degrees",
		greatsword.global_rotation_degrees + 129.2,
		0.7
	)
	
	
	tween.set_ease(Tween.EASE_IN)
	
	tween.tween_property(
		greatsword,
		"global_rotation_degrees",
		greatsword.global_rotation_degrees - 47.1,
		0.8
	)
	
	tween.tween_property(
		collision_shape_2d,
		"disabled",
		true,
		0.01
	)

func _on_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_greatsword_damage + Stats.player_base_damage, Stats.player_greatsword_knockback)
