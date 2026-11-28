extends State


func _enter() -> void:
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Walk.png")


func _update() -> void:
	entity.animation_player.play("walk")


func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta);
	
	if not entity.can_see_player():
		change_state.emit(&"idle")
		return
	
	var difference = entity.player.global_position.x - entity.global_position.x
	
	if abs(difference) > 5.0:
		var direction = sign(difference)
		entity.velocity.x = direction * entity.speed
		entity.pivot.scale.x = direction 
	else:
		entity.velocity.x = 0
	
	if entity.global_position.distance_to(entity.player.global_position) <= entity.attack_range:
		change_state.emit(&"attack1")
