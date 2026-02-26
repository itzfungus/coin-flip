extends CharacterBody2D

@onready var player: CharacterBody2D = $"../player"
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var enemy_dizzy_health := 3.0
@onready var timerfirerate: Timer = $timerfirerate
var firerate_timeout := false

func attack():
	if randf() < 0.5:
		pellet_shooter.look_at(player.global_position)
		pellet_shooter.rotation_degrees += 20
	else:
		pellet_shooter.look_at(player.global_position)
		pellet_shooter.rotation_degrees -= 20
	
	
	pellet_shooter.shoot_as_dizzy()
	timerfirerate.start()
	firerate_timeout = false
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * Stats.enemy_dizzy_speed * 10 * delta
	
	if firerate_timeout:
		attack()
	
	move_and_slide()

func take_damage(damage):
	enemy_dizzy_health -= damage
	
	
	if enemy_dizzy_health <= 0:
		queue_free()



func _on_area_right_body_entered(body: Node2D) -> void:
	animation_player.play("eye_right")

func _on_area_left_body_entered(body: Node2D) -> void:
	animation_player.play("eye_left")


func _on_player_restart_game() -> void:
	queue_free()


func _on_timerfirerate_timeout() -> void:
	firerate_timeout = true
