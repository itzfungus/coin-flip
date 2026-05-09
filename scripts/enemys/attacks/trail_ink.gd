extends Area2D

@onready var sprite: Sprite2D = $Sprite2D
var despawner_timeout := false

var damage := Stats.player_trail_damage
var knockback := Stats.player_trail_knockback

func _process(_delta: float) -> void:
	if not PlayerProperties.game_paused:
		if despawner_timeout:
			sprite.modulate.a -= 0.007
		
		if sprite.modulate.a <= 0.2:
			queue_free()
	


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_trail_damage, Stats.player_trail_knockback)


func _on_despawntimer_timeout() -> void:
	despawner_timeout = true
