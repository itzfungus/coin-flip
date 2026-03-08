extends CharacterBody2D

signal  health_depleted
signal restart_game

@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var hurtbox: Area2D = $hurtbox
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: RichTextLabel = $HP_bar/Label
@onready var coin_indicator: RichTextLabel = $"Coin indicator"
@onready var pellet_firerate: Timer = $pellet_firerate
@onready var shockwave_spawner: Marker2D = $shockwave_spawner
@onready var clutch_spawner: Marker2D = $clutch_spawner
@onready var shockwave_cooldown: Timer = $shockwave_cooldown
@onready var slimeclutch_cooldown: Timer = $slimeclutch_cooldown
@onready var shadow: Sprite2D = $shadow
@onready var shockwave_startup: Timer = $shockwave_startup
@onready var stuntimer: Timer = $stuntimer

var on_floor := true
var direction : Vector2
var pellet_firerate_timeout : bool
var slimeclutch_timeout : bool
var shock_timeout : bool
var shockstartup_timeout : bool
var stun := false


func _ready() -> void:
	print(str(collision_layer))
	print(str(collision_mask))

func take_damage(damage, knockback):
	if knockback > 0:
		stun = true
		stuntimer.start()
		velocity = -velocity * knockback
	
	Stats.player_health -= damage
	
	


func action_check():
	if Input.is_action_just_pressed("action_one") and not Stats.player_health <= 0 and pellet_firerate_timeout == true and on_floor:
		pellet_shooter.shoot_as_player()
		pellet_firerate.start()
		pellet_firerate_timeout = false
	
	if Input.is_action_just_pressed("action_two") and not Stats.player_health <= 0 and on_floor:
		spawn_slime_clutch()
		
	
	if Input.is_action_just_pressed("action_three") and not Stats.player_health <= 0:
		if on_floor:
			if shock_timeout:
				on_floor = false
				spawn_shockwave()
	
	if Input.is_action_pressed("action_restart") and Stats.player_health <= 0 and on_floor:
		emit_signal("restart_game")
	


func update_health_bar():
	label.text = str(Stats.player_health) + "/" + str(Stats.player_max_health)
	
	if Stats.player_health <= 0:
		label.text = "You died! Press 'R' To Restart!"
		emit_signal("health_depleted")
	


func update_coin():
	var random = randi_range(0, 100)
	
	if Input.is_action_just_pressed("action_coin") and random > Stats.coin_chance_buff:
		if not Stats.coin_status >= 1:
			Stats.coin_status = 0
		
		Stats.coin_status += 1
	elif Input.is_action_just_pressed("action_coin") and random < Stats.coin_chance_buff:
		if not Stats.coin_status <= -1:
			Stats.coin_status = 0
		
		Stats.coin_status -= 1
	
	if Stats.coin_status >= 1:
		Stats.player_base_damage += 0.01
		coin_indicator.text = "+HEADS " + str(Stats.coin_status)
	elif Stats.coin_status <= -1:
		if Stats.coin_status == -1:
			Stats.player_base_damage = -0.04
		else:
			Stats.player_base_damage += -0.04
		
		coin_indicator.text = "-TAILS " + str(Stats.coin_status)
	else:
		Stats.player_base_damage = 0
		coin_indicator.text = ""

func floor_check(BoolValue):
	if BoolValue:
		shadow.visible = false
		collision_layer = 9
		collision_mask = 9
	elif not BoolValue:
		shadow.visible = true
		collision_layer = 0
		collision_mask = 0

func spawn_slime_clutch():
	if slimeclutch_timeout == true:
		const CLUTCH = preload("res://scenes/player stuff/attacks/slimeclutch_player.tscn")
		var new_clutch = CLUTCH.instantiate()
		var new_clutch_position := Vector2(get_global_mouse_position().x, get_global_mouse_position().y + 20.0)
		new_clutch.global_position = new_clutch_position
		clutch_spawner.add_child(new_clutch)
		slimeclutch_timeout = false


func spawn_shockwave():
		
	direction = global_position.direction_to(get_global_mouse_position()) 
	var perm_mouse_position := get_global_mouse_position()
		
	shockwave_startup.start()
		



func _physics_process(delta: float) -> void:
	if not Stats.player_health <= 0 and on_floor:
		direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if on_floor and not stun:
		velocity = direction.normalized() * Stats.player_speed * 10 * delta
	elif not on_floor:
		velocity = direction.normalized() * Stats.player_shockwave_attackspeed * 10 * delta
	elif on_floor and stun:
		velocity = lerp(velocity, Vector2(0,0), 0.3)
	
	if not Stats.player_health <= 0:
		move_and_slide()



func _process(_delta: float) -> void:
	pellet_shooter.look_at(get_global_mouse_position())
	
	update_coin()
	update_health_bar()
	action_check()
	floor_check(on_floor)
	


func _on_slimeclutch_cooldown_timeout() -> void:
	slimeclutch_timeout = true


func _on_pellet_firerate_timeout() -> void:
	pellet_firerate_timeout = true


func _on_area_left_mouse_entered() -> void:
	animation_player.play("eyes_right")


func _on_area_left_mouse_exited() -> void:
	animation_player.play("eyes_left")


func _on_shockwave_cooldown_timeout() -> void:
	shock_timeout = true


func _on_shockwave_startup_timeout() -> void:
	if not on_floor:
		const SHOCKWAVE = preload("res://scenes/player stuff/attacks/shockwave_player.tscn")
		var new_shock = SHOCKWAVE.instantiate()
		var new_shock_position := Vector2(global_position.x, global_position.y + 7.0)
		new_shock.global_position = new_shock_position
		clutch_spawner.add_child(new_shock)
		shock_timeout = false
		shockwave_cooldown.start()
		on_floor = true


func _on_stuntimer_timeout() -> void:
	stun = false
