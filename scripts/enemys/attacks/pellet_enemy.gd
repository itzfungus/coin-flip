extends Area2D

var travelled_distance : float
var type = "enemy"

func _ready() -> void:
	if type == "enemy":
		%sprite.texture = load("res://assets/enemys/slime/attack.png")
	elif type == "dizzy":
		%sprite.texture = load("res://assets/enemys/dizzy_slime/attack.png")
	elif type == "shot":
		%sprite.texture = load("res://assets/enemys/shot_slime/attack.png")
	elif type == "sunny":
		%sprite.texture = load("res://assets/enemys/sunny_slime/attack.png")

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
		body.take_damage(Stats.enemy_pellet_damage, Stats.enemy_pellet_knockback)
		queue_free()
	


func _on_area_entered(area: Area2D) -> void:
	queue_free()
	if area.has_method("take_damage"):
		area.take_damage(Stats.enemy_pellet_damage) #CHANGE THIS VALUE WITH THE DAMAGE OMFG
		queue_free()
