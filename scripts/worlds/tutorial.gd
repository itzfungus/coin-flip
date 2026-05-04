extends Node2D

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("action_pause"):
		var scene = load("res://scenes/worlds/main_menu.tscn")
		get_tree().change_scene_to_packed(scene)
