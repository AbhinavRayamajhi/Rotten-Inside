extends CharacterBody2D
class_name Enemy

@export var sprite_2d: Sprite2D
@export var animation_player: AnimationPlayer
@export var detection_ray: RayCast2D 
@export var state_manager : StateManager
@export var sfx : AudioStreamPlayer2D

@export var health : int = 800
@export var knockback_force : float = 800.0
@export var detection_range : float = 800.0

var player : CharacterBody2D

func apply_gravity(delta : float) -> void:
	velocity.y += get_gravity().y * Constants.FALLING_GRAVITY_MULT * delta
	velocity.y = min(velocity.y, Constants.TERMINAL_VELOCITY)


func lose_health(damage : int) -> void:
	health -= damage


func apply_knockback(dir : Vector2) -> void:
	velocity = (dir * knockback_force)


func can_see_player() -> bool:
	var distance = global_position.distance_to(player.global_position)
	if distance > detection_range:
		return false
	
	detection_ray.target_position = to_local(player.global_position)
	detection_ray.force_raycast_update()
	return not detection_ray.is_colliding()


func play_sound(stream : AudioStream) -> void:
	sfx.stream = stream
	sfx.play()


func stop_sound() -> void:
	sfx.stop()
