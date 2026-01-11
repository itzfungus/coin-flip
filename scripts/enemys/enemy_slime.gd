extends CharacterBody2D

@export var SPEED := 80.0
@onready var player: CharacterBody2D = $"../player"

var target

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	target = player.position
	
	velocity = position.direction_to(target) * SPEED
	
	if position.distance_to(target) > 40:
		move_and_slide()
