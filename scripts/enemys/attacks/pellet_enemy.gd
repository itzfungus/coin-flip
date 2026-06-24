extends Area2D

@onready var sprite: Sprite2D = $sprite
var travelled_distance : float
var type = "enemy"

func _ready() -> void:
	if type == "enemy":
		sprite.texture = load("uid://bppv2ohp7og78")
	elif type == "dizzy":
		sprite.texture = load("uid://cx0w4s8qq374d")
	elif type == "shot":
		sprite.texture = load("uid://btkq8kwwo3rr6")
	elif type == "sunny":
		sprite.texture = load("uid://b6o6wjwmgj8nj")
	elif type == "bob":
		sprite.texture = load("uid://7s42ddrdpa4q")
	elif type == "ink":
		sprite.texture = load("uid://b57c25ynkj2y1")
	elif type == "doodoo":
		sprite.texture = load("uid://cgfnjdefifo17")

func _physics_process(delta: float) -> void:
	if not PlayerProperties.game_paused:
		var direction := Vector2.RIGHT.rotated(rotation)
		position += direction * Stats.enemy_pellet_speed * delta # change this value with the attack speed PLEASE PLEASE PLEASE
		
		travelled_distance += int(Stats.enemy_pellet_speed) * delta
		if travelled_distance > Stats.enemy_pellet_range:
			queue_free()
			travelled_distance = 0

	

func _on_body_entered(body: Node2D) -> void:
	queue_free()
	if body.has_method("take_damage"):
		if type != "bob":
			body.take_damage(Stats.enemy_pellet_damage, Stats.enemy_pellet_knockback)
		else:
			body.take_damage(Stats.bob_pellet_damage, Stats.bob_pellet_knockback)
		queue_free()
	


func _on_area_entered(area: Area2D) -> void:
	queue_free()
	if area.has_method("take_damage"):
		area.take_damage(Stats.enemy_pellet_damage)
		queue_free()
