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
	draw_line(target_position.normalized() * radius, end_point, Color.WHITE, 2.0)


func change_hitbox_to_laser(hitbox_area : Area2D, hitbox_shape :CollisionShape2D) -> void:
	# Stretch the ray from the player's last tracked angle all the way to max range
	target_position = target_position.normalized() * entity.detection_range
	force_raycast_update()
	
	hitbox_area.rotation = target_position.angle()
	
	var end_dist: float = to_local(get_collision_point()).length() if is_colliding() else target_position.length()
	var length: float = max(0.0, end_dist - radius)
	
	(hitbox_shape.shape as RectangleShape2D).size.x = length
	hitbox_shape.position.x = radius + length * 0.5
	
	entity.laser_line.set_point_position(0, Vector2(radius, 0))
	entity.laser_line.set_point_position(1, Vector2(radius + length, 0))
