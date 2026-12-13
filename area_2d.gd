extends Area2D

@onready var texture_progress_bar_2: TextureProgressBar = $"../../../Player(Dial)/HealthBar/TextureProgressBar2"
@onready var player_dial_: CharacterBody2D = $"../../../Player(Dial)"
@onready var area_2d: Area2D = $"."
@onready var texture_progress_bar: TextureProgressBar = $"../../../Player(Dial)/HealthBar/TextureProgressBar"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if Global.extra_health_activated==true:
		while area_2d.overlaps_body(player_dial_):
			texture_progress_bar_2.value-=5
			await(1)
	elif Global.extra_health_activated==false:
		while area_2d.overlaps_body(player_dial_):
			texture_progress_bar.value-=5
			await(1)
		
