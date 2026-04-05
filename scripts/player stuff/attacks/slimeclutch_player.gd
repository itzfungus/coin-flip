extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var parryslowmowindow: Timer = $parryslowmowindow

func _on_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_clutch_damage + Stats.player_base_damage, Stats.player_clutch_knockback)

func _on_despawner_timeout() -> void:
	queue_free()

func take_damage(_damage) -> void:
	animation_player.play("parry")
	Engine.time_scale = 0.5
	parryslowmowindow.start()
	

func _ready() -> void:
	sprite_2d.modulate = Color(1.0, 1.0, 1.0)

func _on_parrytimeframe_timeout() -> void:
	collision_layer = 3


func _on_parryslowmowindow_timeout() -> void:
	Engine.time_scale = 1.0
