extends State


func _enter() -> void:
	entity.velocity.x = 100;
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Walk.png")


func _update() -> void:
	entity.animation_player.play("walk")


func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta);
	
