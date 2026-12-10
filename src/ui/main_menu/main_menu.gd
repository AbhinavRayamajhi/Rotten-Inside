extends Control


func _ready() -> void:
	AudioManager.play_music(preload("res://src/audio/music/sb_marchofmidnight(chosic.com).mp3"))


func _on_start_button_pressed() -> void:
	Global.reset_game()
	await Loading.fade_out()
	get_tree().change_scene_to_file("res://src/ui/introduction/introduction.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
