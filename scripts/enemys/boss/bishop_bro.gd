extends CharacterBody2D
signal ded

@export var enemy_ink_max_health := 35.5

@onready var enemy_ink_health := enemy_ink_max_health
@onready var player: CharacterBody2D = $"../../player"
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
@onready var aoe_hitbox_shape: CollisionShape2D = $aoe_hitbox/hurtbox
@onready var shockwave_cooldown: Timer = $shockwave_cooldown
const SHOCKWAVE = preload("uid://bo1pdm08jpsmx")

@export var is_dark := false 

var firerate_timeout := false
var pellet_timeout := true
var stun := false
var type := "ink"
var direction : Vector2
var can_spawn_shit := false

var shock_reign_reset := false
var boss_name = "bb"
var shock_timeout := false

var if_shock_can_move := true

func _ready() -> void:
	
	if is_dark:
		$base.texture = load("res://assets/enemys/bishop_bros/dark.png")
		$enraged.modulate = Color(1.0, 1.0, 1.0)
		$laser/laser_sprite.texture = load("res://assets/enemys/bishop_bros/laser_dark.png")
		$laser/laser_particle.process_material.color = Color(0.376, 0.353, 0.58)
		onhit_particle.color = Color(0.376, 0.353, 0.58)
	else:
		$shockwave_spawner/shock_spawn_tip.modulate = Color(1.0, 1.0, 1.0)
		onhit_particle.color = Color(1.0, 1.0, 1.0)
	
	config_direction()
	Scores.enemys_alive += 1
	
	await get_tree().create_timer(0.00000001).timeout
	get_parent().connect_to_other(is_dark)

func attack():
	if base.visible:
		trail_spawner.spawn_trail_as_ink()
		
		timerfirerate.start()
		firerate_timeout = false
	


	

func config_direction() -> void:
	direction = global_position.direction_to(player.global_position)
	
	
	if direction.x < 0.0 or direction.x > 0.0:
		if direction.x < 0.0:
			direction.x = -1.0
		else:
			direction.x = 1.0
	
	if direction.y < 0.0 or direction.y > 0.0:
		if direction.y < 0.0:
			direction.y = -1.0
		else:
			direction.y = 1.0
	
	if direction == Vector2(1.0, 1.0):
			$laser.global_rotation_degrees = 45 + 90
			
	elif direction == Vector2(-1.0, 1.0):
			$laser.global_rotation_degrees = 45 + 180
			
	elif direction == Vector2(-1.0, -1.0):
			$laser.global_rotation_degrees = 45 + 270
			
	elif direction == Vector2(-1.0, -1.0):
			$laser.global_rotation_degrees = 45
			
			
	if $enraged.visible:
		$laser.look_at(player.global_position)
		$laser.global_rotation_degrees += 90
		
		
	
	
	if global_position.distance_to(player.global_position) <= 60 and not $laser.visible:
		direction = -direction
	
	
	$directionchange.start()
	
	

func spawn_shock() -> void:
		var new_shock = SHOCKWAVE.instantiate()
		new_shock.despawn_timer = 3.0
		new_shock.global_position = $shockwave_spawner.global_position
		new_shock.collision_layer = $hitbox.collision_layer
		new_shock.collision_mask = $hitbox.collision_mask
		add_child(new_shock)
	

func _physics_process(delta: float) -> void:
	if if_shock_can_move:
		$shockwave_spawner.global_position = player.global_position
	
	if $directionchange.time_left > 0.0:
		velocity = Vector2(0.0, 0.0)
	
	
	if not PlayerProperties.game_paused: 
		if stun != true:# and not player.global_position.distance_to(global_position) < 20:
			velocity = direction * Stats.enemy_ink_speed * 6.5 * delta
			velocity.normalized()
		elif stun:
			velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	
		if firerate_timeout and can_spawn_shit:
			attack()
	else:
		velocity = Vector2(0,0)
	
	move_and_slide()

func _process(_delta: float) -> void:
	$enraged.rotation += 0.01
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
		$enraged.visible = false
		ded.emit()
		Scores.enemys_alive -= 1
		Scores.points += 65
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
	base.flip_h = false

func _on_area_left_body_entered(_body: Node2D) -> void:
	base.flip_h = true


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




func _on_laser_body_entered(body: Node2D) -> void:
	body.take_damage(1.0, 1.5)


func _on_hitbox_body_entered(body: Node2D) -> void:
	body.take_damage(0.5, 1.0)


func _on_laser_timer_timeout() -> void:
	if enemy_ink_health > 0:
		$laser/CollisionShape2D.disabled = false
		$laser.visible = true
		await get_tree().create_timer(1.5).timeout
		$laser.visible = false
		$laser/CollisionShape2D.disabled = true
	

func rage() -> void:
	$enraged.visible = true


func _on_shockwave_cooldown_timeout() -> void:
	if_shock_can_move = false
	await get_tree().create_timer(1.5).timeout
	spawn_shock()


func _on_aoe_hitbox_area_entered(area: Area2D) -> void:
	Stats.coin_status = 0
	take_damage(area.get_parent().damage + Stats.player_base_damage, area.get_parent().knockback + Stats.player_base_knockback)
