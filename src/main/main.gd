extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var camera: Camera2D = $Camera

var current_room : Node2D
var current_camera_limits : Rect2
var player_death_spawn : Vector2 
var changing_room : bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Events.scene_change_requested.connect(load_room, CONNECT_DEFERRED)
	Events.player_died.connect(player_respawn, CONNECT_DEFERRED)
	load_room("res://src/scenes/scene_1/scene_1.tscn", "new_game_spawn")


func load_room(path : String, spawn : String) -> void:
	if changing_room:
		return
	
	# To prevent spamming transitions from one room to another
	changing_room = true
	player.state_manager.on_state_change(&"transition")
	
	# Fade out the screen
	await Loading.fade_out()

	# Change out the old room for the new room
	var new_room = load(path).instantiate()
	self.add_child(new_room)
	move_child(new_room, 0)
	if current_room:
		current_room.queue_free()
	current_room = new_room
	
	# Set player spawn based on room specified spawn
	var player_spawn = new_room.get_node("Spawns/" + spawn)
	player.global_position = player_spawn.global_position
	player_death_spawn = player.global_position
	
	# Figure out the camera limits for the new room
	# For easy debugging
	if not current_room.has_node("CameraLimits"):
		push_error("Room: " + path + " is missing CameraLimits")
		
	var area = current_room.get_node("CameraLimits") as Area2D
	var collision_shape = area.get_node("CollisionShape2D")
	
	# Collision shape needs to be transformed from its local coordinates to the global cordinates
	# for proper camera limits
	current_camera_limits = collision_shape.global_transform * collision_shape.shape.get_rect()
	camera.set_limits(current_camera_limits)
	camera.set_target(player)
	
	await get_tree().process_frame
	await Loading.fade_in()
	
	player.state_manager.on_state_change(&"idle")
	player.animation_player.play("RESET") # Reset any effects visible
	changing_room = false


func player_respawn() -> void:
	player.global_position = player_death_spawn
	player.current_health = player.current_stats.max_health
	player.animation_player.play("RESET")
	player.animation_player.advance(0)
	camera.teleport()
