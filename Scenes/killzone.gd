extends Area2D

@onready var player_dial_: CharacterBody2D = $"../Player(Dial)"
@onready var color_rect: ColorRect = $"../ColorRect"
@onready var timer: Timer = $"../Timer"
@onready var texture_progress_bar_2: TextureProgressBar = $"../Player(Dial)/HealthBar/TextureProgressBar2"




func _on_body_entered(body: Node2D) -> void:
	player_dial_.queue_free()
	texture_progress_bar_2.queue_free()
	texture_progress_bar_2.visible=false
	color_rect.visible=true
	timer.start()








func _on_timer_timeout() -> void:
	color_rect.visible=false
	get_tree().reload_current_scene()
