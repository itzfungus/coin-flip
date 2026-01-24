extends CharacterBody2D

@onready var player: CharacterBody2D = $"../player"

@export_category("constant variables")
@export var SPEED = 300.0

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * SPEED * 10 * delta
	move_and_slide()
