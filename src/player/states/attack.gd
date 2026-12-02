extends State

var prev_velocity_x : float = 0.0

func _enter() -> void:
	prev_velocity_x = entity.velocity.x
	entity.animation_player.play("melee_attack")
	await entity.animation_player.animation_finished
	
	if entity.is_on_floor():
		change_state.emit(&"idle")
	else:
		change_state.emit(&"fall")
	

func _physics_update(delta: float) -> void:
	entity.velocity.y = 0
	entity.velocity.x = 0
	

func _exit() -> void:
	if not entity.is_on_floor():
		entity.velocity.x = prev_velocity_x
	entity.hit_box.set_deferred(&"monitorable", false)
