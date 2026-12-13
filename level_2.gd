extends Node2D
@onready var color_rect_3: ColorRect = $ColorRect3
@onready var animation_player: AnimationPlayer = $ColorRect3/AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color_rect_3.visible=true
	animation_player.play("open")
	await(animation_player.animation_finished)
	color_rect_3.visible=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
