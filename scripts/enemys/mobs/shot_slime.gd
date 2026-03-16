extends CharacterBody2D


@onready var player: CharacterBody2D = $"../player"
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var shot_slime_health := 3.0
@onready var timerfirerate: Timer = $timerfirerate
@onready var stuntimer: Timer = $stuntimer
var firerate_timeout := false
var stun := false

func _ready() -> void:
	Scores.enemys_alive += 1

func attack():
	pellet_shooter.look_at(player.global_position)
	pellet_shooter.shoot_as_shot()
	
	pellet_shooter.look_at(player.global_position)
	pellet_shooter.rotation_degrees += 25
	pellet_shooter.shoot_as_shot()
	
	pellet_shooter.look_at(player.global_position)
	pellet_shooter.rotation_degrees -= 25
	pellet_shooter.shoot_as_shot()
	
	timerfirerate.start()
	firerate_timeout = false
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	if stun != true:
		velocity = direction * Stats.shot_slime_speed * 10 * delta
	elif stun:
		velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	if firerate_timeout:
		attack()
	
	
	move_and_slide()

func take_damage(damage, knockback):
	if knockback > 0:
		stun = true
		stuntimer.start()
		velocity = -velocity * knockback
		
	
	shot_slime_health -= damage
	
	Scores.damage_dealt += damage
	
	if shot_slime_health <= 0:
		Scores.enemys_alive -= 1
		Scores.enemys_killed += 1
		Scores.points += 30
		queue_free()


func _on_area_right_body_entered(_body: Node2D) -> void:
	animation_player.play("eyes_right")

func _on_area_left_body_entered(_body: Node2D) -> void:
	animation_player.play("eyes_left")


func _on_player_restart_game() -> void:
	queue_free()


func _on_timerfirerate_timeout() -> void:
	firerate_timeout = true


func _on_stuntimer_timeout() -> void:
	stun = false
