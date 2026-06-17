extends Sprite2D

var total_degrees := 0.0
var last_direction : float
var firerate_timeout := true
@onready var firerate: Timer = $firerate

const bubble_path := preload("res://scenes/player stuff/attacks/bubble.tscn")

func spawn_bubble():
	var new_bubble = bubble_path.instantiate()
	new_bubble.global_position = get_parent().global_position - Vector2(1, 6)
	get_parent().add_child(new_bubble)
	

func _process(_delta: float) -> void:
	look_at(get_global_mouse_position())
	
	if last_direction != global_rotation_degrees:
		total_degrees += global_rotation_degrees - last_direction
	
	last_direction = global_rotation_degrees
	
	if total_degrees > 90.0 or -90.0 > total_degrees:
		total_degrees = 0.0
		if firerate_timeout:
			firerate.start()
			firerate_timeout = false
			spawn_bubble()
		
	


func _on_firerate_timeout() -> void:
	firerate_timeout = true
