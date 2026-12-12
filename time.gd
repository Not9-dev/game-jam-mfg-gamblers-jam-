extends TextureButton



@onready var time_select: AudioStreamPlayer2D = $TimeSelect
@onready var time_hover: AudioStreamPlayer2D = $TimeHover



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_down() -> void:
	scale=Vector2(0.8,0.8)


func _on_button_up() -> void:
	scale=Vector2(1,1)


func _on_pressed() -> void:
	time_select.play()


func _on_mouse_entered() -> void:
	time_hover.play()
