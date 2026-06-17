extends Node2D

@onready var bg_sprite: Sprite2D = $inf_bg/Parallax2D/Sprite2D

func _process(_delta: float) -> void:
	bg_sprite.global_rotation_degrees -= 0.06
	

func _on_backbutton_pressed() -> void:
	var scene := load(PlayerProperties.last_scene)
	get_tree().change_scene_to_packed(scene)
	
	
