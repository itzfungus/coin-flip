extends CharacterBody2D

signal  health_depleted

@export_category("constant variables")
@export var SPEED := 600
@export var MAX_HEALTH := 10.0

@onready var health = MAX_HEALTH
@onready var pellet_shooter: Marker2D = $pellet_shooter
@onready var hurtbox: Area2D = $hurtbox
@onready var health_bar: TextureProgressBar = $TextureProgressBar

func _physics_process(delta: float) -> void:
	var direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction.normalized() * SPEED * 10 * delta
	
	
	health_bar.value = health
	
	var overlapping_attacks = hurtbox.get_overlapping_areas()
	if overlapping_attacks.size() > 0:
		health -= 1
		if health <= 0.0:
			health_depleted.emit()
			
	
	move_and_slide()


func _process(delta: float) -> void:
	pellet_shooter.look_at(get_global_mouse_position())
	
	if Input.is_action_just_pressed("action_one"):
		pellet_shooter.shoot_as_player()
