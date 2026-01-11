extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var SPEED := 100.0
var direction_x : int
var direction_y : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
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
	
	
	position.x += direction_x * SPEED * delta
	position.y += direction_y * SPEED * delta
