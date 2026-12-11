extends Area2D

@export var key_number : int
@onready var sprite_2d: Sprite2D = $Sprite2D

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if key_number == 1:
			Global.has_first_key = true
			Global.player_laser_available = true
			Events.tutorial_triggered.emit("Key No.%d Found\nRange Mode Unlocked" % key_number, true)
		else:
			Global.has_second_key = true
			Events.tutorial_triggered.emit("Key No.%d Found" % key_number, true)
		
		AudioManager.play_ui(preload("res://src/key/key_pickup.mp3"))
		
		
		sprite_2d.visible = false
		await get_tree().create_timer(2.0).timeout
		
		Events.tutorial_triggered.emit("", false)
		queue_free()
