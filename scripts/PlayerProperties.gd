extends Node

var attack_dir := {
	"primary": "pellet",
	"secondary": "",
	"mobility": ""
}

var rarity_dir := {
	"pellet": "common",
	"greatsword": "uncommon",
	"clutch": "uncommon",
	"shock": "common",
	"trail": "rare"
}

var weapon_properties_dir := {
	"pellet": "primary",
	"greatsword": "primary",
	"clutch": "secondary",
	"shock": "mobility",
	"trail": "mobility"
}

var rarity_price_dir := {
	"common": 3,
	"uncommon": 8,
	"rare": 10,
	"epic": 15,
	"legendary": 20
}

var weapon_sprite_path := {
	"pellet": "res://assets/player/attacks/slime_pellet.png",
	"greatsword": "res://assets/player/attacks/greatsword.png",
	"clutch": "res://assets/player/attacks/slime_clutch_firstframe.png",
	"shock": "res://assets/player/attacks/slime_shockwave.png",
	"trail": "res://assets/enemys/ink/trail.png"
}

var weapon_list := ["pellet", "greatsword", "clutch", "shock", "trail"]


var game_paused := false
