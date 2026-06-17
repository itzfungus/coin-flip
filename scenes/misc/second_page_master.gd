extends Node

@onready var indicator: Sprite2D = %indicator
@onready var indicator_eye: Sprite2D = %indicator_eye
@onready var item_label: RichTextLabel = %name
@onready var type_label: RichTextLabel = %type
@onready var desc_label: RichTextLabel = %desc

const descs : Dictionary = {
	"pellet": "it's a pellet what do you expect",
	"greatsword": "yup just what you think it is, swings and flings your enemys",
	"bazooka": "if i did have internet while writing this i would add a soldier quote but nah",
	"clutch": "this bad boy comes from the depths of hell and becomes an obstacle",
	"bubble": "it's a bubble, acts like a one shot shield. you need to shake it to make a bubble duh",
	"shock": "jump up into superstarrrrr jump into the mooooooon idk what to say after thissss",
	"trail": "larp as the fast local idiot you know and hate",
	
	"enemy": "a basic guy with basic stuff, just shoots in your direction",
	"dizzy": "doesn't even know how to aim, shoots 20 degrees more or less than normal",
	"shot": "just as the name says this dude attacks are like a shotgun, shoots 2 more pellets than usual",
	"sunny": "doesn't even care about where he's aiming, shoots 15~45 degrees than last time",
	"bob": "enemy but better, this guy can even use slime clutch!",
	"ink": "leaves a trail of ink behind, moves in random patterns and maybe even dash into you",
	
	"likelyhood": "heads: you can shoot a pellet behind you (if you have pellet equiped)            tails: the 'enemy' slime shoots a pellet behind itself ",
	"dopplegambler": "heads: you can shoot a pellet like the nearest enemy like you (if you have pellet equiped)            tails: the nearest enemy (including ink and doodoo) shoots a pellet towards you"
}

const types : Dictionary = {
	"pellet": "primary",
	"greatsword": "primary",
	"bazooka": "primary",
	"clutch": "secondary",
	"bubble": "secondary",
	"shock": "mobility",
	"trail": "mobility",
	
	"enemy": "slime",
	"dizzy": "slime",
	"shot": "slime",
	"sunny": "slime",
	"bob": "slime",
	"ink": "ink",
	
	"likelyhood": "voucher",
	"dopplegambler": "voucher"
}

const sprite_paths : Dictionary = {
	"pellet": "res://assets/player/attacks/slime_pellet.png",
	"greatsword": "res://assets/player/attacks/greatsword.png",
	"bazooka": "res://assets/player/attacks/bazooka_launcher.png",
	"clutch": "res://assets/player/attacks/slime_clutch_firstframe.png",
	"bubble": "res://assets/player/attacks/bubble_maker.png",
	"shock": "res://assets/player/attacks/slime_shockwave.png",
	"trail": "res://assets/enemys/ink/trail.png",
	
	"enemy": "res://assets/enemys/slime/base.png",
	"enemy_eye": "res://assets/enemys/slime/eyes.png",
	"dizzy": "res://assets/enemys/dizzy_slime/base.png",
	"dizzy_eye": "res://assets/enemys/dizzy_slime/eyes.png",
	"shot": "res://assets/enemys/shot_slime/base.png",
	"shot_eye": "res://assets/enemys/shot_slime/eyes.png",
	"sunny": "res://assets/enemys/sunny_slime/base.png",
	"sunny_eye": "res://assets/enemys/sunny_slime/eyes.png",
	"ink": "res://assets/enemys/ink/base.png",
	"ink_eye": "res://assets/enemys/ink/eyes.png",
	"bob": "res://assets/enemys/bob/base.png",
	"bob_eye": "res://assets/enemys/bob/eyes.png",
	
	"likelyhood": "res://assets/misc/vouchers/likelyhood.png",
	"dopplegambler": "res://assets/misc/vouchers/doppelgambler.png"
}

const sprite_scales : Dictionary = {
	"pellet": Vector2(0.7, 0.7),
	"greatsword": Vector2(0.7, 0.7),
	"bazooka": Vector2(0.64, 0.64),
	"clutch":  Vector2(0.7, 0.7),
	"bubble": Vector2(0.7, 0.7),
	"shock": Vector2(0.7, 0.7),
	"trail": Vector2(0.7, 0.7),
	
	"enemy": Vector2(1.0, 1.0),
	"enemy_eye": Vector2(1.0, 1.0),
	"dizzy": Vector2(1.0, 1.0),
	"dizzy_eye": Vector2(1.0, 1.0),
	"shot": Vector2(1.0, 1.0),
	"shot_eye": Vector2(1.0, 1.0),
	"sunny": Vector2(1.0, 1.0),
	"sunny_eye": Vector2(1.0, 1.0),
	"ink": Vector2(1.0, 1.0),
	"ink_eye": Vector2(1.0, 1.0),
	"bob": Vector2(1.0, 1.0),
	"bob_eye": Vector2(1.0, 1.0),
	
	"likelyhood": Vector2(0.7, 0.7),
	"dopplegambler": Vector2(0.7, 0.7)
}

const sprite_positions : Dictionary = {
	"pellet": Vector2.ZERO,
	"greatsword": Vector2(-1.25, 0.0),
	"bazooka": Vector2(-1.25, 0.0),
	"clutch": Vector2(-1.25, 0.0),
	"bubble": Vector2(-1.25, 0.0),
	"shock": Vector2(-1.25, 0.0),
	"trail": Vector2(-1.25, -1.25),
	
	"enemy": Vector2(1.25, 1.0),
	"enemy_eye": Vector2(-5.0, -1.0),
	"dizzy": Vector2(1.25, 1.0),
	"dizzy_eye": Vector2(-5.0, -1.0),
	"shot": Vector2(1.25, 1.0),
	"shot_eye": Vector2(-5.0, -1.0),
	"sunny": Vector2(1.25, 1.0),
	"sunny_eye": Vector2(-5.0, -1.0),
	"ink": Vector2(1.25, 1.0),
	"ink_eye": Vector2(-5.0, -1.0),
	"bob": Vector2(1.25, 1.0),
	"bob_eye": Vector2(-5.0, -1.0),
	
	"likelyhood": Vector2(-1.25, 0.0),
	"dopplegambler": Vector2(-1.25, 0.0)
}

const sprite_directions : Dictionary = {
	"pellet": 31.0,
	"greatsword": 31.0,
	"bazooka": 31.0,
	"clutch": 31.0,
	"bubble": 31.0,
	"shock": 31.0,
	"trail": 31.0,
	
	"enemy": 28.3,
	"enemy_eye": 26.5,
	"dizzy": 28.3,
	"dizzy_eye": 26.5,
	"shot": 28.3,
	"shot_eye": 26.5,
	"sunny": 28.3,
	"sunny_eye": 26.5,
	"ink": 28.3,
	"ink_eye": 26.5,
	"bob": 28.3,
	"bob_eye": 26.5,
	
	"likelyhood": 31.0,
	"dopplegambler": 31.0,
}

func if_pressed(func_name : String, eye_name : String) -> void:
	if func_name != "fah":
		indicator.texture = load(sprite_paths[func_name])
		indicator.scale = sprite_scales[func_name]
		indicator.position = sprite_positions[func_name]
		indicator.global_rotation_degrees = sprite_directions[func_name]
		
		item_label.text = "[wave]" + func_name + "[/wave]"
		if func_name == "shot":
			item_label.text = "[wave]" + "Shot" + "[/wave]"
		type_label.text = "[wave]" + "Type: " + types[func_name] + "[/wave]"
		desc_label.text = "[wave]" + descs[func_name] + "[/wave]"
		
		if eye_name != "":
			indicator_eye.visible = true
			indicator_eye.texture = load(sprite_paths[eye_name])
			indicator_eye.scale = sprite_scales[eye_name]
			indicator_eye.position = sprite_positions[eye_name]
			indicator_eye.global_rotation_degrees = sprite_directions[eye_name]
		else:
			indicator_eye.visible = false
	
