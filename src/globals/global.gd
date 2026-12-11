extends Node

var has_first_key = false
var has_second_key = false

var doors_opened : Array[int] = []

var player_laser_available = false

func reset_game() -> void :
	has_first_key = false
	has_second_key = false
	doors_opened.clear()
	player_laser_available = false
