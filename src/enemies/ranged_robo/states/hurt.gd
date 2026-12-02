extends State


func _enter() -> void:
	entity.tracking_timer = 0.0
	entity.animation_player.play("hurt")
	
	# Death
	if entity.health <= 0:
		entity.velocity.x = 0
		entity.velocity.y = 0
		entity.animation_player.play("death")
		await entity.animation_player.animation_finished
		entity.queue_free()
