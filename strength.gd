extends TextureButton

@onready var strength_select: AudioStreamPlayer2D = $StrengthSelect
@onready var strength_hover: AudioStreamPlayer2D = $StrengthHover



func _process(delta: float) -> void:
	pass


func _on_button_down() -> void:
	scale=Vector2(0.8,0.8)



func _on_button_up() -> void:
	scale=Vector2(1,1)


func _on_pressed() -> void:
	strength_select.play()
	



func _on_mouse_entered() -> void:
	strength_hover.play()
