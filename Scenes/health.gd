extends TextureButton

@onready var health_hover: AudioStreamPlayer2D = $HealthHover
@onready var health_select: AudioStreamPlayer2D = $HealthSelect
@onready var ability_cooldown: Timer = $"../../AbilityCooldown"
@onready var panel: Panel = $".."




func _on_button_down() -> void:
	scale=Vector2(0.8,0.8)


func _on_button_up() -> void:
	scale=Vector2(1,1)


func _on_pressed() -> void:
	health_select.play()
	Global.allowed_to_move=true
	panel.visible=false
	ability_cooldown.start()
	Global.extra_health_activated=true


func _on_mouse_entered() -> void:
	health_hover.play()
