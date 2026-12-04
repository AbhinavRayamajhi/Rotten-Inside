extends Node2D

@onready var music_player: AudioStreamPlayer = $MusicPlayer
@onready var ui_player: AudioStreamPlayer = $UIPlayer


func play_music(stream : AudioStream) -> void:
	if music_player.stream == stream and music_player.playing:
		return
	
	music_player.stream = stream
	music_player.play()


func stop_music() -> void:
	music_player.stop()


func play_ui(stream : AudioStream) -> void:
	ui_player.stream = stream
	ui_player.play()
