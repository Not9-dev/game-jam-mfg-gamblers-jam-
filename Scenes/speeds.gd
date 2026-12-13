extends TextureButton

@onready var speed_select: AudioStreamPlayer2D = $SpeedSelect
@onready var speed_hover: AudioStreamPlayer2D = $SpeedHover
@onready var speed_timer: Timer = $"../../SpeedUpAbilityTimer"
@onready var panel: Panel = $".."
@onready var ability_cooldown: Timer = $"../../AbilityCooldown"
@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"




func _on_button_down() -> void:
	scale=Vector2(0.8,0.8)


func _on_button_up() -> void:
	scale=Vector2(1,1)


func _on_pressed() -> void:
	speed_select.play()
	animated_sprite_2d.play("Crank")
	Global.allowed_to_move=true
	panel.visible=false
	ability_cooldown.start()
	speed_timer.start()
	Global.SPEED*=2


func _on_mouse_entered() -> void:
	speed_hover.play()


func _on_speed_up_ability_timer_timeout() -> void:
	Global.SPEED*=0.5
