extends State


func _enter() -> void:
	entity.tracking_timer = entity.track_time
	entity.play_sound(preload("res://src/audio/enemies/missile_lock.mp3"))

func _update() -> void:
	entity.animation_player.play("tracking")


func _physics_update(_delta: float) -> void:
	if entity.tracking_timer <= 0:
		change_state.emit(&"attack1")
	
	if not entity.can_see_player():
		change_state.emit(&"idle")
		
	# Rotate sprite based on aim direction
	var aim_angle = entity.detection_ray.target_position.angle()
	entity.sprite_2d.rotation = aim_angle
	entity.collision_box.rotation = aim_angle
