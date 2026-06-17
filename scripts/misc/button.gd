extends Button

var tween : Tween

@onready var second_page_master: Node = %second_page_master

@export var item_name : String
@export var eye_item_name : String

@export var large_size_x := 1.1
@export var large_size_y := 1.1

@export var base_size_x := 1.0
@export var base_size_y := 1.0

func _ready() -> void:
	
	mouse_entered.connect(_mouse_entered)
	mouse_exited.connect(_mouse_exited)
	
	if second_page_master:
		pressed.connect(_pressed)
	

func _mouse_entered() -> void:
	reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(self, "scale", Vector2(large_size_x, large_size_y), 0.4)
	
	


func _mouse_exited() -> void:
	reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(self, "scale", Vector2(base_size_x, base_size_y), 0.4)
	
	


func _pressed() -> void:
	if second_page_master:
		second_page_master.if_pressed(item_name, eye_item_name)

func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()
	
