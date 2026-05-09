extends Area2D

var travelled_distance : float
var move_permisson := true

@onready var hitbox: Area2D = $hitbox
@onready var hitboxshape: CollisionShape2D = $hitbox/hitboxshape
@onready var bazooka_hit_delay: Timer = $bazooka_hit_delay
@onready var player = $"."
@onready var damage = Stats.player_bazooka_damage
@onready var knockback = Stats.player_bazooka_knockback
@onready var onhit_particle: CPUParticles2D = $onhit_particle
@onready var slime_pellet: Sprite2D = $SlimePellet


func _physics_process(delta: float) -> void:
	if not PlayerProperties.game_paused:
		var direction := Vector2.RIGHT.rotated(rotation)
		if move_permisson:
			position += direction * Stats.player_pellet_speed * delta 
		
		travelled_distance += int(Stats.player_pellet_speed) * delta
		if travelled_distance > Stats.player_pellet_range:
			queue_free()
			travelled_distance = 0
	


func _on_area_entered(area: Area2D) -> void:
	queue_free()
	if area.has_method("take_damage"):
		area.take_damage(Stats.player_pellet_damage)
		queue_free()


func _on_impact_detector_body_entered(_body: Node2D) -> void:
	hitbox.collision_layer = 4 + 8
	hitbox.collision_mask = 8
	onhit_particle.emitting = true
	
	move_permisson = false
	bazooka_hit_delay.start()
	slime_pellet.visible = false
	

func _on_bazookahit_delay_timeout() -> void:
	queue_free()


func _on_hitbox_body_entered(body: Node2D) -> void:
	Stats.coin_status = 0
	if body.has_method("take_damage"):
		body.take_damage(Stats.player_greatsword_damage + Stats.player_base_damage, Stats.player_clutch_knockback)
