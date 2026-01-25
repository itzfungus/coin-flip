extends CharacterBody2D

@export_category("constant variables")
@export var SPEED = 600

@onready var pellet_shooter: Marker2D = $pellet_shooter

func _physics_process(delta: float) -> void:
	var direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction.normalized() * SPEED * 10 * delta
	
	move_and_slide()
	


func _process(delta: float) -> void:
	pellet_shooter.look_at(get_global_mouse_position())
	
	if Input.is_action_just_pressed("action_one"):
		pellet_shooter.shoot_as_player()
