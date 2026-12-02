extends State


func _enter() -> void:
	entity.velocity.x = 0
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Attack_1.png")
	entity.animation_player.play("attack_1")

func _physics_update(delta: float) -> void:
	entity.apply_gravity(delta);


func _exit() -> void:
	entity.attack_hit_box.set_deferred(&"monitorable", false)
