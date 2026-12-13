extends Area2D

@onready var player_dial_: CharacterBody2D = $"../../Player(Dial)"
@onready var color_rect: ColorRect = $"../../ColorRect"
@onready var death_timer: Timer = $"../../DeathTimer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	player_dial_.queue_free()
	color_rect.visible=true
	death_timer.start()
	


func _on_death_timer_timeout() -> void:
	color_rect.visible=false
	get_tree().reload_current_scene()
