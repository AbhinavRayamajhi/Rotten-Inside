extends StaticBody2D

@export var req_key : int 
@export var door_id : int

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var player_near : bool = false
var showing_locked : bool = false


func _ready() -> void:
	if Global.doors_opened.has(door_id):
		queue_free()


func _process(_delta: float) -> void:
	if player_near and Input.is_action_just_pressed("interact"):
		try_unlock()


func _on_interact_area_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Press W to interact\nwith door", true)
		player_near = true


func _on_interact_area_body_exited(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("", false)
		player_near = false


func try_unlock() -> void:
	if showing_locked:
		return
	
	var has_key : bool = (req_key == 1 and Global.has_first_key) or (req_key == 2 and Global.has_second_key)
	
	if has_key:
		Global.doors_opened.append(door_id)
		animation_player.play("open")
		AudioManager.play_ui(preload("res://src/door/door_opened.mp3"))
		await animation_player.animation_finished
		queue_free()
	else:
		showing_locked = true
		AudioManager.play_ui(preload("res://src/door/door_locked.mp3"))
		Events.tutorial_triggered.emit("Door is locked\nRequires Key No.%d" % req_key, true)
		
		await get_tree().create_timer(2.0).timeout
		
		Events.tutorial_triggered.emit("", false)
		showing_locked = false
