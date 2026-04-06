extends StaticBody2D

@onready var option_one := str(PlayerProperties.weapon_list.pick_random())
@onready var option_two := str(PlayerProperties.weapon_list.pick_random())

func _ready() -> void:
	if option_two == option_one:
		option_two = str(PlayerProperties.weapon_list.pick_random())
	print(option_one)
	button_update()
	

func button_update():
	%shop_option_sprite_1.texture = load(PlayerProperties.weapon_sprite_path[option_one])
	%shop_price_label_1.text = "G" + str(PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_one]])
	%shop_option_sprite_2.texture = load(PlayerProperties.weapon_sprite_path[option_two])
	%shop_price_label_2.text = "G" + str(PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_two]])
	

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
		Scores.gambs -= PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_one]]
		PlayerProperties.attack_dir[PlayerProperties.weapon_properties_dir[option_one]] = option_one
	


func _on_shop_option_2_pressed() -> void:
	if Scores.gambs >= PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_two]]:
		Scores.gambs -= PlayerProperties.rarity_price_dir[PlayerProperties.rarity_dir[option_two]]
		PlayerProperties.attack_dir[PlayerProperties.weapon_properties_dir[option_two]] = option_two
	


func _on_reroll_pressed() -> void:
	if Scores.gambs >= 25:
		Scores.gambs -= 25
		option_one = str(PlayerProperties.weapon_list.pick_random())
		option_two = str(PlayerProperties.weapon_list.pick_random())
		button_update()
	
