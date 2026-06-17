extends Node

var pellet_type = "enemy"
var last_scene : String

func any_voucher_is(called_voucher: String):
	if PlayerProperties.voucher_dir[1] == called_voucher or PlayerProperties.voucher_dir[2] == called_voucher or PlayerProperties.voucher_dir[3] == called_voucher:
		return true
	else:
		return false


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

const heavy_weapon_dir := {
	"pellet": false,
	"greatsword": true,
	"bazooka": true,
	"clutch": false,
	"bubble": true,
	"shock": false,
	"trail": false
}

const rarity_dir := {
	"likelyhood": "legendary",
	"dopplegambler": "legendary",
	"pellet": "common",
	"greatsword": "uncommon",
	"bazooka": "rare",
	"clutch": "uncommon",
	"bubble": "rare",
	"shock": "rare",
	"trail": "uncommon"
}

const weapon_properties_dir := {
	"pellet": "primary",
	"greatsword": "primary",
	"bazooka": "primary",
	"clutch": "secondary",
	"bubble": "secondary",
	"shock": "mobility",
	"trail": "mobility"
}

const rarity_price_dir := {
	"common": 5,
	"uncommon": 9,
	"rare": 14,
	"epic": 17,
	"legendary": 24
}

const item_sprite_path := {
	"likelyhood": "res://assets/misc/vouchers/likelyhood.png",
	"dopplegambler": "res://assets/misc/vouchers/doppelgambler.png",
	"pellet": "res://assets/player/attacks/slime_pellet.png",
	"greatsword": "res://assets/player/attacks/greatsword.png",
	"bazooka": "res://assets/player/attacks/bazooka_launcher.png",
	"clutch": "res://assets/player/attacks/slime_clutch_firstframe.png",
	"bubble": "res://assets/player/attacks/bubble_maker.png",
	"shock": "res://assets/player/attacks/slime_shockwave.png",
	"trail": "res://assets/enemys/ink/trail.png"
}

const weapon_scene_path := {
	"pellet": "res://scenes/global attacks/pellet_shooter.tscn",
	"greatsword": "res://scenes/player stuff/attacks/greatsword.tscn",
	"clutch": "res://scenes/player stuff/attacks/slimeclutch_player.tscn",
	"bubble": "res://scenes/player stuff/attacks/bubblemaker.tscn",
	"shock": "res://scenes/player stuff/attacks/shockwave_player.tscn",
	"trail": "res://scenes/player stuff/attacks/trail_player.tscn",
	"bazooka": "res://scenes/player stuff/attacks/bazooka_launcher.tscn"
}

const voucher_sprite_path := {
	"likelyhood": "res://assets/misc/vouchers/likelyhood.png",
	"dopplegambler": "res://assets/misc/vouchers/doppelgambler.png"
}

const weapon_list := ["pellet", "greatsword", "clutch", "shock", "trail", "bazooka", "bubble"]
const voucher_list := ["likelyhood", "dopplegambler"]

var game_paused := false
