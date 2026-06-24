extends CharacterBody2D

@export var enemy_ink_max_health := 3.0

@onready var enemy_ink_health := enemy_ink_max_health
@onready var player: CharacterBody2D = $"../player"
@onready var animation_player: AnimationPlayer = $i_animation_player
@onready var timerfirerate: Timer = $timerfirerate
@onready var trail_spawner: Marker2D = $trail_spawner
@onready var stuntimer: Timer = $stuntimer
@onready var eyes: Sprite2D = $base/eyes
@onready var base: Sprite2D = $base
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var pellet_firerate: Timer = $pellet_firerate
@onready var movement_player: AnimationPlayer = $movement_player
@onready var onhit_particle: CPUParticles2D = $onhit_particle
@onready var healing_paricle: CPUParticles2D = $healing_paricle
@onready var hurtbox: CollisionShape2D = $hurtbox
@onready var aoe_hitbox_shape: CollisionShape2D = $aoe_hitbox/aoe_hitbox_shape

var firerate_timeout := false
var pellet_timeout := true
var stun := false
var type := "ink"


func _ready() -> void:
	Scores.enemys_alive += 1

func attack():
	if base.visible:
		trail_spawner.spawn_trail_as_ink()
		
		timerfirerate.start()
		firerate_timeout = false
	

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position + Vector2(randf_range(-0.5, 0.5), randf_range(-0.5, 0.5)))
	
	if not PlayerProperties.game_paused: 
		if stun != true and not player.global_position.distance_to(global_position) < 50:
			velocity = direction * Stats.enemy_ink_speed * 10 * delta
			if randi_range(0, 500) == 1 or direction.y == -1 or direction.y == 1:
				velocity *= 2
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	
		if firerate_timeout:
			attack()
	else:
		velocity = Vector2(0,0)
	
	move_and_slide()

func _process(_delta: float) -> void:
	if not base.visible:
		aoe_hitbox_shape.disabled = true
		hurtbox.disabled = true
	
	if velocity < Vector2(0.5, 0.5):
		movement_player.play("idle")
	else :
		movement_player.play("moving")
		
	if enemy_ink_health > enemy_ink_max_health:
		enemy_ink_health = enemy_ink_max_health
	
	if PlayerProperties.any_voucher_is("dopplegambler"):
		if Stats.coin_status < 0:
			if PlayerProperties.pellet_type == "ink":
				if pellet_timeout:
					pellet_shooter.look_at(player.global_position)
					pellet_shooter.shoot_as_enemy("ink")
					pellet_timeout = false
					pellet_firerate.start()
					

func take_damage(damage, knockback):
	if not damage <= 0.0:
		onhit_particle.emitting = true
		animation_player.play("hurt")
		
		PlayerProperties.pellet_type = "enemy"
		
		if knockback > 0:
			stun = true
			stuntimer.start()
			velocity = -velocity * knockback
		
		
		
	
	
	if enemy_ink_health <= 0:
		Scores.enemys_alive -= 1
		Scores.points += 35
		Scores.enemys_killed += 1
		Scores.real_kills += 1
		base.visible = false
		onhit_particle.emitting = true
		await get_tree().create_timer(3.0).timeout
		queue_free()
	
	elif damage < 0 and enemy_ink_health < enemy_ink_max_health:
		enemy_ink_health -= damage
		healing_paricle.emitting = true
	Scores.damage_dealt += damage
	
	enemy_ink_health -= damage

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


func _on_pellet_firerate_timeout() -> void:
	pellet_timeout = true


func _on_aoe_hitbox_area_entered(area: Area2D) -> void:
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)
