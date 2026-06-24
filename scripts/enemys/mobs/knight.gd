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
var direction : Vector2
var can_spawn_shit := false

func _ready() -> void:
	
	if randi_range(1, 5) == 1:
		$base.texture = load("res://assets/enemys/knight/dark.png")
		onhit_particle.color = Color(0.376, 0.353, 0.58)
	else:
		onhit_particle.color = Color(1.0, 1.0, 1.0)
	
	config_direction()
	Scores.enemys_alive += 1
	

func attack():
	if base.visible:
		trail_spawner.spawn_trail_as_ink()
		
		timerfirerate.start()
		firerate_timeout = false
	


func find_nearest_tile(a, b):
	
	
	return a.distance_to(player.global_position) < b.distance_to(player.global_position) 
	

func config_direction() -> void:
	direction = global_position.direction_to(player.global_position)
	
	var move_direction : Array
	
	move_direction.push_front(global_position + Vector2(41.0, 81.0))
	move_direction.push_front(global_position + Vector2(-41.0, 81.0))
	move_direction.push_front(global_position + Vector2(41.0, -81.0))
	
	move_direction.push_front(global_position + Vector2(81.0, 41.0))
	move_direction.push_front(global_position + Vector2(-81.0, 41.0))
	move_direction.push_front(global_position + Vector2(81.0, -41.0))
	
	move_direction.sort_custom(find_nearest_tile)
	
	direction = global_position.direction_to(move_direction.front())
	
	$directionchange.start(2.0)
	
	


func _physics_process(delta: float) -> void:
	
	if $directionchange.time_left > 0.0:
		velocity = Vector2(0.0, 0.0)
	
	
	if not PlayerProperties.game_paused: 
		if stun != true:# and not player.global_position.distance_to(global_position) < 20:
			velocity = direction * Stats.enemy_ink_speed * 15 * delta
			velocity.normalized()
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	
		if firerate_timeout and can_spawn_shit:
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

func _on_area_left_body_entered(_body: Node2D) -> void:
	base.flip_h = false


func _on_player_restart_game() -> void:
	queue_free()


func _on_timerfirerate_timeout() -> void:
	firerate_timeout = true


func _on_stuntimer_timeout() -> void:
	stun = false


func _on_pellet_firerate_timeout() -> void:
	pellet_timeout = true


func _on_ink_trail_scannner_area_entered(_area: Area2D) -> void:
	can_spawn_shit = true
	await get_tree().create_timer(5.0).timeout
	can_spawn_shit = false
	

func _on_directionchange_timeout() -> void:
	config_direction()


func _on_hitbox_body_entered(body: Node2D) -> void:
	body.take_damage(0.5, 1.0)


func _on_aoe_hitbox_area_entered(area: Area2D) -> void:
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)
