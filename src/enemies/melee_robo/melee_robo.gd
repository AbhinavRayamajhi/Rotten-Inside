extends Enemy

@onready var pivot: Node2D = $Pivot
@onready var attack_hit_box: Area2D = $Pivot/AttackHitBox
@onready var hurt_box: Area2D = $HurtBox
@onready var contact_hit_box: Area2D = $ContactHitBox

@export var speed : float = 300.0
@export var attack_range : float = 60.0
@export var charge_distance : float = 30.0


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		return


func _on_hurt_box_area_entered(area: Area2D) -> void:
	lose_health(player.current_stats.damage)
	var dir:= (global_position - area.global_position).normalized()
	apply_knockback(dir)
	state_manager.current_state.change_state.emit(&"hurt")
