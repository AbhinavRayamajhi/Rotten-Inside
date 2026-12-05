extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


# Signals for tutorial prompt
func _on_wall_slide_jump_body_entered(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("Fall towards wall\nto WallSlide\nJump + WallSlide = WallJump", true)


func _on_prompt_exited(body: Node2D) -> void:
	if body is Player:
		Events.tutorial_triggered.emit("", false)
