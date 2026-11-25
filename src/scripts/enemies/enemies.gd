extends CharacterBody2D
class_name Enemy

@export var sprite_2d: Sprite2D
@export var animation_player: AnimationPlayer


const SPEED : float = 400.0
const JUMP_VELOCITY : float = -700.0

var current_gravity_mult : float = 1.0


func apply_gravity(delta : float) -> void:
	# Increase gravity multiplier if falling and less gravity if not regular(wall slide,etc)
	current_gravity_mult = Constants.FALLING_GRAVITY_MULT if velocity.y > 0 else Constants.RISING_GRAVITY_MULT
	# Add the gravity and limit it to terminal velocity
	velocity.y += get_gravity().y * current_gravity_mult * delta
	velocity.y = min(velocity.y, Constants.TERMINAL_VELOCITY)
