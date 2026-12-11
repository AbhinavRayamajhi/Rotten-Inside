extends Node2D


func _on_ranged_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Ranged Attack : Right Click & Aim\nRelease to Fire\nOnly on ground", true)


func _on_ranged_body_exited(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("", false)
