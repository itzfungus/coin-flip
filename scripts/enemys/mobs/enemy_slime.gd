extends CharacterBody2D

@export var enemy_slime_max_health := 3.0

@onready var enemy_slime_health := enemy_slime_max_health
@onready var player: CharacterBody2D = $"../player"
@onready var animation_player: AnimationPlayer = $i_animation_player
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var timerfirerate: Timer = $timerfirerate
@onready var stuntimer: Timer = $stuntimer
@onready var base: Sprite2D = $base
@onready var eyes: Sprite2D = $base/eyes
@onready var movement_player: AnimationPlayer = $movement_player
@onready var onhit_particle: CPUParticles2D = $onhit_particle
@onready var healing_paricle: CPUParticles2D = $healing_paricle

var firerate_timeout := false
var stun := false
var type := "enemy"

func sprite_change() -> void:
	if type == "enemy":
		base.texture = load("res://assets/enemys/slime/base.png")
		eyes.texture = load("res://assets/enemys/slime/eyes.png")
	elif type == "dizzy":
		base.texture = load("res://assets/enemys/dizzy_slime/base.png")
		eyes.texture = load("res://assets/enemys/dizzy_slime/eyes.png")
	elif type == "shot":
		base.texture = load("res://assets/enemys/shot_slime/base.png")
		eyes.texture = load("res://assets/enemys/shot_slime/eyes.png")
	elif type == "sunny":
		base.texture = load("res://assets/enemys/sunny_slime/base.png")
		eyes.texture = load("res://assets/enemys/sunny_slime/eyes.png")

func _ready() -> void:
	sprite_change()
	Scores.enemys_alive += 1

func _process(delta: float) -> void:
	if velocity < Vector2(0.5, 0.5):
		movement_player.play("idle")
	else :
		movement_player.play("moving")

func attack() -> void:
	if type == "enemy":
		pellet_shooter.look_at(player.global_position)
		pellet_shooter.shoot_as_enemy("enemy")
		if PlayerProperties.voucher_dir[1] == "likelyhood" or PlayerProperties.voucher_dir[2] == "likelyhood" or PlayerProperties.voucher_dir[3] == "likelyhood":
			if Stats.coin_status <= -1:
				pellet_shooter.global_rotation_degrees += 180
				pellet_shooter.shoot_as_enemy("enemy")
	elif type == "dizzy":
		if PlayerProperties.pellet_type == "dizzy":
			if Stats.coin_status < 0:
				if PlayerProperties.voucher_dir[1] == "dopplegambler" or PlayerProperties.voucher_dir[2] == "dopplegambler" or PlayerProperties.voucher_dir[3] == "dopplegambler":
					pellet_shooter.look_at(player.global_position)
					pellet_shooter.shoot_as_enemy("dizzy")
					
		else:
			if randf() < 0.5:
				pellet_shooter.look_at(player.global_position)
				pellet_shooter.rotation_degrees += 20
			else:
				pellet_shooter.look_at(player.global_position)
				pellet_shooter.rotation_degrees -= 20
			pellet_shooter.shoot_as_enemy("dizzy")
	elif type == "sunny":
		if PlayerProperties.pellet_type == "sunny":
			if Stats.coin_status < 0:
				if PlayerProperties.voucher_dir[1] == "dopplegambler" or PlayerProperties.voucher_dir[2] == "dopplegambler" or PlayerProperties.voucher_dir[3] == "dopplegambler":
					pellet_shooter.look_at(player.global_position)
					pellet_shooter.shoot_as_enemy("sunny")
		else:
			pellet_shooter.rotation_degrees += randi_range(15, 45)
			
			pellet_shooter.shoot_as_enemy("sunny")
	elif type == "shot":
		if PlayerProperties.pellet_type == "shot":
			if PlayerProperties.voucher_dir[1] == "dopplegambler" or PlayerProperties.voucher_dir[2] == "dopplegambler" or PlayerProperties.voucher_dir[3] == "dopplegambler":
				if Stats.coin_status < 0:
					pellet_shooter.look_at(player.global_position)
					pellet_shooter.shoot_as_enemy("shot")
		else:
			pellet_shooter.look_at(player.global_position)
			pellet_shooter.shoot_as_enemy("shot")
	
			pellet_shooter.look_at(player.global_position)
			pellet_shooter.rotation_degrees += 25
			pellet_shooter.shoot_as_enemy("shot")
	
			pellet_shooter.look_at(player.global_position)
			pellet_shooter.rotation_degrees -= 25
			pellet_shooter.shoot_as_enemy("shot")
	
	
	timerfirerate.start()
	firerate_timeout = false
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)

	if not PlayerProperties.game_paused:
		if stun != true:
			if type == "enemy":
				velocity = direction * Stats.enemy_slime_speed * 10 * delta
			elif type == "dizzy":
				velocity = direction * Stats.enemy_dizzy_speed * 10 * delta
			elif type == "shot":
				velocity = direction * Stats.shot_slime_speed * 10 * delta
			elif type == "sunny":
				velocity = direction * Stats.sunny_slime_speed * 10 * delta
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	
		if firerate_timeout:
			attack()
	else:
		velocity = Vector2(0,0)
	
	
	move_and_slide()

func take_damage(damage: float, knockback: float) -> void:
	if damage > 0.0:
		if type == "enemy":
			onhit_particle.color = Color(0.76, 0.35, 0.35)
		elif type == "dizzy":
			onhit_particle.color = Color(0.555, 0.391, 0.62)
		elif type == "shot":
			onhit_particle.color = Color(0.89, 0.618, 0.436)
		elif type == "sunny":
			onhit_particle.color = Color(0.78, 0.765, 0.475)
		
		onhit_particle.emitting = true
		animation_player.play("hurt")
	
	PlayerProperties.pellet_type = "enemy"
	
	if knockback > 0:
		stun = true
		stuntimer.start()
		velocity = -velocity * knockback
	
	
	if damage > 0:
		enemy_slime_health -= damage
	
	Scores.damage_dealt += damage
	
	if enemy_slime_health <= 0:
		Scores.enemys_alive -= 1
		Scores.points += 25
		Scores.real_kills += 1
		Scores.enemys_killed += 1
		
		queue_free()
		
	elif damage < 0 and enemy_slime_health < enemy_slime_max_health:
		enemy_slime_health -= damage
		healing_paricle.emitting = true


func _on_area_right_body_entered(_body: Node2D) -> void:
	eyes.position.x = 7.0
	eyes.rotation_degrees = 1.5

func _on_area_left_body_entered(_body: Node2D) -> void:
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
