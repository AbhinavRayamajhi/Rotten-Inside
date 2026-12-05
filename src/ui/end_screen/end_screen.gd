extends Control


func _ready() -> void:
	AudioManager.play_music(preload("res://src/audio/music/freesound_community-creepy-outro-sound-effect-82367.mp3"))


# Signals
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://src/ui/main_menu/main_menu.tscn")
