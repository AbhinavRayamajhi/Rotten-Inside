extends State


func _enter() -> void:
	entity.tracking_timer = 0.0


func _update() -> void:
	entity.animation_player.play("idle")


func _physics_update(delta: float) -> void:
	if entity.can_see_player():
		change_state.emit(&"tracking")
