extends TextureProgressBar

@onready var player_dial_: Node2D = $"../../Player(Dial)"

var is_visible=false
@onready var texture_progress_bar: TextureProgressBar = $"../TextureProgressBar"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Test2"):
		Global.extra_health_activated=true
		visible=true

	if Global.extra_health_activated==true and Input.is_action_just_pressed("Test"):
		value-=10



	if value<=0:
		Global.extra_health_deplenished=true
		queue_free()

	
