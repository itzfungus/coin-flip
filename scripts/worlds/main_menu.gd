extends Node2D

@onready var bg_sprite: Sprite2D = $inf_bg/Parallax2D/Sprite2D
@onready var logo_sprite: Sprite2D = $logo/Sprite2D

const CROSSHAIR = preload("uid://wcdk0gbdijeb")
const ON_BUTTON = preload("uid://bl5g6vg26ptu")
const NORMAL = preload("uid://clptsuuiwtrbb")

func _ready() -> void:
	Input.set_custom_mouse_cursor(ON_BUTTON, Input.CURSOR_POINTING_HAND, Vector2(17.0, 11.0))
	

func _process(_delta: float) -> void:
	bg_sprite.global_rotation_degrees -= 0.06
	logo_sprite.global_rotation_degrees += 0.2
	

func _on_start_button_down() -> void:
	var scene = load("res://scenes/worlds/chess_board_world.tscn")
	scene = load("res://scenes/worlds/backyard_world.tscn")
	get_tree().change_scene_to_packed(scene)

func _on_tutorial_button_down() -> void:
	var scene = load("res://scenes/worlds/tutorial.tscn")
	get_tree().change_scene_to_packed(scene)


func _on_options_button_down() -> void:
	var scene = load("res://scenes/worlds/settings.tscn")
	PlayerProperties.last_scene = "res://scenes/worlds/main_menu.tscn"
	get_tree().change_scene_to_packed(scene)

func _on_exit_pressed() -> void:
	get_tree().quit()
