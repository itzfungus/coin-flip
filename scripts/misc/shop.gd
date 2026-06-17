extends StaticBody2D

@onready var player: CharacterBody2D = $"../player"
@onready var shop_option_sprite_1: Sprite2D = %shop_option_sprite_1
@onready var shop_price_label_1: Label = %shop_price_label_1
@onready var shop_option_sprite_2: Sprite2D = %shop_option_sprite_2
@onready var shop_price_label_2: Label = %shop_price_label_2
@onready var safe_zone_timer: Timer = $safe_zone_timer
@onready var safe_zone_hitbox: CollisionShape2D = $safe_zone/safe_zone_hitbox
@onready var safe_zone_cooldown: Timer = $safe_zone_cooldown
@onready var safe_zone_sprite: Sprite2D = $Sprite2D/safe_zone_sprite

var option_one : String
var option_one_type : String
var option_two : String
var option_two_type : String

var safe_zone_active := true

func randomize_option_types() -> void:
	var random_one = randi_range(0,100)
	var random_two = randi_range(0,100)
	
	if random_one <= 50:
		option_one_type = "weapon"
	elif random_one <= 100:
		option_one_type = "voucher"
	
	if random_two <= 50:
		option_two_type = "weapon"
	elif random_two <= 100:
		option_two_type = "voucher"

func randomize_option(option: String) -> void:
	if option == "one":
		if option_one_type == "weapon":
			option_one = str(PlayerProperties.weapon_list.pick_random())
		elif option_one_type == "voucher":
			option_one = str(PlayerProperties.voucher_list.pick_random())
	elif option == "two":
		if option_two_type == "weapon":
			option_two = str(PlayerProperties.weapon_list.pick_random())
		elif option_two_type == "voucher":
			option_two = str(PlayerProperties.voucher_list.pick_random())
			

func randomize_whole_option(option: String) -> void:
	randomize_option_types()
	randomize_option(option)

func _ready() -> void:
	randomize_whole_option("one")
	randomize_whole_option("two")
	
	button_update()
	

func button_update():
	shop_option_sprite_1.texture = load(PlayerProperties.item_sprite_path[option_one])
	shop_option_sprite_2.texture = load(PlayerProperties.item_sprite_path[option_two])
	
	shop_price_label_1.text = "G" + str(PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_one]])
	shop_price_label_2.text = "G" + str(PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_two]])
	

func _process(_delta: float) -> void:
	if Stats.player_health == 0:
		queue_free()
	
	if not safe_zone_active:
		safe_zone_sprite.visible = false
		safe_zone_hitbox.disabled = true
	if safe_zone_active:
		safe_zone_sprite.visible = true
		safe_zone_hitbox.disabled = false

func _on_dice_pressed() -> void:
	if Scores.points >= 25:
		Scores.points -= 25
		var random = randi_range(1, 6)
		
		if random == 1:
			%dice_sprite.texture = load("res://assets/misc/shop/dice_one.png")
		elif random == 2:
			%dice_sprite.texture = load("res://assets/misc/shop/dice_two.png")
		elif random == 3:
			%dice_sprite.texture = load("res://assets/misc/shop/dice_three.png")
		elif random == 4:
			%dice_sprite.texture = load("res://assets/misc/shop/dice_four.png")
		elif random == 5:
			%dice_sprite.texture = load("res://assets/misc/shop/dice_five.png")
		elif random == 6:
			%dice_sprite.texture = load("res://assets/misc/shop/dice_six.png")
		
		Scores.gambs += random
	


func _on_shop_option_1_pressed() -> void:
	if Scores.gambs >= PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_one]]:
		if option_one_type == "weapon" and option_one not in PlayerProperties.voucher_list:
			if PlayerProperties.attack_dir["primary"] != option_one and PlayerProperties.attack_dir["secondary"] != option_one and PlayerProperties.attack_dir["mobility"] != option_one:
				player.set_weapon(PlayerProperties.weapon_properties_dir[option_one], option_one)
				PlayerProperties.attack_dir[PlayerProperties.weapon_properties_dir[option_one]] = option_one 
		if option_one_type == "voucher" and option_one not in PlayerProperties.weapon_list:
			if PlayerProperties.voucher_dir[1] == "":
				PlayerProperties.voucher_dir[1] = option_one
			elif PlayerProperties.voucher_dir[2] == "":
				PlayerProperties.voucher_dir[2] = option_one
			elif PlayerProperties.voucher_dir[3] == "":
				PlayerProperties.voucher_dir[3] = option_one
		
		Scores.gambs -= PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_one]]
	


func _on_shop_option_2_pressed() -> void:
	if Scores.gambs >= PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_two]]:
		if option_two_type == "weapon" and option_two not in PlayerProperties.voucher_list:
			if PlayerProperties.attack_dir["primary"] != option_two and PlayerProperties.attack_dir["secondary"] != option_two and PlayerProperties.attack_dir["mobility"] != option_two:
				player.set_weapon(PlayerProperties.weapon_properties_dir[option_two], option_two)
				PlayerProperties.attack_dir[PlayerProperties.weapon_properties_dir[option_two]] = option_two
		if option_two_type == "voucher" and option_two not in PlayerProperties.weapon_list:
			if PlayerProperties.voucher_dir[1] == "":
				PlayerProperties.voucher_dir[1] = option_two
			elif PlayerProperties.voucher_dir[2] == "":
				PlayerProperties.voucher_dir[2] = option_two
			elif PlayerProperties.voucher_dir[3] == "":
				PlayerProperties.voucher_dir[3] = option_two
		
		Scores.gambs -= PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_two]]
	


func _on_reroll_pressed() -> void:
	if Scores.gambs >= 25:
		Scores.gambs -= 25
		randomize_whole_option("one")
		randomize_whole_option("two")
		button_update()
	


func _on_safe_zone_body_entered(body: Node2D) -> void:
	if safe_zone_active:
		body.take_damage(0.0, 1.0)


func _on_safe_zone_scanner_body_entered(_body: Node2D) -> void:
	safe_zone_timer.start()


func _on_safe_zone_scanner_body_exited(_body: Node2D) -> void:
	if not safe_zone_active:
		safe_zone_cooldown.start()


func _on_safe_zone_timer_timeout() -> void:
	safe_zone_active = false


func _on_safe_zone_cooldown_timeout() -> void:
	safe_zone_active = true
