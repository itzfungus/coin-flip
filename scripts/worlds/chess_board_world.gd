extends Node2D
class_name world

@export var rarities : Dictionary

@export var startup : Resource
@export var poststartup : Resource
@export var slimeonly : Resource
@export var postslime : Resource
@export var chesspieces : Resource
@export var postchesspieces : Resource
@export var onlychess : Resource

var player_alive := true
var new_mob : Node
var new_miniboss : Node
var new_boss : Node
var required_shop_kills := 16
var required_bob_kills := 20
var show_pause_ui := true
var pause_override := false

@onready var gamb_label: RichTextLabel = $gui/gambs_container/gamb_label
@onready var score_label: RichTextLabel = $gui/score_container/score_label
@onready var hp_bar: TextureProgressBar = $gui/hp_container/hp_bar
@onready var death_colorrect_container: Control = $gui/death_colorrect_container
@onready var restart_contaner: VBoxContainer = $gui/restart_contaner
@onready var restart_text: Label = $gui/restart_contaner/restart_text
@onready var death_score_contaner: VBoxContainer = $gui/death_score_contaner
@onready var death_score_text: Label = $gui/death_score_contaner/death_score_text
@onready var coin_sprite: Sprite2D = $gui/coin_icon/coin_sprite
@onready var coin_text: RichTextLabel = $gui/coin_icon/coin_text
@onready var path_follow_2d: PathFollow2D = %PathFollow2D
@onready var player: CharacterBody2D = $player
@onready var exit_option: VBoxContainer = $gui/exit_option
@onready var settings_option: VBoxContainer = $gui/settings_option
@onready var tip_text: VBoxContainer = $gui/tip_text
@onready var bestiary: Control = %bestiary
@onready var spawn_timer: Timer = $Timer
@onready var bosses: Node2D = $bosses

const ENEMY := preload("uid://bgj0o1hfggs74")
const INK := preload("uid://ddq04nr3swfkg")
const BOB := preload("uid://cup86bsd7xjx4")
const DOODOO := preload("uid://djkwp4gyww336")
const BISHOP = preload("uid://dur60drgtqoo3")
const ROOK = preload("uid://1lhsgflwkiw2")
const KNIGHT = preload("uid://bjoffxfud6fob")
const BISHOP_BRO = preload("uid://bx5g451utciml")

var required_bishop_kills := 10
var new_shop := preload("res://scenes/misc/shop.tscn").instantiate()
var rng = RandomNumberGenerator.new()

func get_rarity():
	rng.randomize()
	
	var weighted_sum := 0
	
	for n in rarities:
		weighted_sum += rarities[n]
	
	var item:= rng.randi_range(0, weighted_sum)
	
	for n in rarities:
		if item <= rarities[n]:
			return n
		item -= rarities[n]
	

func spawn_shop():
	path_follow_2d.progress_ratio = randf()
	new_shop.global_position = path_follow_2d.global_position
	add_child(new_shop)

func spawn_mob() -> void:
	
	if player_alive:
		var enemy_name = get_rarity()
		
		if enemy_name == "dizzy":
			new_mob = ENEMY.instantiate()
			new_mob.type = "dizzy"
		elif enemy_name == "sunny":
			new_mob = ENEMY.instantiate()
			new_mob.type = "sunny"
		elif enemy_name == "shot":
			new_mob = ENEMY.instantiate()
			new_mob.type = "shot"
		elif enemy_name == "enemy":
			new_mob = ENEMY.instantiate()
			new_mob.type = "enemy"
		elif enemy_name == "ink":
			new_mob = INK.instantiate()
		elif enemy_name == "doodoo":
			new_mob = DOODOO.instantiate()
		elif enemy_name == "rook":
			new_mob = ROOK.instantiate()
		elif enemy_name == "bishop":
			new_mob = BISHOP.instantiate()
		elif enemy_name == "knight":
			new_mob = KNIGHT.instantiate()
		else:
			new_mob = ENEMY.instantiate()
			new_mob.type = "enemy"
	
	
	
	path_follow_2d.progress_ratio = randf()
	new_mob.global_position = path_follow_2d.global_position
	add_child(new_mob)
	

func spawn_miniboss(type: String):
	if type == "BOB":
		new_miniboss = BOB.instantiate()
		
	
	
	path_follow_2d.progress_ratio = randf()
	new_miniboss.global_position = path_follow_2d.global_position
	add_child(new_miniboss)

func spawn_boss(type: String):
	if type == "BISHOP_BROS":
		new_boss = BISHOP_BRO.instantiate()
		
	
	
	path_follow_2d.progress_ratio = randf()
	new_boss.global_position = path_follow_2d.global_position
	bosses.add_child(new_boss)
	
	if type == "BISHOP_BROS":
		new_boss = BISHOP_BRO.instantiate()
		new_boss.is_dark = true
		path_follow_2d.progress_ratio = randf()
		new_boss.global_position = path_follow_2d.global_position
		bosses.add_child(new_boss)
	

func _ready() -> void:
	rarities = startup.luckpool_dir
	
	spawn_mob()
	exit_option.visible = false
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
	exit_option.visible = true
	settings_option.visible = true
	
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
	

func update_coin_text() -> void:
	if Stats.coin_status >= 1:
		Stats.player_base_damage += 0.01
		coin_text.text = "[wave]" + "+HEADS " + str(Stats.coin_status) + "[/wave]"
	elif Stats.coin_status <= -1:
		if Stats.coin_status == -1:
			Stats.player_base_damage = -0.04
		else:
			Stats.player_base_damage += -0.04
		
		coin_text.text = "[wave]" + "-TAILS " + str(Stats.coin_status) + "[/wave]"
	else:
		Stats.player_base_damage = 0
		coin_text.text = ""
	
	

func switch_resources() -> void:
	if bosses.get_child_count() > 0:
		if bosses.get_child(0).boss_name == "bb":
			rarities = onlychess.luckpool_dir
			spawn_timer.wait_time = 7.7
			return
	if Scores.real_kills >= 8:
		rarities = poststartup.luckpool_dir
	elif Scores.real_kills >= 16:
		rarities = slimeonly.luckpool_dir
	elif Scores.real_kills >= 27:
		rarities = postslime.luckpool_dir
	elif Scores.real_kills >= 36:
		rarities = chesspieces.luckpool_dir
	elif Scores.real_kills >= 48:
		rarities = postchesspieces.luckpool_dir
	
	spawn_timer.wait_time = 5.0

func _process(_delta: float) -> void:
	switch_resources()
	score_label.text =  "[wave] P" + str(Scores.points) + "[/wave]"
	gamb_label.text = "[wave]   G " + str(Scores.gambs) + "[/wave]"
	hp_bar.value = Stats.player_health * 2
	
	if Scores.real_kills >= required_bob_kills:
		required_bob_kills += 15
		spawn_miniboss("BOB")
		
	
	if Scores.bishop_kills >= required_bishop_kills:
		required_bishop_kills += 999
		spawn_boss("BISHOP_BROS")
	
	if Scores.real_kills >= required_shop_kills:
		required_shop_kills += required_shop_kills
		spawn_shop()
	
	update_coin_text()
	
	if Stats.coin_status > 0:
		coin_sprite.global_rotation_degrees -= Stats.ui_coin_speed
	elif Stats.coin_status < 0:
		coin_sprite.global_rotation_degrees += Stats.ui_coin_speed
	elif Stats.coin_status == 0:
		coin_sprite.global_rotation_degrees = 0
		coin_text.text = ""
	
	if PlayerProperties.game_paused and player_alive:
		if not show_pause_ui and pause_override:
			PlayerProperties.game_paused = false
		if show_pause_ui:
			death_colorrect_container.visible = true
			restart_text.text = "Game is paused"
			exit_option.visible = true
			restart_contaner.visible = true
			settings_option.visible = true
			tip_text.visible = true
	elif player_alive:
		settings_option.visible = false
		tip_text.visible = false
		exit_option.visible = false
		death_colorrect_container.visible = false
		restart_contaner.visible = false
		
	
	
	if Input.is_action_just_pressed("action_restart") and player_alive:
		if show_pause_ui:
			show_pause_ui = false
		elif not show_pause_ui:
			show_pause_ui = true
			death_colorrect_container.visible = false
			bestiary.visible = false
			PlayerProperties.game_paused = false
			return
			
		
		if tip_text.visible or PlayerProperties.game_paused:
			return
		
		death_colorrect_container.visible = true
		death_colorrect_container.z_index -= 1
		bestiary.visible = true
		PlayerProperties.game_paused = true
		
		
		
	
	
	if bestiary.visible and not PlayerProperties.game_paused:
		bestiary.visible = false
	
	

func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_settings_button_pressed() -> void:
	PlayerProperties.last_scene = "res://scenes/worlds/chess_board_world.tscn"
	var scene = load("res://scenes/worlds/settings.tscn")
	get_tree().change_scene_to_packed(scene)
	
