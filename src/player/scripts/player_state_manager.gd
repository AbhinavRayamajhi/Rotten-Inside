extends StateManager


@onready var melee_idle: State = $MeleeIdle
@onready var melee_walk: State = $MeleeWalk
@onready var melee_jump: State = $MeleeJump
@onready var melee_double_jump: State = $MeleeDoubleJump
@onready var melee_fall: State = $MeleeFall
@onready var melee_dash: State = $MeleeDash
@onready var melee_wall_slide: State = $MeleeWallSlide
@onready var melee_attack: State = $MeleeAttack
@onready var hurt: State = $Hurt


func _ready() -> void:
	# Add children to the dictionary
	if entity.current_mode == Enums.Mode.MELEE:
		states[&"idle"] = melee_idle
		states[&"walk"] = melee_walk
		states[&"jump"] = melee_jump
		states[&"double_jump"] = melee_double_jump
		states[&"fall"] = melee_fall
		states[&"dash"] = melee_dash
		states[&"wall_slide"] = melee_wall_slide
		states[&"melee_attack"] = melee_attack
		states[&"hurt"] = hurt
	# Connect their state change signals
	for state in states:
		states[state].change_state.connect(on_state_change)
	current_state._enter()


func _physics_process(delta: float) -> void:
	entity.check_dash_cooldown(delta)
	if entity.is_invincible:
		entity.hurt_box.monitoring = false
	else:
		entity.hurt_box.monitoring = true
	super._physics_process(delta)
