extends Enemy

@onready var state_manager: StateManager = $StateManager
@onready var detection_ray: RayCast2D = $DetectionRay
@onready var pivot: Node2D = $Pivot

@export var speed : float = 300.0
@export var attack_range : float = 60.0
@export var detection_range : float = 500.0


func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		return


func _on_hurt_box_area_entered(area: Area2D) -> void:
	lose_health(player.current_stats.damage)
	print(health)
	var dir:= (global_position - area.global_position).normalized()
	apply_knockback(dir)
	state_manager.current_state.change_state.emit(&"hurt")


func can_see_player() -> bool:
	var distance = global_position.distance_to(player.global_position)
	if distance > detection_range:
		return false
	
	detection_ray.target_position = to_local(player.global_position)
	detection_ray.force_raycast_update()
	return detection_ray.get_collider() == player
