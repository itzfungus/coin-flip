extends CharacterBody2D


@onready var player: CharacterBody2D = $"../player"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var enemy_ink_health := 3.0
@onready var timerfirerate: Timer = $timerfirerate
@onready var trail_spawner: Marker2D = $trail_spawner
@onready var stuntimer: Timer = $stuntimer
@onready var eyes: Sprite2D = $base/eyes
@onready var base: Sprite2D = $base
var firerate_timeout := false
var stun := false

func _ready() -> void:
	Scores.enemys_alive += 1

func attack():
	trail_spawner.spawn_trail_as_ink()
	
	timerfirerate.start()
	firerate_timeout = false
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	if not PlayerProperties.game_paused:
		if stun != true:
			velocity = direction * Stats.enemy_ink_speed * 10 * delta
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	
		if firerate_timeout:
			attack()
	else:
		velocity = Vector2(0,0)
	
	move_and_slide()

func take_damage(damage, knockback):
	if not damage <= 0.0:
		animation_player.play("hurt")
	
	if knockback > 0:
		stun = true
		stuntimer.start()
		velocity = -velocity * knockback
	
	Scores.damage_dealt += damage
	
	enemy_ink_health -= damage
	
	
	if enemy_ink_health <= 0:
		Scores.enemys_alive -= 1
		Scores.points += 35
		Scores.enemys_killed += 1
		Scores.real_kills += 1
		queue_free()


func _on_area_right_body_entered(_body: Node2D) -> void:
	base.flip_h = true
	eyes.position.x = 7.0
	eyes.rotation_degrees = 1.5

func _on_area_left_body_entered(_body: Node2D) -> void:
	base.flip_h = false
	eyes.position.x = -7.0
	eyes.rotation_degrees = -1.5


func _on_player_restart_game() -> void:
	queue_free()


func _on_timerfirerate_timeout() -> void:
	firerate_timeout = true


func _on_stuntimer_timeout() -> void:
	stun = false


func _on_pellet_hurtbox_area_entered(area: Area2D) -> void:
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)
