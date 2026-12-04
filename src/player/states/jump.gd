extends State


func _enter() -> void:
	entity.velocity.y = entity.current_stats.jump_velocity


func _update() -> void:
	entity.animation_player.play("jump")


func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta, Enums.Gravity.REGULAR)
	entity.handle_horizontal_movement(delta)
	
	# Double Jump
	if Input.is_action_just_pressed("jump") and entity.is_double_jump_available:
		change_state.emit(&"doublejump")
		return
	
	# Dash
	if Input.is_action_just_pressed("dash") and entity.is_dash_available:
		change_state.emit(&"dash")
		return
	
	# Attack
	if Input.is_action_just_pressed("attack"):
		if entity.current_mode == Enums.Mode.MELEE:
			change_state.emit(&"meleeattack")
		return
	
	# Fall
	if not entity.is_on_floor() and entity.velocity.y >= 0:
		change_state.emit(&"fall")

func _exit() -> void:
	entity.stop_sound()
