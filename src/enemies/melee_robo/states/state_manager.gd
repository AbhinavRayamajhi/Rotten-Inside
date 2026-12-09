extends StateManager

func _ready() -> void:
	entity.animation_player.animation_finished.connect(_on_animation_finished)
	super._ready()


func _on_animation_finished(anim_name: StringName) -> void:
	
	if anim_name != &"attack_1":
		return
	
	if current_state.name != "Attack1":
		return
	
	if entity.can_see_player():
		current_state.change_state.emit(&"chase")
	else:
		current_state.change_state.emit(&"idle")
