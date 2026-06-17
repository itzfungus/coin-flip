extends Node


@export_category("base_player constants")
@export var base_player_max_health := 5.0
@export var base_player_speed := 600.0
@onready var base_player_health := Stats.player_max_health

@export_category("base_player variables")
@export var base_player_base_damage := 0.0
@export var base_player_base_knockback := 0.0


@export_category("base_player pellet constants")
@export var base_player_pellet_speed := 100.0
@export var base_player_pellet_range := 600
@export var base_player_pellet_damage := 0.5
@export var base_player_pellet_knockback := 0.0


@export_category("base_player slime clutch constants")
@export var base_player_clutch_damage := 1.0
@export var base_player_clutch_knockback := 8.0


@export_category("base_player shockwave constants")
@export var base_player_shockwave_damage := 1.0
@export var base_player_shockwave_knockback := 19.0


@export_category("base_player greatsword constants")
@export var base_player_greatsword_damage := 1.0
@export var base_player_greatsword_knockback := 19.0


@export_category("base_player trail constants")
@export var base_player_trail_damage := 0.5
@export var base_player_trail_knockback := 0.0
@export var base_player_trail_duration := 100.0
@export var base_player_trail_duration_cost := 0.5


@export_category("base_player bazooka constants")
@export var base_player_bazooka_damage := 1.0
@export var base_player_bazooka_knockback := 19.0


@export_category("base_enemy constant variables")
@export var base_enemy_slime_speed = 300.0
#@export var base_enemy_slime_health := 2.0

@export_category("base_enemy pellet constants")
@export var base_enemy_pellet_speed := 100.0
@export var base_enemy_pellet_range := 600
@export var base_enemy_pellet_damage := 0.5
@export var base_enemy_pellet_knockback := 0.0



@export_category("base_dizzy constant variables")
#@export var base_enemy_dizzy_health := 2.0
@export var base_enemy_dizzy_speed = 300.0

@export_category("base_dizzy pellet constants")
@export var base_dizzy_pellet_speed := 100.0
@export var base_dizzy_pellet_range := 600
@export var base_dizzy_pellet_damage := 0.5
@export var base_dizzy_pellet_knockback := 0.0



@export_category("base_sunny constant variables")
@export var base_sunny_slime_speed = 300.0
#@export var base_sunny_slime_health := 2.0


@export_category("base_sunny pellet constants")
@export var base_sunny_pellet_speed := 100.0
@export var base_sunny_pellet_range := 600
@export var base_sunny_pellet_damage := 0.5
@export var base_sunny_pellet_knockback := 0.0



@export_category("base_shot constant variables")
@export var base_shot_slime_speed = 300.0
#@export var base_shot_slime_health := 2.0

@export_category("base_shot pellet constants")
@export var base_shot_pellet_speed := 100.0
@export var base_shot_pellet_range := 600
@export var base_shot_pellet_damage := 0.5
@export var base_shot_pellet_knockback := 0.0

@export_category("base_ink constant variables")
@export var base_enemy_ink_speed = 500.0
#@export var base_enemy_ink_health := 2.0

@export_category("base_ink trail constants")
@export var base_ink_trail_speed := 100.0
@export var base_ink_trail_range := 600
@export var base_ink_trail_damage := 0.5
@export var base_ink_trail_knockback := 0.0







@export_category("player constants")
@export var player_max_health := 5.0
@export var player_speed := 600.0
@onready var player_health := Stats.player_max_health

@export_category("player variables")
@export var player_base_damage := 0.0
@export var player_base_knockback := 0.0



@export_category("player coin variables")
@export var coin_chance_buff := 50
@export var coin_chance_debuff := 50

var coin_status := 0 # 0 not flipped, -1 debuff, 1 buff 



@export_category("player pellet constants")
@export var player_pellet_speed := 130.0
@export var player_pellet_range := 600
@export var player_pellet_damage := 0.5
@export var player_pellet_knockback := 0.0


@export_category("player slime clutch constants")
@export var player_clutch_damage := 1.0
@export var player_clutch_knockback := 8.0


@export_category("player shockwave constants")
@export var player_shockwave_damage := 1.0
@export var player_shockwave_knockback := 19.0
@export var player_shockwave_attackspeed := 500.0


@export_category("player greatsword constants")
@export var player_greatsword_damage := 1.0
@export var player_greatsword_knockback := 19.0


@export_category("player trail constants")
@export var player_trail_damage := 0.5
@export var player_trail_knockback := 0.0
@export var player_trail_duration := 100.0
@export var player_trail_duration_cost := 5.0


@export_category("player bazooka constants")
@export var player_bazooka_damage := 1.0
@export var player_bazooka_knockback := 19.0


@export_category("enemy constant variables")
@export var enemy_slime_speed = 300.0
#@export var enemy_slime_health := 2.0

@export_category("enemy pellet constants")
@export var enemy_pellet_speed := 100.0
@export var enemy_pellet_range := 600
@export var enemy_pellet_damage := 0.5
@export var enemy_pellet_knockback := 0.0



@export_category("dizzy constant variables")
#@export var enemy_dizzy_health := 2.0
@export var enemy_dizzy_speed = 300.0

@export_category("dizzy pellet constants")
@export var dizzy_pellet_speed := 100.0
@export var dizzy_pellet_range := 600
@export var dizzy_pellet_damage := 0.5
@export var dizzy_pellet_knockback := 0.0



@export_category("sunny constant variables")
@export var sunny_slime_speed = 300.0
#@export var sunny_slime_health := 2.0


@export_category("sunny pellet constants")
@export var sunny_pellet_speed := 100.0
@export var sunny_pellet_range := 600
@export var sunny_pellet_damage := 0.5
@export var sunny_pellet_knockback := 0.0



@export_category("shot constant variables")
@export var shot_slime_speed = 300.0
#@export var shot_slime_health := 2.0

@export_category("shot pellet constants")
@export var shot_pellet_speed := 100.0
@export var shot_pellet_range := 600
@export var shot_pellet_damage := 0.5
@export var shot_pellet_knockback := 0.0

@export_category("ink constant variables")
@export var enemy_ink_speed = 550.0
#@export var enemy_ink_health := 2.0

@export_category("ink trail constants")
@export var ink_trail_speed := 100.0
@export var ink_trail_range := 600
@export var ink_trail_damage := 0.5
@export var ink_trail_knockback := 0.0


@export_category("bob constant variables")
@export var bob_slime_speed = 250.0

@export_category("bob pellet constants")
@export var bob_pellet_speed := 100.0
@export var bob_pellet_range := 600
@export var bob_pellet_damage := 1.0
@export var bob_pellet_knockback := 0.0

@export_category("bob slime clutch constants")
@export var bob_clutch_damage := 1.5
@export var bob_clutch_knockback := 8.0

@export_category("doodoo bird constants")
@export var doodoo_slime_speed = 250.0
@export var doodoo_healing_amount := -0.5

@export var ui_coin_speed := 1
