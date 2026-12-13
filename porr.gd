extends Area2D

@onready var player_dial_: CharacterBody2D = $"../../Player(Dial)"
@onready var death_timer: Timer = $"../../DeathTimer"
@onready var deathtimer_2: Timer = $"../../deathtimer2"
@onready var color_rect: ColorRect = $"../../ColorRect"
@onready var color_rect_2: ColorRect = $"../../ColorRect2"
@onready var animation_player: AnimationPlayer = $"../../ColorRect2/AnimationPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_body_entered(body: Node2D) -> void:
	Global.allowed_to_move=false
	if not Global.extra_health_activated==true:
		color_rect.visible=true
		player_dial_.queue_free()
		deathtimer_2.start()
		
	else:
		color_rect_2.visible=true
		animation_player.play("Closing2")
		await(animation_player.animation_finished)
		get_tree().change_scene_to_file("res://node_2d.tscn")


func _on_deathtimer_2_timeout() -> void:
	print("hey")
	get_tree().reload_current_scene()
	color_rect.visible=false
