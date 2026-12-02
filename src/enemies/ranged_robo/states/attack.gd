extends State


func _enter() -> void:
	# Increase hitbox till where the ray ended
	entity.detection_ray.change_hitbox_to_laser(entity.hit_box, entity.hit_collision)
	
	entity.tracking_timer = 0.0
	entity.animation_player.play("attack_1")


func _exit() -> void:
	entity.laser_line.visible = false
	entity.hit_box.set_deferred(&"monitorable", false)
