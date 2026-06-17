extends CanvasLayer

@onready var voucher_one: Sprite2D = $voucher_container/main/voucher_one
@onready var voucher_two: Sprite2D = $voucher_container/main/voucher_two
@onready var voucher_three: Sprite2D = $voucher_container/main/voucher_three


func get_voucher(called_voucher: int):
	return PlayerProperties.item_sprite_path[PlayerProperties.voucher_dir[called_voucher]]

func _process(_delta: float) -> void:
	
	if PlayerProperties.voucher_dir[1] != "":
		voucher_one.texture = load(get_voucher(1))
	if PlayerProperties.voucher_dir[2] != "":
		voucher_two.texture = load(get_voucher(2))
	if PlayerProperties.voucher_dir[3] != "":
		voucher_three.texture = load(get_voucher(3))
