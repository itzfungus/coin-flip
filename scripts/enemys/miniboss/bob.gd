extends CharacterBody2D

@export var bob_slime_max_health := 18.0

@onready var bob_slime_health := bob_slime_max_health
@onready var healing_paricle: CPUParticles2D = $healing_paricle
@onready var player: CharacterBody2D = $"../player"
@onready var animation_player: AnimationPlayer = $i_animation_player
@onready var movement_player: AnimationPlayer = $movement_player
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var timerfirerate: Timer = $timerfirerate
@onready var stuntimer: Timer = $stuntimer
@onready var base: Sprite2D = $base
@onready var eyes: Sprite2D = $base/eyes
@onready var clutchfirerate: Timer = $clutchfirerate
@onready var clutch_spawner: Marker2D = $clutch_spawner
@onready var clutch_startup: Timer = $clutch_startup
@onready var onhit_particle: CPUParticles2D = $onhit_particle

var clutch_startup_timeout := false
var firerate_timeout := false
var clutch_timeout := false
var stun := false
var follow_player := true
var type := "enemy"

const CLUTCH := preload("res://scenes/enemys/attacks/slimeclutch_enemy.tscn")

func _ready() -> void:
	clutch_spawner.visible = false
	Scores.enemys_alive += 1

func attack() -> void:
	pellet_shooter.look_at(player.global_position)
	pellet_shooter.shoot_as_enemy("bob")
	
	timerfirerate.start()
	firerate_timeout = false
	

func spawn_clutch() -> void:
	if not PlayerProperties.game_paused:
		var new_clutch := CLUTCH.instantiate()
		new_clutch.global_position = clutch_spawner.global_position
		add_child(new_clutch)
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)

	if not PlayerProperties.game_paused:
		if stun != true:
				velocity = direction * Stats.bob_slime_speed * 10 * delta
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	
		if firerate_timeout:
			attack()
	else:
		velocity = Vector2(0,0)
	
	
	move_and_slide()

func _process(_delta: float) -> void:
	if Stats.player_health == 0:
		queue_free()
	
	if velocity < Vector2(0.5, 0.5):
		movement_player.play("idle")
	else :
		movement_player.play("moving")
	
	if bob_slime_health > bob_slime_max_health:
		bob_slime_health = bob_slime_max_health
	
	
	if clutch_startup_timeout:
		spawn_clutch()
		clutch_timeout = false
		clutch_startup_timeout = false
		clutchfirerate.start()
		clutch_spawner.visible = false
		follow_player = true
		
	
	if follow_player:
		clutch_spawner.global_position = player.global_position

func take_damage(damage: float, knockback: float) -> void:
	if not damage <= 0.0:
		onhit_particle.emitting = true
		animation_player.play("hurt")
		
		PlayerProperties.pellet_type = "enemy"
		
		if knockback > 0:
			stun = true
			stuntimer.start()
			velocity = -velocity * knockback
		
		
	
	if bob_slime_health <= 0:
		Scores.enemys_alive -= 1
		Scores.points += 100
		Scores.real_kills += 1
		Scores.enemys_killed += 1
		
		base.visible = false
		onhit_particle.emitting = true
		await get_tree().create_timer(0.25).timeout
		queue_free()
		
		
	elif damage < 0 and bob_slime_health < bob_slime_max_health:
		bob_slime_health -= damage
		healing_paricle.emitting = true
	
	bob_slime_health -= damage
	
	Scores.damage_dealt += damage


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


func _on_clutchfirerate_timeout() -> void:
	clutch_startup.start()
	clutch_spawner.visible = true
	clutch_timeout = true
	follow_player = false
	


func _on_clutch_startup_timeout() -> void:
	clutch_startup_timeout = true


func _on_aoe_hitbox_area_entered(area: Area2D) -> void:
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)
