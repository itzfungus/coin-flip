extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func take_damage(damage: float, knockback: float) -> void:
	if not damage <= 0.0:
		animation_player.play("hurt")
	
	if knockback > 0:
		velocity = -velocity * knockback


func _on_area_right_body_entered(_body: Node2D) -> void:
	animation_player.play("eyes_right")

func _on_area_left_body_entered(_body: Node2D) -> void:
	animation_player.play("eyes_left")


func _on_player_restart_game() -> void:
	queue_free()
