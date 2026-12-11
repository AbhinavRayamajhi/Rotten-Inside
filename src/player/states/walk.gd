extends State


func _enter() -> void:
	entity.is_double_jump_available = true


func _update() -> void:
	entity.animation_player.play("walk")


func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta, Enums.Gravity.REGULAR)
	entity.handle_horizontal_movement(delta)
	
	# Jump
	if Input.is_action_just_pressed("jump"):
		change_state.emit(&"jump")
		return
	
	# Dash
	if Input.is_action_just_pressed("dash") and entity.is_dash_available:
		change_state.emit(&"dash")
		return
	
	# Laser Attack
	if Global.player_laser_available && Input.is_action_just_pressed("laser_attack"):
		if entity.current_mode == Enums.Mode.MELEE:
			change_state.emit(&"rangedattack")
		return
	
	# Attack
	if Input.is_action_just_pressed("attack"):
		if entity.current_mode == Enums.Mode.MELEE:
			change_state.emit(&"meleeattack")
		return
	
	# Fall
	if not entity.is_on_floor():
		change_state.emit(&"fall")
		return
	
	# Idle
	if entity.velocity.x == 0:
		change_state.emit(&"idle")


func _exit() -> void:
	entity.stop_sound()
