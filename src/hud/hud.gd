extends CanvasLayer

@onready var health_bar: ProgressBar = $MarginContainer/VBoxContainer/HealthBar
@onready var numbers: Label = $MarginContainer/VBoxContainer/HBoxContainer/Numbers
@onready var tutorial_prompt: Control = $TutorialPrompt
@onready var label: Label = $TutorialPrompt/Label

@export var player : CharacterBody2D

func _ready() -> void:
	health_bar.max_value = player.current_stats.max_health
	health_bar.value = player.current_health
	Events.tutorial_triggered.connect(show_tutorial_prompt, CONNECT_DEFERRED)


func _process(_delta: float) -> void:
	health_bar.value = player.current_health
	numbers.text = "%d / %d" %[
		player.current_health,
		player.current_stats.max_health
	]

func show_tutorial_prompt(text : String, text_visible : bool):
	label.text = text
	tutorial_prompt.visible = text_visible
