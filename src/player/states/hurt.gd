extends State


func _enter() -> void:
	entity.invincibility_timer = Constants.INVINCIBILITY_DURATION
	entity.is_invincible = true
	entity.play_sound(preload("res://src/audio/player/hurt.wav"))
	
	if entity.current_health <= 0:
		entity.velocity.x = 0
		entity.velocity.y = 0
		entity.animation_player.play("death")
		await entity.animation_player.animation_finished
		Events.player_died.emit()


	if entity.is_on_floor():
		change_state.emit.call_deferred(&"idle")
	else:
		change_state.emit.call_deferred(&"fall")
