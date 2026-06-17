extends Area2D

func _ready() -> void:
	await get_tree().create_timer(3.0).timeout
	queue_free()

func take_damage(_damage: float) -> void:
	queue_free()
	

func  _physics_process(_delta: float) -> void:
	position = get_parent().get_parent().global_position
	position.y -= 6.0
	
