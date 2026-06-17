extends Control

@onready var weapons: Node2D = $weapons
@onready var enemys: Node2D = $enemys
@onready var vouchers: Node2D = $vouchers


func _on_weapon_pressed() -> void:
	enemys.visible = false
	vouchers.visible = false
	weapons.visible = true
	
	


func _on_enemy_pressed() -> void:
	vouchers.visible = false
	weapons.visible = false
	enemys.visible = true
	
	


func _on_voucher_pressed() -> void:
	enemys.visible = false
	weapons.visible = false
	vouchers.visible = true
	
	
