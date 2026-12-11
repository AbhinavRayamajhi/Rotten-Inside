extends State


func _enter() -> void:
	entity.velocity.x = 0
	entity.animation_player.play("laser_charge")
	entity.laser_tracking = true


func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta, Enums.Gravity.REGULAR)
	
	if entity.laser_firing:
		return
	
	if Input.is_action_pressed("laser_attack"):
		mouse_aim();
	else:
		entity.laser_tracking = false
		entity.laser_firing = true
		entity.laser_ray.change_hitbox_to_laser(entity.laser_hit_box, entity.laser_collision)
		#set_laser_to_mouse();
		entity.animation_player.play("laser_release")
		await entity.animation_player.animation_finished
		change_state.emit(&"idle")


func _exit() -> void:
	entity.laser_tracking = false
	entity.laser_firing = false
	entity.laser_line.visible = false
	entity.aura.visible = false
	entity.laser_hit_box.set_deferred(&"monitorable", false)
	entity.laser_ray.queue_redraw()
	entity.stop_sound()


func mouse_aim() -> void:
	var mouse_pos = entity.get_global_mouse_position()
	entity.laser_ray.target_position = entity.to_local(mouse_pos)
