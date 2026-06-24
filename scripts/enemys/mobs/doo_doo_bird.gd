extends CharacterBody2D

@export var enemy_slime_max_health := 3.0

@onready var enemy_slime_health := enemy_slime_max_health
@onready var player: CharacterBody2D = $"../player"
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var stuntimer: Timer = $stuntimer
@onready var healing_paricle: CPUParticles2D = $healing_paricle
@onready var eyes: Sprite2D = $base/eyes
@onready var i_animation_player: AnimationPlayer = $i_animation_player
@onready var movement_player: AnimationPlayer = $movement_player
@onready var onhit_particle: CPUParticles2D = $onhit_particle
@onready var healer_spawner: Marker2D = $healer_spawner
@onready var base: Sprite2D = $base
@onready var pellet_firerate: Timer = $pellet_firerate

var pellet_timeout := true
var stun := false
var type := "doodoo"

const healer_effect := preload("res://scenes/enemys/attacks/doodoo_healer_area.tscn")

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

func _process(_delta: float) -> void:
	if velocity < Vector2(0.5, 0.5):
		movement_player.play("idle")
	else :
		movement_player.play("moving")
	
	if enemy_slime_health > enemy_slime_max_health:
		enemy_slime_health = enemy_slime_max_health
	
	
	if PlayerProperties.any_voucher_is("dopplegambler"):
		if Stats.coin_status < 0:
			if PlayerProperties.pellet_type == "doodoo":
				if pellet_timeout:
					pellet_shooter.look_at(player.global_position)
					pellet_shooter.shoot_as_enemy("doodoo")
					pellet_timeout = false
					pellet_firerate.start()
	

func take_damage(damage: float, knockback: float) -> void:
	if not damage <= 0.0:
		onhit_particle.emitting = true
		i_animation_player.play("hurt")
		
		PlayerProperties.pellet_type = "enemy"
		
		if knockback > 0:
			stun = true
			stuntimer.start()
			velocity = -velocity * knockback
		
		
	
	if enemy_slime_health <= 0:
		Scores.enemys_alive -= 1
		Scores.points += 25
		Scores.real_kills += 1
		Scores.enemys_killed += 1
		
		base.visible = false
		await get_tree().create_timer(0.25).timeout
		queue_free()
		
	elif damage < 0 and enemy_slime_health < enemy_slime_max_health:
		enemy_slime_health -= damage
		healing_paricle.emitting = true
	
	enemy_slime_health -= damage
	
	Scores.damage_dealt += damage


func _on_area_right_body_entered(_body: Node2D) -> void:
	eyes.position.x = -7.0
	eyes.rotation_degrees = -1.5
	base.flip_h = true
	

func _on_area_left_body_entered(_body: Node2D) -> void:
	eyes.position.x = 7.0
	eyes.rotation_degrees = 1.5
	base.flip_h = false


func _on_player_restart_game() -> void:
	queue_free()


func _on_stuntimer_timeout() -> void:
	stun = false


func _on_healer_timer_timeout() -> void:
	var new_healer := healer_effect.instantiate()
	new_healer.global_position = healer_spawner.global_position
	add_child(new_healer)
	


func _on_pellet_firerate_timeout() -> void:
	pellet_timeout = true
	

func _on_aoe_hitbox_area_entered(area: Area2D) -> void:
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)
