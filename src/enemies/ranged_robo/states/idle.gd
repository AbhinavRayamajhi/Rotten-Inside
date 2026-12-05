extends State


func _enter() -> void:
	entity.tracking_timer = 0.0
	entity.stop_sound()


func _update() -> void:
	entity.animation_player.play("idle")


func _physics_update(delta: float) -> void:
	entity.sprite_2d.rotation = move_toward(entity.sprite_2d.rotation, 0, entity.rotate_speed * delta)
	entity.collision_box.rotation = move_toward(entity.collision_box.rotation, 0, entity.rotate_speed * delta)
	if entity.can_see_player():
		change_state.emit(&"tracking")
 
