extends Enemy


@onready var collision_box: CollisionShape2D = $CollisionBox

@export var track_time : float 
var tracking_timer : float


func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		return
	if tracking_timer > 0:
		tracking_timer -= delta


func _on_hurt_box_area_entered(area: Area2D) -> void:
	lose_health(player.current_stats.damage)
	print(health)
	var dir:= (global_position - area.global_position).normalized()
	apply_knockback(dir)
	state_manager.current_state.change_state.emit(&"hurt")
