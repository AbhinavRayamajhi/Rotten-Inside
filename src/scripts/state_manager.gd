extends Node

class_name StateManager

@export var entity : CharacterBody2D
@export var current_state : State

var states : Dictionary = {}


func _ready() -> void:	
	# Add children to the dictionary and connect their state change signals
	for child in get_children():
		states[child.name.to_lower()] = child
		child.change_state.connect(on_state_change)
		child.entity = entity
	current_state._enter()


func _process(_delta: float) -> void:
	current_state._update()


func _physics_process(delta: float) -> void:
	current_state._physics_update(delta)
	entity.move_and_slide()


func on_state_change(state : StringName) -> void:
	var new_state = states[state]
	if current_state != new_state:
		current_state._exit()
		new_state._enter()
		current_state = new_state
