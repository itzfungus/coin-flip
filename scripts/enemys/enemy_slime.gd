extends CharacterBody2D

@export_category("attack")
@export var firerate := 0.7
@export var damage := 1.0
@export var attack_speed := 60.0
@export var pellet_per_attack := 3
@export var cooldown := 2.5

@export_category("others")
@export var SPEED := 100.0
@export var MAXHP := 10.0

@onready var player: CharacterBody2D = $"../player"
@onready var base: Sprite2D = $base
@onready var eyes: Sprite2D = $eyes
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer_1: Timer = $"Timer 1"
@onready var timer_2: Timer = $"Timer 2"
@onready var slime_pellet: CharacterBody2D = $enemy_slime_pellet
@onready var label: Label = $Label

var duplicates := 0
var pellet_firing : bool
var target
var hp 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hp = MAXHP
	#slime_pellet.visible = false


func pellet_attack(attack_speed, number, damage, firerate):
	pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	target = player.position
	
	velocity = position.direction_to(target) * SPEED
	
	if position.distance_to(target) > 50:
		move_and_slide()
	else:
		pellet_firing = true
		pellet_attack(attack_speed, pellet_per_attack, damage, firerate)
		slime_pellet.z_index = -2
		timer_1.start(cooldown)


func _player_left_side(area: Area2D) -> void:
	animation_player.play("eye_left")

func _player_right_side(area: Area2D) -> void:
	animation_player.play("eye_right")
