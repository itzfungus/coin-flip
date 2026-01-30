extends CharacterBody2D

var health = 999999999999999999999999999999.99999999999999999999

@onready var player: CharacterBody2D = $"../player"
@onready var cooldown: Timer = $cooldown
@onready var firerate: Timer = $firerate
@onready var pellet_shooter: Marker2D = $pellet_shooter

@export_category("constant variables")
@export var SPEED = 300.0

func attack():
	pellet_shooter.look_at(player.global_position)
	pellet_shooter.shoot_as_enemy()
	cooldown.start()

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * SPEED * 10 * delta
	
	
	move_and_slide()

func take_damage(damage):
	health -= damage
	
	if health < 1:
		queue_free()

func _on_cooldown_timeout() -> void:
	attack()
