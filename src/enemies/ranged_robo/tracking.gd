extends State


func _enter() -> void:
	entity.tracking_timer = entity.track_time

func _update() -> void:
	entity.animation_player.play("tracking")


func _physics_update(delta: float) -> void:
	entity.tracking_timer -= delta
	if entity.tracking_timer <= 0:
		change_state.emit(&"attack")
