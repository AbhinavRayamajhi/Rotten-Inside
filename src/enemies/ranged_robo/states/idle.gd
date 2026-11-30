extends State


func _update() -> void:
	entity.animation_player.play("idle")


func _physics_update(delta: float) -> void:
	if entity.can_see_player():
		change_state.emit(&"tracking")
