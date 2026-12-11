extends Enemy


@onready var collision_box: CollisionShape2D = $CollisionBox
@onready var hit_box: Area2D = $HitBox
@onready var hit_collision: CollisionShape2D = $HitBox/HitCollision
@onready var laser_line: Line2D = $HitBox/LaserLine

@export var track_time : float 
var tracking_timer : float

@export var rotate_speed : float 

func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		return
	tracking_timer -= delta


func _on_hurt_box_area_entered(_area: Area2D) -> void:
	lose_health(player.current_stats.damage)
	state_manager.current_state.change_state.emit(&"hurt")
