extends CharacterBody2D

signal health_depleted
signal restart_game
signal coin_updated

@onready var enemy_scanner: Area2D = $enemy_scanner
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var hurtbox: Area2D = $hurtbox
@onready var eye_animation_player: AnimationPlayer = $eye_animation_player
@onready var i_animation_player: AnimationPlayer = $i_animation_player
@onready var movement_player: AnimationPlayer = $movement_player
@onready var healing_paricle: CPUParticles2D = $healing_paricle
@onready var pellet_firerate: Timer = $pellet_firerate
@onready var shockwave_cooldown: Timer = $shockwave_cooldown
@onready var slimeclutch_cooldown: Timer = $slimeclutch_cooldown
@onready var shadow: Sprite2D = $shadow
@onready var shockwave_startup: Timer = $shockwave_startup
@onready var stuntimer: Timer = $stuntimer
@onready var i_timer: Timer = $i_timer
@onready var greatsword_animationplayer: AnimationPlayer = $greatsword/greatsword_animationplayer
@onready var greatsword_cooldown: Timer = $greatsword_cooldown
@onready var greatsword: Area2D = $greatsword/Area2D
@onready var greatsword_marker: Marker2D = $greatsword
@onready var trail_cooldown: Timer = $trail_cooldown
@onready var base_sprite: Sprite2D = $base
@onready var bazooka_launcher: Sprite2D = $bazooka_launcher
@onready var i_coin_timer: Timer = $i_coin_timer
@onready var eyes: Sprite2D = $base/eyes
@onready var onhit_particle: CPUParticles2D = $onhit_particle
@onready var collision_box: CollisionShape2D = $collision_box
@onready var bubblemaker: Sprite2D = $bubblemaker



var i_coin_timer_timeout := true
var greatsword_timeout := true
var looking_left : bool
var i_timeout := true
var on_floor := true
var stun := false
var direction : Vector2
var pellet_firerate_timeout := true
var slimeclutch_timeout := true
var shock_timeout := true
var shockstartup_timeout : bool
var trail_timeout := true

var current_primary_weapon_instance : Node 
var current_secondary_weapon_instance : Node

var heavy_is_primary := true

@onready var last_attack_dir := PlayerProperties.attack_dir

func shoot_pellet():
	if PlayerProperties.pellet_type == "enemy":
		pellet_shooter.shoot_as_player()
	elif PlayerProperties.pellet_type == "dizzy":
		if randf() < 0.5:
			pellet_shooter.rotation_degrees += 20
		else:
			pellet_shooter.rotation_degrees -= 20
		pellet_shooter.shoot_as_player()
	elif PlayerProperties.pellet_type == "shot":
		pellet_shooter.shoot_as_player()
	
		pellet_shooter.rotation_degrees += 25
		pellet_shooter.shoot_as_player()
	
		pellet_shooter.rotation_degrees -= 50
		pellet_shooter.shoot_as_player()
	elif PlayerProperties.pellet_type == "sunny":
		pellet_shooter.rotation_degrees += randi_range(15, 45)
		pellet_shooter.shoot_as_player()
	else:
		pellet_shooter.shoot_as_player()
	
	pellet_firerate.start(0.4)
	pellet_firerate_timeout = false

func switch_to(slot: String):
	var slot_weapon_name : String = PlayerProperties.attack_dir[slot]
	
	set_weapon(slot, slot_weapon_name)
	
	if slot == "primary":
		if current_secondary_weapon_instance:
			current_secondary_weapon_instance.queue_free()
			current_secondary_weapon_instance = null
	elif slot == "secondary" and not name == "clutch":
		if current_primary_weapon_instance:
			current_primary_weapon_instance.queue_free()
			current_primary_weapon_instance = null
		
	

func set_weapon(slot: String, weapon_name: String):
	var weapon_path : String = PlayerProperties.weapon_scene_path[weapon_name]
	if weapon_path == "":
		return
	
	if slot == "primary":
		if current_primary_weapon_instance:
			current_primary_weapon_instance.queue_free()
			current_primary_weapon_instance = null
	elif slot == "secondary" and not name == "clutch":
		if current_secondary_weapon_instance:
			current_secondary_weapon_instance.queue_free()
			current_secondary_weapon_instance = null
	
	var weapon_scene := load(weapon_path) 
	if slot == "primary":
		current_primary_weapon_instance = weapon_scene.instantiate()
		if weapon_name == "pellet":
			current_primary_weapon_instance.position = Vector2(1, -7.0)
		elif weapon_name == "greatsword":
			current_primary_weapon_instance.z_index -= 1
			current_primary_weapon_instance.scale = Vector2(2.0, 2.0)
		elif weapon_name == "bazooka":
			current_primary_weapon_instance.global_position = Vector2(1, -10.0)
		
		add_child(current_primary_weapon_instance)
	elif slot == "secondary" and not name == "clutch":
		current_secondary_weapon_instance = weapon_scene.instantiate()
		add_child(current_secondary_weapon_instance)
		if weapon_name == "bubble":
			current_secondary_weapon_instance.z_index -= 2
			current_secondary_weapon_instance.position.x = 0.0
			
	
	if weapon_name == "pellet":
		pellet_shooter = $pellet_shooter
	elif weapon_name == "greatsword":
		greatsword_animationplayer = $greatsword/greatsword_animationplayer
		greatsword_cooldown = $greatsword_cooldown
		greatsword = $greatsword/Area2D
		greatsword_marker = $greatsword
	elif weapon_name == "bazooka":
		bazooka_launcher = $bazooka_launcher
	elif weapon_name == "bubble":
		bubblemaker = $bubblemaker
	

func hp_regen() -> void:
	if randi_range(1, 10) == 1:
		if Stats.player_health != Stats.player_max_health:
			healing_paricle.emitting = true
			Stats.player_health += 0.5
	

func _ready() -> void:
	
	#"pellet"
	#"bazooka"
	#"trail"
	
	PlayerProperties.attack_dir = {
	"primary": "bazooka",
	"secondary": "",
	"mobility": ""
	}
	
	set_weapon("primary", "bazooka")
	

func take_damage(damage: float, knockback: float) -> void:
	if i_timeout or i_coin_timer_timeout and damage > 0:
		i_animation_player.play("hurt")
		onhit_particle.emitting = true
		
		if knockback > 0:
			stun = true
			stuntimer.start()
			velocity = -velocity * knockback
		
		if damage > 0:
			Stats.player_health -= damage
		
		if Stats.player_health <= 0:
			health_depleted.emit()
		
		i_timeout = false
		i_coin_timer_timeout = false
		i_timer.start()
	
	elif damage < 0 and Stats.player_health < Stats.player_max_health:
		Stats.player_health -= damage
		healing_paricle.emitting = true
	


func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("action_switch"):
		if PlayerProperties.heavy_weapon_dir[PlayerProperties.attack_dir["primary"]] and PlayerProperties.heavy_weapon_dir[PlayerProperties.attack_dir["secondary"]]:
			if heavy_is_primary:
				switch_to("secondary")
				heavy_is_primary = false
			else:
				switch_to("primary")
				heavy_is_primary = true
	if Input.is_action_pressed("action_one") and not Stats.player_health <= 0 and on_floor and not PlayerProperties.game_paused:
		if PlayerProperties.attack_dir["primary"] == "pellet":
			if pellet_firerate_timeout:
				if PlayerProperties.pellet_type != "shot":
					pellet_shooter.look_at(get_global_mouse_position())
				shoot_pellet()
				if PlayerProperties.any_voucher_is("likelyhood"):
					if Stats.coin_status > 0:
						pellet_shooter.global_rotation_degrees += 180
						shoot_pellet()
		elif PlayerProperties.attack_dir["primary"] == "greatsword":
			if Input.is_action_just_pressed("action_one"):
				if greatsword_timeout:
					greatsword.attack()
		elif PlayerProperties.attack_dir["primary"] == "bazooka":
			if pellet_firerate_timeout:
				if heavy_is_primary:
					if bazooka_launcher:
						bazooka_launcher.attack()
						pellet_firerate.start(0.8)
						pellet_firerate_timeout = false
			
	if Input.is_action_just_pressed("action_two") and not Stats.player_health <= 0 and not PlayerProperties.game_paused:
		if PlayerProperties.attack_dir["secondary"] == "clutch":
			if slimeclutch_timeout:
				spawn_slime_clutch()
		
	
	if Input.is_action_pressed("action_three") and not Stats.player_health <= 0 and not PlayerProperties.game_paused:
		if PlayerProperties.attack_dir["mobility"] == "shock":
			if Input.is_action_just_pressed("action_three"):
				if on_floor:
					if shock_timeout:
						on_floor = false
						spawn_shockwave()
		if PlayerProperties.attack_dir["mobility"] == "trail":
			if not Stats.player_trail_duration <= Stats.player_trail_duration_cost:
				if trail_timeout:
					
					spawn_trail()
					collision_box.disabled = true
					
					base_sprite.visible = false
					
					if PlayerProperties.attack_dir["primary"] == "greatsword":
						greatsword.visible = false
			else:
				base_sprite.visible = true
				collision_box.disabled = false
				if PlayerProperties.attack_dir["primary"] == "greatsword":
					greatsword.visible = true
					
	elif PlayerProperties.attack_dir["mobility"] == "trail":
		base_sprite.visible = true
		
		if PlayerProperties.attack_dir["primary"] == "greatsword":
			greatsword.visible = true
	
	if Input.is_action_just_pressed("action_restart") and Stats.player_health <= 0:
		emit_signal("restart_game")
	
	if Input.is_action_just_released("action_pause") and not Stats.player_health <= 0:
		if not PlayerProperties.game_paused:
			PlayerProperties.game_paused = true
		elif PlayerProperties.game_paused:
			PlayerProperties.game_paused = false
		
	if Input.is_action_just_pressed("action_coin") and not Stats.player_health <= 0 and not PlayerProperties.game_paused:
		coin_updated.emit()
		i_coin_timer_timeout = false
		i_coin_timer.start()
		Stats.ui_coin_speed = 2
		update_coin()
	
	if Input.is_action_pressed("action_slowed"):
		Stats.player_speed = 400
	else:
		Stats.player_speed = Stats.base_player_speed
	
	


func update_coin() -> void:
	var random = randi_range(0, 100)
	
	if random > Stats.coin_chance_buff:
		if not Stats.coin_status >= 1:
			Stats.coin_status = 0
		
		Scores.coin_flips += 1
		Stats.coin_status += 1
	elif random < Stats.coin_chance_buff:
		if not Stats.coin_status <= -1:
			Stats.coin_status = 0
		
		Scores.coin_flips += 1
		Stats.coin_status -= 1
	


func floor_check(BoolValue: bool) -> void:
	if BoolValue:
		shadow.visible = false
		collision_layer = 9
		collision_mask = 9
	elif not BoolValue:
		shadow.visible = true
		collision_layer = 0
		collision_mask = 0

func spawn_slime_clutch() -> void:
	const CLUTCH = preload("res://scenes/player stuff/attacks/slimeclutch_player.tscn")
	var new_clutch = CLUTCH.instantiate()
	new_clutch.global_position = get_global_mouse_position()
	add_child(new_clutch)
	slimeclutch_timeout = false
	slimeclutch_cooldown.start()


func spawn_shockwave() -> void:
		
	direction = global_position.direction_to(get_global_mouse_position()) 
		
	shockwave_startup.start()
		


func spawn_trail() -> void:
	if trail_timeout:
		var trail := preload("res://scenes/player stuff/attacks/trail_player.tscn")
		var NEW_TRAIL := trail.instantiate()
		NEW_TRAIL.global_position = global_position
		add_child(NEW_TRAIL)
		Stats.player_trail_duration -= Stats.player_trail_duration_cost
		trail_timeout = false
		trail_cooldown.start()
	


func _physics_process(delta: float) -> void:
	if not Stats.player_health <= 0 or not PlayerProperties.game_paused and on_floor:
		direction = Vector2(
			Input.get_action_strength("move_right") - Input.get_action_strength("move_left"), 
			Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
			)
	
	if on_floor and not stun and not PlayerProperties.game_paused:
		velocity = direction.normalized() * Stats.player_speed * 10 * delta
	elif not on_floor and not PlayerProperties.game_paused:
		velocity = direction.normalized() * Stats.player_shockwave_attackspeed * 10 * delta
	elif on_floor and stun and not PlayerProperties.game_paused:
		velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	if PlayerProperties.game_paused:
		velocity = Vector2(0,0)
	
	if not Stats.player_health <= 0:
		move_and_slide()


func _process(_delta: float) -> void:
	base_sprite.global_rotation_degrees = 0
	
	if velocity < Vector2(0.5, 0.5):
		movement_player.play("idle")
	else :
		movement_player.play("moving")
	
	if PlayerProperties.attack_dir["primary"] == "greatsword":
		if not PlayerProperties.game_paused:
			greatsword_marker.look_at(get_global_mouse_position())
			greatsword_marker.global_rotation_degrees += 33.3
	elif PlayerProperties.attack_dir["primary"] == "bazooka":
		if bazooka_launcher:
			bazooka_launcher.look_at(get_global_mouse_position())
			bazooka_launcher.scale = Vector2(1, 1)
	
	if PlayerProperties.any_voucher_is("dopplegambler"):
		if Stats.coin_status > 0:
			if enemy_scanner.get_overlapping_bodies().size() > 0:
				PlayerProperties.pellet_type = enemy_scanner.get_overlapping_bodies().front().type
				
	
	if Scores.enemys_killed != 0:
		Scores.enemys_killed -= 1
		hp_regen()
	
	if PlayerProperties.attack_dir["mobility"] == "trail":
		Stats.player_trail_duration += 0.2
	
	floor_check(on_floor)
	


func _on_slimeclutch_cooldown_timeout() -> void:
	slimeclutch_timeout = true


func _on_pellet_firerate_timeout() -> void:
	pellet_firerate_timeout = true


func _on_area_left_mouse_entered() -> void:
	eyes.position.x = 7.0
	eyes.rotation_degrees = 1.5
	looking_left = false



func _on_area_left_mouse_exited() -> void:
	eyes.position.x = -7.0
	eyes.rotation_degrees = -1.5
	looking_left = true
	


func _on_shockwave_cooldown_timeout() -> void:
	shock_timeout = true


func _on_shockwave_startup_timeout() -> void:
	if not on_floor:
		i_timeout = false
		i_timer.start()
		
		stun = true
		stuntimer.start(0.7)
		
		const SHOCKWAVE = preload("res://scenes/player stuff/attacks/shockwave_player.tscn")
		var new_shock = SHOCKWAVE.instantiate()
		var new_shock_position := Vector2(global_position.x, global_position.y + 7.0)
		new_shock.global_position = new_shock_position
		add_child(new_shock)
		shock_timeout = false
		shockwave_cooldown.start()
		on_floor = true


func _on_stuntimer_timeout() -> void:
	stun = false


func _on_i_timer_timeout() -> void:
	i_timeout = true


func _on_greatsword_cooldown_timeout() -> void:
	greatsword_timeout = true


func _on_trail_cooldown_timeout() -> void:
	trail_timeout = true


func _on_i_coin_timer_timeout() -> void:
	Stats.ui_coin_speed = 1
	i_coin_timer_timeout = true
