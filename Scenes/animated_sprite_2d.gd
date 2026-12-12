extends AnimatedSprite2D


const extrastrength=50
var is_extra_health_used=false
@onready var texture_progress_bar: TextureProgressBar = $".."
@onready var animated_sprite_2d: AnimatedSprite2D = $"."

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_right") and is_extra_health_used==false:
		is_extra_health_used=true
		visible=true
		play("default")
		texture_progress_bar.max_value+=extrastrength
		texture_progress_bar.value+=extrastrength
	if texture_progress_bar.value<=0:
		animated_sprite_2d.queue_free()
