extends TextureButton


@onready var time_select: AudioStreamPlayer2D = $TimeSelect
@onready var time_hover: AudioStreamPlayer2D = $TimeHover
@onready var speed_timer: Timer = $SpeedUpAbilityTimer
@onready var time_slowing_timer: Timer = $"../../TimeSlowingAbilityTimer"
@onready var panel: Panel = $".."
@onready var ability_cooldown: Timer = $"../../AbilityCooldown"
@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"



func _on_button_down() -> void:
	scale=Vector2(0.8,0.8)

func _on_button_up() -> void:
	scale=Vector2(1,1)

func _on_pressed() -> void:
	time_select.play()
	animated_sprite_2d.play("Crank")
	Global.allowed_to_move=true
	panel.visible=false
	ability_cooldown.start()
	time_slowing_timer.start()
	Engine.time_scale*=0.5

func _on_mouse_entered() -> void:
	time_hover.play()


func _on_time_slowing_ability_timer_timeout() -> void:
	Engine.time_scale*=2
