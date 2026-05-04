extends Node

var attack_dir := {
	"primary": "pellet",
	"secondary": "",
	"mobility": ""
}

var voucher_dir := {
	1: "",
	2: "",
	3: ""
}

const rarity_dir := {
	"pellet": "common",
	"greatsword": "uncommon",
	"bazooka": "rare",
	"clutch": "uncommon",
	"shock": "rare",
	"trail": "uncommon",
	"likelyhood": "legendary"
}

const weapon_properties_dir := {
	"pellet": "primary",
	"greatsword": "primary",
	"bazooka": "primary",
	"clutch": "secondary",
	"shock": "mobility",
	"trail": "mobility"
}

const rarity_price_dir := {
	"common": 3,
	"uncommon": 8,
	"rare": 10,
	"epic": 15,
	"legendary": 20
}

const item_sprite_path := {
	"pellet": "res://assets/player/attacks/slime_pellet.png",
	"greatsword": "res://assets/player/attacks/greatsword.png",
	"clutch": "res://assets/player/attacks/slime_clutch_firstframe.png",
	"shock": "res://assets/player/attacks/slime_shockwave.png",
	"trail": "res://assets/enemys/ink/trail.png",
	"likelyhood": "res://assets/misc/vouchers/likelyhood.png",
	"bazooka": "res://assets/player/attacks/bazooka_launcher.png"
}

const weapon_scene_path := {
	"pellet": "res://scenes/global attacks/pellet_shooter.tscn",
	"greatsword": "res://scenes/player stuff/attacks/greatsword.tscn",
	"clutch": "res://scenes/player stuff/attacks/slimeclutch_player.tscn",
	"shock": "res://scenes/player stuff/attacks/shockwave_player.tscn",
	"trail": "res://scenes/player stuff/attacks/trail_player.tscn",
	"bazooka": "res://scenes/player stuff/attacks/bazooka_launcher.tscn"
}

const voucher_sprite_path := {
	"likelyhood": "res://assets/misc/vouchers/likelyhood.png"
}

const weapon_list := ["pellet", "greatsword", "clutch", "shock", "trail", "bazooka"]
const voucher_list := ["likelyhood", "likelyhood", "likelyhood", "likelyhood", "likelyhood"]

var game_paused := false
