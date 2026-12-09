extends State


func _enter() -> void:
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Hurt.png")
	entity.animation_player.play("hurt")
	
	# Death
	if entity.health <= 0:
		entity.velocity.x = 0
		entity.velocity.y = 0
		entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Dead.png")
		entity.animation_player.play("death")
		await entity.animation_player.animation_finished
		entity.queue_free()
	
	await entity.animation_player.animation_finished
	change_state.emit(&"charge")

func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta);
	entity.velocity.x = move_toward(entity.velocity.x, 0, Constants.DECELERATION * delta)
