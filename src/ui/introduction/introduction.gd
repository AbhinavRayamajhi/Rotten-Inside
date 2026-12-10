extends Control


func _ready() -> void:
	await Loading.fade_in()


func _on_continue_pressed() -> void:
	await Loading.fade_out()
	get_tree().change_scene_to_file("res://src/main/main.tscn")
