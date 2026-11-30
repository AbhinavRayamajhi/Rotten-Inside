@tool
extends Area2D

@export var to_scene_path : String 
@export var to_scene_spawn : String
@export var end_point : Vector2:
	set(value):
		end_point = value
		update_end_point()

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	update_end_point()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.scene_change_requested.emit(to_scene_path, to_scene_spawn)


func update_end_point() -> void:
	if not is_node_ready():
		await ready
	collision_shape_2d.shape.b = end_point
