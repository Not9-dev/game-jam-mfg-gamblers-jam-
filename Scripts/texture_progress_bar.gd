extends TextureProgressBar

@onready var texture_progress_bar_2: TextureProgressBar = $"../../../ProgressBar/TextureProgressBar2"

@onready var timer: Timer = $"../../Timer"

@onready var player_dial_: Node2D = $"../.."



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Test") and Global.extra_health_activated==false:
		value-=10
	if Global.extra_health_deplenished and Input.is_action_just_pressed("Test"):
		value-=10
	if value<=0:
		player_dial_.queue_free()
