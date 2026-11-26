extends Enemy

@export var speed : float = 400.0
@export var player : CharacterBody2D


func _ready() -> void:
	health = 800


func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		return


func _on_hurt_box_area_entered(area: Area2D) -> void:
	if is_instance_valid(player):
		lose_health(player.current_stats.damage)
