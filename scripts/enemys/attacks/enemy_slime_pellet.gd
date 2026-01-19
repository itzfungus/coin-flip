extends CharacterBody2D

var target : Vector2
@onready var enemy_slime: CharacterBody2D = $"."
@onready var player: CharacterBody2D = $"."

func attack():
	var target_last_location = target
	look_at(target_last_location)
	velocity = transform.x * 1 * 60.0
	z_index = -1

func _process(delta: float) -> void:
	target = player.position
	if z_index != -1:
		attack()
