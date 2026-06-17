extends Button

@export var action : String
@onready var input_mapper: Control = %input_mapper


func _init() -> void:
	toggle_mode = true

func _ready() -> void:
	set_process_unhandled_input(false)

func _toggled(toggled_on: bool) -> void:
	set_process_unhandled_input(toggled_on)
	if toggled_on:
		text = "awaiting input"
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_pressed():
		InputMap.action_erase_event(action, InputMap.action_get_events(action)[0])
		InputMap.action_add_event(action, event)
		button_pressed = false
		release_focus()
		update_text()
		input_mapper.keymaps[action] = event
		input_mapper.save_keymap()
	

func update_text():
	text = InputMap.action_get_events(action)[0].as_text()
	if "Mouse" in text:
		if "Left" in text:
			text = "LMB"
		elif "Right" in text:
			text = "RMB"
		elif "Middle" in text:
			text = "MMB"
			
	elif "Space" in text:
		text = "space"
		
	elif "Escape" in text:
		text = "ESC" 
	
