extends Node2D


func _on_start_button_down() -> void:
	var scene = load("res://scenes/worlds/chess_board_world.tscn")
	get_tree().change_scene_to_packed(scene)


func _on_pellet_button_down() -> void:
	PlayerProperties.attack_dir["primary"] = "pellet"


func _on_greatsword_button_down() -> void:
	PlayerProperties.attack_dir["primary"] = "greatsword"


func _on_shock_button_down() -> void:
	PlayerProperties.attack_dir["mobility"] = "shock"


func _on_trail_button_down() -> void:
	PlayerProperties.attack_dir["mobility"] = "trail"
