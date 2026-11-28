extends State


func _enter() -> void:
	entity.velocity.x = 0;
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Idle.png")


func _update() -> void:
	entity.animation_player.play("idle")


func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta);
	
	if entity.can_see_player():
		change_state.emit(&"chase")
