extends State


func _enter() -> void:
	entity.is_double_jump_available = true


func _update() -> void:
	entity.animation_player.play("idle")


func _physics_update(delta: float) -> void:
	
	entity.apply_gravity(delta, Enums.Gravity.REGULAR)
	entity.velocity.x = move_toward(entity.velocity.x, 0, Constants.DECELERATION * delta);
	
	# Jump
	if Input.is_action_just_pressed("jump") and entity.is_on_floor():
		change_state.emit(&"jump")
		return
	
	# Dash
	if Input.is_action_just_pressed("dash") and entity.is_dash_available:
		change_state.emit(&"dash")
		return
	
	# Laser Attack
	if Input.is_action_just_pressed("laser_attack"):
		if entity.current_mode == Enums.Mode.MELEE:
			change_state.emit(&"rangedattack")
		return
	
	# Attack
	if Input.is_action_just_pressed("attack"):
		if entity.current_mode == Enums.Mode.MELEE:
			change_state.emit(&"meleeattack")
		return
	
	# Walk
	if Input.get_axis("left", "right"):
		change_state.emit(&"walk")
		return
	
	# Fall
	if not entity.is_on_floor():
		change_state.emit(&"fall")


func _exit() -> void:
	entity.stop_sound()
