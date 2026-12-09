extends State


func _enter() -> void:
	entity.velocity = Vector2.ZERO


func _physics_update(_delta: float) -> void:
	entity.velocity = Vector2.ZERO
