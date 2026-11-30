extends State


func _enter() -> void:
	entity.animation_player.play("attack")
	await entity.animation_player.animation_finished
	if entity.can_see_player():
		change_state.emit(&"tracking")
	else:
		change_state.emit(&"idle")
