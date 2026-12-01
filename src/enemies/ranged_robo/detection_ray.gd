extends RayCast2D

var radius : float = 45.0
@export var entity : CharacterBody2D 

func _physics_process(_delta: float) -> void:
	if entity.tracking_timer >= 0:
		queue_redraw()

func _draw() -> void:
	if entity.tracking_timer <= 0:
		return
	var end_point := to_local(get_collision_point()) if is_colliding() else target_position
	draw_line(target_position.normalized() * radius, end_point, Color.RED, 2.0)
