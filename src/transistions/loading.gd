extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

var tween : Tween

func fade_out() -> void:
	tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, 0.3)
	await tween.finished


func fade_in() -> void:
	tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 0.0, 0.3)
	await tween.finished
