extends TextureButton

@onready var health_select: AudioStreamPlayer2D = $HealthSelect
@onready var health_hover: AudioStreamPlayer2D = $HealthHover
@onready var animated_sprite_2d: AnimatedSprite2D = $"Player(Dial)/Strength Bar/StregthBarActualUse/AnimatedSprite2D"
@onready var texture_progress_bar: TextureProgressBar = $"Player(Dial)/Strength Bar/StregthBarActualUse"
const extrastrength=50


func _process(delta: float) -> void:
	pass


func _on_button_down() -> void:
	scale=Vector2(0.8,0.8)



func _on_button_up() -> void:
	scale=Vector2(1,1)


func _on_pressed() -> void:
	health_select.play()





func _on_mouse_entered() -> void:
	health_hover.play()
