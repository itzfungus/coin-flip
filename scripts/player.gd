extends CharacterBody2D

#for future moving key dump:
#

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var slime_pellet: CharacterBody2D = $player_slime_pellet
@onready var pellet_timer: Timer = $"pellet timer"
@export var SPEED := 90.0
var direction_x : int
var direction_y : int
var direction
var pellet_duplicates : int

#TODO: CHANGE THESE VARIABLES INTO A LIST LATER SO ALL THE PROPERTIES REMAIN CLEAN
@export_category("pellet attack")
@export var pellet_cooldown := 2.0
@export var pellet_attack_speed := 80.0
@export var pellet_number_per_attack := 3
@export var pellet_damage := 2.0
@export var pellet_firerate := 0.7
var pellet_on_cooldown : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pellet_timer.wait_time = pellet_cooldown

func direction_change():
	#updates the direction variables
	direction_x = Input.get_axis("move_left", "move_right")
	direction_y = Input.get_axis("move_up", "move_down")
	
	#checks if the player is in the right direction and its family
	if direction_x == 1 and direction_y == 0:
		animation_player.play("eye_right")
	elif direction_x == 1 and direction_y == -1:
		animation_player.play("eye_right.up") 
	elif direction_x == 1 and direction_y == 1:
		animation_player.play("eye_right.down")
	
	#checks if the player is in the wrong (left) direction and its family
	if direction_x == -1 and direction_y == 0:
		animation_player.play("eye_left")
	elif direction_x == -1 and direction_y == -1:
		animation_player.play("eye_left.up")
	elif direction_x == -1 and direction_y == 1:
		animation_player.play("eye_left.down")
	
	#checks if the layer is heading to the upwards or downwards direction
	if direction_x == 0 and direction_y == -1:
		animation_player.play("eye_up")
	elif direction_x == 0 and direction_y == 1:
		animation_player.play("eye_down")

func pellet_attack(attack_speed, number, damage, firerate):
	#print_rich("[wave][b]NEW ATTACK![/b][/wave]")
	#print_rich("attack speed is ", "[b]", str(attack_speed), "[/b]")
	#print_rich("the [wave][color=lightblue]player[/color][/wave] spits outs ", "[i]", str(number), "[/i] pellets per shot!")
	#print_rich("each shot deals ", "[color=red]", "[b]", "[wave]", str(damage), "[/wave]", "[/b]", "[/color]", " damage!")
	#print_rich("the player has a firerate of ", "[wave]", str(firerate), "[/wave]", "!")
	var target = get_global_mouse_position()
	slime_pellet.look_at(target)
	slime_pellet.velocity = slime_pellet.transform.x * target * attack_speed
	slime_pellet.duplicate(number)
	pellet_duplicates += 1
	#print_rich("the pellet has ", "[wave]", str(pellet_duplicates), "[/wave]" ," duplicates!")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction_change()
	
	#if pellet_timer.is_stopped():
	#	pellet_on_cooldown = false
	
	
	if Input.is_action_just_pressed("action_one"): #and not pellet_on_cooldown == true:
		pellet_attack(pellet_attack_speed, pellet_number_per_attack, pellet_damage, pellet_firerate)
		#pellet_timer.start(pellet_cooldown)
		#pellet_on_cooldown = true
	
	#adds some final touches to the movement
	direction = Vector2(direction_x, direction_y)
	direction = direction.normalized()
	position += direction * SPEED * delta
