extends Node2D

var player_alive := true
var new_mob : Node

@onready var gamb_label: Label = $gui/gambs_container/gamb_label
@onready var score_label: Label = $gui/score_container/score_label
@onready var hp_bar: TextureProgressBar = $gui/hp_container/hp_bar
@onready var death_colorrect_container: VBoxContainer = $gui/death_colorrect_container
@onready var restart_contaner: VBoxContainer = $gui/restart_contaner
@onready var restart_text: Label = $gui/restart_contaner/restart_text
@onready var death_score_contaner: VBoxContainer = $gui/death_score_contaner
@onready var death_score_text: Label = $gui/death_score_contaner/death_score_text
@onready var coin_sprite: Sprite2D = $gui/coin_icon/coin_text/coin_sprite
@onready var coin_text: Label = $gui/coin_icon/coin_text


var enemy := preload("res://scenes/enemys/mobs/enemy_slime.tscn")
var ink := preload("res://scenes/enemys/mobs/enemy_ink.tscn")

func spawn_mob() -> void:
	
	if player_alive:
		var random_int = randi_range(0, 100)
		
		if random_int <= 20:
			new_mob = enemy.instantiate()
			new_mob.type = "dizzy"
		elif random_int <= 40:
			new_mob = enemy.instantiate()
			new_mob.type = "sunny"
		elif random_int <= 60:
			new_mob =enemy.instantiate()
			new_mob.type = "shot"
		elif random_int <= 80:
			new_mob = enemy.instantiate()
			new_mob.type = "enemy"
		elif random_int <= 100:
			new_mob = ink.instantiate()
		else:
			new_mob = enemy.instantiate()
			new_mob.type = "enemy"
	
	
	%PathFollow2D.progress_ratio = randf()
	new_mob.global_position = %PathFollow2D.global_position
	add_child(new_mob)
	

func _ready() -> void:
	if not PlayerProperties.game_paused:
		spawn_mob()
	death_colorrect_container.visible = false
	restart_contaner.visible = false
	death_score_contaner.visible = false

func _on_timer_timeout() -> void:
	if player_alive:
		if Scores.enemys_alive < 36:
			if not PlayerProperties.game_paused:
				spawn_mob()



func _on_player_health_depleted() -> void:
	player_alive = false
	
	restart_text.text = "Press 'R' to restart!"
	death_colorrect_container.visible = true
	restart_contaner.visible = true
	death_score_contaner.visible = true
	
	death_score_text.text = str(Scores.points)


func _on_player_restart_game() -> void:
	get_tree().reload_current_scene()
	PlayerProperties.game_paused = false
	Stats.player_max_health = Stats.base_player_max_health
	Stats.player_health = Stats.base_player_health
	Stats.player_speed = Stats.base_player_speed
	Stats.coin_chance_buff = 50
	Stats.coin_chance_debuff = 50
	Stats.coin_status = 0
	Scores.gambs = 0
	Scores.coin_flips = 0
	Scores.enemys_killed = 0
	Scores.damage_dealt = 0
	Scores.points = 0
	Scores.abilites = 0
	

func update_coin_text() -> void:
	if Stats.coin_status >= 1:
		Stats.player_base_damage += 0.01
		coin_text.text = "+HEADS " + str(Stats.coin_status)
	elif Stats.coin_status <= -1:
		if Stats.coin_status == -1:
			Stats.player_base_damage = -0.04
		else:
			Stats.player_base_damage += -0.04
		
		coin_text.text = "-TAILS " + str(Stats.coin_status)
	else:
		Stats.player_base_damage = 0
		coin_text.text = ""

func _process(_delta: float) -> void:
	score_label.text = "P" + str(Scores.points)
	gamb_label.text = " G " + str(Scores.gambs)
	hp_bar.value = Stats.player_health * 2
	
	update_coin_text()
	
	if Stats.coin_status > 0:
		coin_sprite.global_rotation_degrees -= Stats.ui_coin_speed
	elif Stats.coin_status < 0:
		coin_sprite.global_rotation_degrees += Stats.ui_coin_speed
	elif Stats.coin_status == 0:
		coin_sprite.global_rotation_degrees = 0
		coin_text.text = ""
	
	if PlayerProperties.game_paused and player_alive:
		restart_text.text = "Game is paused"
		death_colorrect_container.visible = true
		restart_contaner.visible = true
	elif player_alive:
		death_colorrect_container.visible = false
		restart_contaner.visible = false
	
