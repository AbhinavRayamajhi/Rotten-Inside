extends CharacterBody2D
class_name Enemy

@export var sprite_2d: Sprite2D
@export var animation_player: AnimationPlayer

@export var health : int = 800
@export var knockback_force : float = 400.0

var player : CharacterBody2D

func apply_gravity(delta : float) -> void:
	velocity.y += get_gravity().y * Constants.FALLING_GRAVITY_MULT * delta
	velocity.y = min(velocity.y, Constants.TERMINAL_VELOCITY)


func lose_health(damage : int) -> void:
	health -= damage


func apply_knockback(dir : Vector2) -> void:
	velocity = (dir * knockback_force)
