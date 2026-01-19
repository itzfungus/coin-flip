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

enum DuplicateFlags{
	DuplicateFLag = 7
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hp = MAXHP
	#slime_pellet.visible = false


func pellet_attack(attack_speed, number, damage, firerate):
	#print_rich("[wave][b]NEW ATTACK![/b][/wave]")
	#print_rich("attack speed is ", "[b]", str(attack_speed), "[/b]")
	#print_rich("the [wave][color=lightblue]player[/color][/wave] spits outs ", "[i]", str(number), "[/i] pellets per shot!")
	#print_rich("each shot deals ", "[color=red]", "[b]", "[wave]", str(damage), "[/wave]", "[/b]", "[/color]", " damage!")
	#print_rich("the player has a firerate of ", "[wave]", str(firerate), "[/wave]", "!")
	
	slime_pellet.duplicate(number)
	duplicates += 1
	if duplicates >> 1:
		slime_pellet.look_at(target)
		slime_pellet.velocity += target * slime_pellet.transform
	#print_rich("the pellet has ", "[wave]", str(pellet_duplicates), "[/wave]" ," duplicates!")

	

func _process(delta: float) -> void:
	label.text = str(pellet_firing)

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
