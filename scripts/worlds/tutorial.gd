extends Node2D

var player_alive := true
var new_mob : Node
var new_shop := preload("res://scenes/misc/shop.tscn").instantiate()
var new_miniboss : Node

@onready var gamb_label: Label = $gui/gambs_container/gamb_label
@onready var score_label: Label = $gui/score_container/score_label
@onready var hp_bar: TextureProgressBar = $gui/hp_container/hp_bar
@onready var death_colorrect_container: Control = $gui/death_colorrect_container
@onready var restart_contaner: VBoxContainer = $gui/restart_contaner
@onready var restart_text: Label = $gui/restart_contaner/restart_text
@onready var death_score_contaner: VBoxContainer = $gui/death_score_contaner
@onready var death_score_text: Label = $gui/death_score_contaner/death_score_text
@onready var coin_sprite: Sprite2D = $gui/coin_icon/coin_text/coin_sprite
@onready var coin_text: Label = $gui/coin_icon/coin_text
@onready var path_follow_2d: PathFollow2D = %PathFollow2D
@onready var player: CharacterBody2D = $player
@onready var exit_option: VBoxContainer = $gui/exit_option
@onready var enemy_spawnpoint: Marker2D = $enemy_spawnpoint

const ENEMY := preload("res://scenes/enemys/mobs/enemy_slime.tscn")
const INK := preload("res://scenes/enemys/mobs/enemy_ink.tscn")
const BOB := preload("res://scenes/enemys/minibosses/bob.tscn")
const DOODOO := preload("res://scenes/enemys/mobs/doo_doo_bird.tscn")


func spawn_shop():
	path_follow_2d.progress_ratio = randf()
	new_shop.global_position = path_follow_2d.global_position
	add_child(new_shop)

func spawn_mob() -> void:
	new_mob = ENEMY.instantiate()
	new_mob.type = "enemy"
	new_mob.global_position = enemy_spawnpoint.global_position
	add_child(new_mob)
	

func spawn_miniboss(type: String):
	if type == "BOB":
		new_miniboss = BOB.instantiate()
		
	
	path_follow_2d.progress_ratio = randf()
	new_miniboss.global_position = path_follow_2d.global_position
	add_child(new_miniboss)


func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("action_pause"):
		var scene = load("res://scenes/worlds/main_menu.tscn")
		get_tree().change_scene_to_packed(scene)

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
	update_coin_text()
	
	if Stats.coin_status > 0:
		coin_sprite.global_rotation_degrees -= Stats.ui_coin_speed
	elif Stats.coin_status < 0:
		coin_sprite.global_rotation_degrees += Stats.ui_coin_speed
	elif Stats.coin_status == 0:
		coin_sprite.global_rotation_degrees = 0
		coin_text.text = ""

func _ready() -> void:
	exit_option.visible = false
	death_colorrect_container.visible = false
	restart_contaner.visible = false
	death_score_contaner.visible = false

func _on_player_health_depleted() -> void:
	player_alive = false
	
	restart_text.text = "Press 'R' to restart!"
	death_colorrect_container.visible = true
	restart_contaner.visible = true
	death_score_contaner.visible = true
	exit_option.visible = true
	
	death_score_text.text = str(Scores.points)


func _on_player_restart_game() -> void:
	get_tree().reload_current_scene()
	PlayerProperties.game_paused = false
	PlayerProperties.attack_dir = {
	"primary": "pellet",
	"secondary": "",
	"mobility": ""
	}
	PlayerProperties.voucher_dir = {
	1: "",
	2: "",
	3: ""
	}
	Stats.player_max_health = Stats.base_player_max_health
	Stats.player_health = Stats.base_player_health
	Stats.player_speed = Stats.base_player_speed
	Stats.coin_chance_buff = 50
	Stats.coin_chance_debuff = 50
	Stats.coin_status = 0
	Scores.gambs = 25
	Scores.coin_flips = 0
	Scores.enemys_killed = 0
	Scores.damage_dealt = 0
	Scores.points = 0
	Scores.abilites = 0


func _on_clutch_pressed() -> void:
	PlayerProperties.attack_dir["secondary"] = "clutch"
	player.set_weapon("secondary", "clutch")


func _on_shock_pressed() -> void:
	PlayerProperties.attack_dir["mobility"] = "shock"
	player.set_weapon("mobility", "shock")


func _on_likelyhood_pressed() -> void:
	PlayerProperties.voucher_dir[1] = "likelyhood"
	spawn_mob()
	
	


func _on_exit_pressed() -> void:
	if Input.is_action_just_pressed("action_pause"):
		var scene = load("res://scenes/worlds/main_menu.tscn")
		get_tree().change_scene_to_packed(scene)
