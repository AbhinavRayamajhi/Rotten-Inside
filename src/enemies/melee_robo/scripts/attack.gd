extends State


func _enter() -> void:
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Attack_1.png")


func _update() -> void:
	entity.animation_player.play("attack_1")


func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta);
