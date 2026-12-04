extends CanvasLayer

@onready var health_bar: ProgressBar = $MarginContainer/VBoxContainer/HealthBar
@onready var numbers: Label = $MarginContainer/VBoxContainer/HBoxContainer/Numbers

@export var player : CharacterBody2D

func _ready() -> void:
	health_bar.max_value = player.current_stats.max_health
	health_bar.value = player.current_health


func _process(delta: float) -> void:
	health_bar.value = player.current_health
	numbers.text = "%d / %d" %[
		player.current_health,
		player.current_stats.max_health
	]
