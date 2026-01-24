extends CharacterBody2D

@export_category("constant variables")
@export var SPEED = 600

func _physics_process(delta: float) -> void:
	var direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction.normalized() * SPEED * 10 * delta
	
	move_and_slide()
	
