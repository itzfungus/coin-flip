extends Node2D


func _on_start_button_down() -> void:
	var scene = load("res://scenes/worlds/chess_board_world.tscn")
	get_tree().change_scene_to_packed(scene)

func _on_tutorial_button_down() -> void:
	var scene = load("res://scenes/worlds/tutorial.tscn")
	get_tree().change_scene_to_packed(scene)


func _on_exit_pressed() -> void:
	get_tree().quit()
