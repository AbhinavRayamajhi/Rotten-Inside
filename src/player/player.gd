extends CharacterBody2D

@onready var pivot: Node2D = $Pivot
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var state_manager: StateManager = $StateManager
@onready var hurt_box: Area2D = $HurtBox

@export var melee_stats : PlayerStats

var current_stats : PlayerStats 
var current_mode : Enums.Mode = Enums.Mode.MELEE

var current_health : int

var current_gravity_mult : float = 1.0
var facing_direction : float = 1.0
var is_dash_available : bool = true # To avoid dash spam
var is_double_jump_available : bool = true
var is_invincible : bool = false

var dash_timer : float = 0
var dash_cooldown_timer : float = 0
var invincibility_timer : float = 0


func _ready() -> void:
	current_stats = melee_stats
	current_health = current_stats.max_health


func _physics_process(delta: float) -> void:
	check_timers(delta)
	hurt_box.set_deferred("monitoring", not is_invincible)


# Signals
func _on_hurt_box_area_entered(area: Area2D) -> void:
	lose_health(area.damage)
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
			velocity.x = input_direction * current_stats.speed
		else:
			velocity.x = move_toward(velocity.x, input_direction * current_stats.speed, Constants.ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, Constants.DECELERATION * delta)
		
	if facing_direction < 0:
		pivot.scale.x = -1
	else:
		pivot.scale.x = 1

func lose_health(damage : int) -> void:
	current_health -= damage;
	
