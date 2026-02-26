extends Node2D

func spawn_mob():
	var new_mob
	
	var random_int = randi_range(0, 100)
	
	if random_int <= 20:
		new_mob = preload("res://scenes/enemys/mobs/dizzy_slime.tscn").instantiate()
	elif random_int <= 40:
		new_mob = preload("res://scenes/enemys/mobs/sunny_slime.tscn").instantiate()
	elif random_int <= 60:
		new_mob = preload("res://scenes/enemys/mobs/shot_slime.tscn").instantiate()
	elif random_int <= 80:
		new_mob = preload("res://scenes/enemys/mobs/enemy_slime.tscn").instantiate()
	elif random_int <= 100:
		new_mob = preload("res://scenes/enemys/mobs/enemy_ink.tscn").instantiate()
	
	
	%PathFollow2D.progress_ratio = randf()
	new_mob.global_position = %PathFollow2D.global_position
	add_child(new_mob)
	

func _ready() -> void:
	spawn_mob()

func _on_timer_timeout() -> void:
	spawn_mob()


func _on_player_restart_game() -> void:
	get_tree().reload_current_scene()
	Stats.player_max_health = 1.0
	Stats.player_health = Stats.player_max_health
	Stats.player_speed = 600.0
	Stats.coin_chance_buff = 50
	Stats.coin_chance_debuff = 50
	Stats.coin_status = 0
	
