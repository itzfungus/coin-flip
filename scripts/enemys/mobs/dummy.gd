extends CharacterBody2D

@onready var eyes: Sprite2D = $base/eyes
@onready var i_animation_player: AnimationPlayer = $i_animation_player
@onready var onhit_particle: CPUParticles2D = $onhit_particle
@onready var healing_paricle: CPUParticles2D = $healing_paricle

func take_damage(damage: float, knockback: float) -> void:
	if not damage <= 0.0:
		onhit_particle.emitting = true
		i_animation_player.play("hurt")
	else:
		healing_paricle.emitting = true
	
	if knockback > 0:
		velocity = -velocity * knockback


func _on_area_right_body_entered(_body: Node2D) -> void:
	eyes.position.x = 7.0
	eyes.rotation_degrees = 1.5

func _on_area_left_body_entered(_body: Node2D) -> void:
	eyes.position.x = -7.0
	eyes.rotation_degrees = -1.5


func _on_player_restart_game() -> void:
	queue_free()

func _on_aoe_hitbox_area_entered(area: Area2D) -> void:
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)
