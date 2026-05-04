extends CharacterBody2D


@onready var player: CharacterBody2D = $"../player"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var stuntimer: Timer = $stuntimer
@export var enemy_slime_health := 3.0
var stun := false

func _ready() -> void:
	Scores.enemys_alive += 1
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)

	if not PlayerProperties.game_paused:
		if stun != true:
			velocity = direction * Stats.enemy_slime_speed * 10 * delta
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	else:
		velocity = Vector2(0,0)
	
	
	move_and_slide()

func take_damage(damage: float, knockback: float) -> void:
	if knockback != 1.0:
		animation_player.play("hurt")
	
	if knockback > 0:
		stun = true
		stuntimer.start()
		velocity = -velocity * knockback
	
	
	enemy_slime_health -= damage
	
	Scores.damage_dealt += damage
	
	if enemy_slime_health <= 0:
		Scores.enemys_alive -= 1
		Scores.points += 25
		Scores.enemys_killed += 1
		
		queue_free()


func _on_area_right_body_entered(_body: Node2D) -> void:
	animation_player.play("eyes_right")

func _on_area_left_body_entered(_body: Node2D) -> void:
	animation_player.play("eyes_left")


func _on_player_restart_game() -> void:
	queue_free()


func _on_stuntimer_timeout() -> void:
	stun = false
