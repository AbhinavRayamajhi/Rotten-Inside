extends CharacterBody2D

class_name Player

@onready var pivot: Node2D = $Pivot
@onready var sprite_2d: Sprite2D = $Pivot/Sprite2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var state_manager: StateManager = $StateManager

@onready var hurt_box: Area2D = $HurtBox
@onready var hit_box: Area2D = $Pivot/HitBox

@onready var laser_hit_box: Area2D = $LaserHitBox
@onready var laser_collision: CollisionShape2D = $LaserHitBox/LaserCollision
@onready var laser_line: Line2D = $LaserHitBox/LaserLine
@onready var laser_ray: RayCast2D = $LaserRay

@onready var aura: AnimatedSprite2D = $Pivot/Aura
@onready var dash: AnimatedSprite2D = $Pivot/Dash

@onready var sfx: AudioStreamPlayer2D = $SFX

@export var melee_stats : PlayerStats

var current_stats : PlayerStats 
var current_mode : Enums.Mode = Enums.Mode.MELEE

var current_health : int

var current_gravity_mult : float = 1.0
var facing_direction : float = 1.0
var is_dash_available : bool = true # To avoid dash spam
var is_double_jump_available : bool = true

var is_invincible : bool = false
var invincibility_timer : float = 0

var knockback_direction : float = 1.0
var knockback_force : float = 1000.0

var dash_timer : float = 0
var dash_cooldown_timer : float = 0

var laser_tracking : bool = false
var laser_firing : bool = false


func _ready() -> void:
	current_stats = melee_stats
	current_health = current_stats.max_health


func _physics_process(delta: float) -> void:
	check_timers(delta)
	invincibility_flash_check()
	hurt_box.set_deferred("monitoring", not is_invincible)


# Signals
func _on_hurt_box_area_entered(area: Area2D) -> void:
	lose_health(area.damage)
	var direction := (global_position - area.global_position).normalized();
	apply_knockback(direction)
	state_manager.current_state.change_state.emit(&"hurt")


# Helpers
func check_timers(delta : float) -> void:
	if not is_dash_available:
		dash_cooldown_timer -= delta
		if dash_cooldown_timer <= 0:
			is_dash_available = true
	if is_invincible:
		invincibility_timer -= delta
		if invincibility_timer <= 0:
			is_invincible = false


func apply_gravity(delta : float, gravity_type : Enums.Gravity) -> void:
	# Increase gravity multiplier if player falling and less gravity if not regular(wall slide,etc)
	current_gravity_mult = Constants.FALLING_GRAVITY_MULT if velocity.y > 0 else Constants.RISING_GRAVITY_MULT
	
	# Reduce gravity on wall
	if gravity_type  == Enums.Gravity.ON_WALL: 
		current_gravity_mult /= 2.5
		
	# Add the gravity and limit it to terminal velocity
	velocity.y += get_gravity().y * current_gravity_mult * delta
	velocity.y = min(velocity.y, Constants.TERMINAL_VELOCITY)


func handle_horizontal_movement(delta : float) -> void:
	var input_direction := Input.get_axis("left", "right")
	
	if input_direction:
		facing_direction = sign(input_direction)
		if is_on_floor():
			velocity.x = move_toward(velocity.x, input_direction * current_stats.speed, Constants.ACCELERATION * delta)
		else:
			velocity.x = move_toward(velocity.x, input_direction * current_stats.speed, Constants.AIR_ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, Constants.DECELERATION * delta)
	
	pivot.scale.x = facing_direction
	


func lose_health(damage : int) -> void:
	current_health -= damage;


func invincibility_flash_check() -> void:
	if  is_invincible:
		var blink := int(invincibility_timer * 8.0) % 2 == 0
		sprite_2d.modulate = Color(3.0, 3.0, 3.0, 1.0) if blink else Color.WHITE
	else:
		sprite_2d.modulate = Color.WHITE


func apply_knockback(dir : Vector2) -> void:
	velocity = (dir * knockback_force)


func play_sound(stream : AudioStream) -> void:
	sfx.stream = stream
	sfx.play()

func stop_sound() -> void:
	sfx.stop()
