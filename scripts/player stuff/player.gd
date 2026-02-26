extends CharacterBody2D

signal  health_depleted
signal restart_game

@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var hurtbox: Area2D = $hurtbox
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: RichTextLabel = $HP_bar/Label
@onready var coin_indicator: RichTextLabel = $"Coin indicator"
@onready var pellet_firerate: Timer = $pellet_firerate
@onready var clutch_spawner: Marker2D = $clutch_spawner
@onready var slimeclutch_cooldown: Timer = $slimeclutch_cooldown

var direction : Vector2
var pellet_firerate_timeout : bool
var slimeclutch_timeout : bool

func take_damage(damage):
	Stats.player_health -= damage
	


func action_check():
	if Input.is_action_just_pressed("action_one") and not Stats.player_health <= 0 and pellet_firerate_timeout == true:
		pellet_shooter.shoot_as_player()
		pellet_firerate.start()
		pellet_firerate_timeout = false
	
	if Input.is_action_just_pressed("action_two") and not Stats.player_health <= 0 :
		spawn_slime_clutch()
		
	
	if Input.is_action_pressed("action_restart") and Stats.player_health <= 0:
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


func spawn_slime_clutch():
	if slimeclutch_timeout == true:
		const CLUTCH = preload("res://scenes/player stuff/attacks/slimeclutch_player.tscn")
		var new_clutch = CLUTCH.instantiate()
		var new_clutch_position := Vector2(get_global_mouse_position().x, get_global_mouse_position().y + 20.0)
		new_clutch.global_position = new_clutch_position
		clutch_spawner.add_child(new_clutch)
		slimeclutch_timeout = false


func _physics_process(delta: float) -> void:
	if not Stats.player_health <= 0:
		direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity = direction.normalized() * Stats.player_speed * 10 * delta
	
	
	
	if not Stats.player_health <= 0:
		move_and_slide()


func _process(delta: float) -> void:
	pellet_shooter.look_at(get_global_mouse_position())
	
	update_coin()
	update_health_bar()
	action_check()
	


func _on_slimeclutch_cooldown_timeout() -> void:
	slimeclutch_timeout = true


func _on_pellet_firerate_timeout() -> void:
	pellet_firerate_timeout = true


func _on_area_left_mouse_entered() -> void:
	animation_player.play("eyes_right")


func _on_area_left_mouse_exited() -> void:
	animation_player.play("eyes_left")
