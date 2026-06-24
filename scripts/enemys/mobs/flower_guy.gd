extends CharacterBody2D

@export var enemy_slime_max_health := 3.0
@export var type := "flower_guy"
@onready var directionchange: Timer = $directionchange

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

var can_move := false
var firerate_timeout := false
var stun := false


func _ready() -> void:
	Scores.enemys_alive += 1

func _process(_delta: float) -> void:
	if enemy_slime_health > enemy_slime_max_health:
		enemy_slime_health = enemy_slime_max_health
	

func attack() -> void:
	pellet_shooter.look_at(player.global_position)
	pellet_shooter.shoot_as_enemy("enemy")
	
	for i in 10:
			pellet_shooter.rotation_degrees += 36
			pellet_shooter.shoot_as_enemy("enemy")
		
	
	timerfirerate.start()
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)

	if not PlayerProperties.game_paused and can_move:
		if stun != true: 
			if player.global_position.distance_to(global_position) > 35:
				if type == "enemy" or true:
					velocity = direction * Stats.enemy_slime_speed * 50 * delta
				elif type == "dizzy":
					velocity = direction * Stats.enemy_dizzy_speed * 10 * delta
				elif type == "shot":
					velocity = direction * Stats.shot_slime_speed * 10 * delta
				elif type == "sunny":
					velocity = direction * Stats.sunny_slime_speed * 10 * delta
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	else:
		velocity = Vector2(0,0)
	
	
	move_and_slide()

func take_damage(damage: float, knockback: float) -> void:
	if not damage <= 0.0:
		print("took damage!")
		onhit_particle.emitting = true
		animation_player.play("hurt")
		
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
		onhit_particle.emitting = true
		await get_tree().create_timer(0.25).timeout
		queue_free()
		
	elif damage < 0 and enemy_slime_health < enemy_slime_max_health:
		print("healed!")
		enemy_slime_health -= damage
		healing_paricle.emitting = true
	enemy_slime_health -= damage
	
	Scores.damage_dealt += damage
	
	if damage == 0:
		print("didn't take any damage!")
	

func _on_area_right_body_entered(_body: Node2D) -> void:
	base.flip_h = true

func _on_area_left_body_entered(_body: Node2D) -> void:
	base.flip_h = false


func _on_player_restart_game() -> void:
	queue_free()


func _on_timerfirerate_timeout() -> void:
	if not can_move and not PlayerProperties.game_paused:
		attack()


func _on_stuntimer_timeout() -> void:
	stun = false


func _on_aoe_hitbox_area_entered(area: Area2D) -> void:
	#MAKE THIS NIGGER TAKE AOE DAMAGE!!!!1!!!!1!1!!!
	print("aoe attack detected!")
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)

func _on_directionchange_timeout() -> void:
	movement_player.play("move_hide")
	await movement_player.animation_finished
	can_move = true
	await get_tree().create_timer(2.5).timeout
	can_move = false
	movement_player.play("move_show")
	directionchange.start()
	
	
