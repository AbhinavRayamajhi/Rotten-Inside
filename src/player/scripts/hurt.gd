extends State


func _enter() -> void:
	entity.invincibility_timer = Constants.INVINCIBILITY_DURATION
	entity.is_invincible = true

func _update() -> void:
	if entity.current_health > 0:
		entity.animation_player.play("hurt")
	else:
		entity.animation_player.play("death")
		
