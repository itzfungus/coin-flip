extends Area2D

@onready var aoe_area: Sprite2D = $aoe_area
@onready var lifetime: Timer = $lifetime
var damage = Stats.doodoo_healing_amount
var knockback = 0.0

func  _ready() -> void:
	z_index -= 1
	


func _process(_delta: float) -> void:
	global_position = get_parent().global_position +  + Vector2(0, 3)
	aoe_area.rotation_degrees += 0.5
	
	

func _on_lifetime_timeout() -> void:
	queue_free()


func _on_real_area_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage, 0)
