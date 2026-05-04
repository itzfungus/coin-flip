extends Sprite2D

@onready var pellet_shooter: Marker2D = $pellet_shooter


func attack():
	pellet_shooter.shoot_as_player_bazooka()
