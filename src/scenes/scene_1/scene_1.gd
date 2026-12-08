extends Node2D

@onready var camera_limits: Area2D = $CameraLimits

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


# Signals for tutorial prompts
func _on_prompt_exited(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("", false)


func _on_walk_jump_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Movement : A and D\nJump : Space", true)


func _on_double_jump_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Press jump again\nto double jump", true)


func _on_dash_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Dash : Shift", true)


func _on_punch_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Punch : Left Mouse Button/\nEnter", true)


func _on_wall_slide_jump_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Fall towards wall\nto WallSlide\nJump + WallSlide = WallJump", true)
