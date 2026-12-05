extends Node2D


func _on_end_body_entered(body: Node2D) -> void:
	if body is Player:
		get_tree().change_scene_to_file("res://src/ui/end_screen/end_screen.tscn")
