extends State

var charging_up : bool = false
var distance_left : float
var charge_direction : float

func _enter() -> void:
	charging_up = true
	distance_left = entity.charge_distance
	
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Charge_Up.png")
	entity.animation_player.play("charge_up")
	await entity.animation_player.animation_finished
	
	charge_direction = sign(entity.player.global_position.x - entity.global_position.x)
	entity.pivot.scale.x = charge_direction 
	
	charging_up = false
	entity.sprite_2d.texture = load("res://src/enemies/melee_robo/sprites/Walk.png")
	entity.animation_player.play("charge")


func _physics_update(delta: float) -> void:
	if charging_up:
		return
		
	if(distance_left <= 0):
		change_state.emit(&"idle")
		return
	
	entity.velocity.x = charge_direction * entity.speed * 3.0
	distance_left -= delta * abs(entity.velocity.x)


func _exit() -> void:
	entity.velocity.x = 0
	entity.hurt_box.set_deferred(&"monitoring", true)
	entity.contact_hit_box.set_deferred(&"monitorable", true)
