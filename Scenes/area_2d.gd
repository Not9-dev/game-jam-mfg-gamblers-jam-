extends Area2D

@onready var label: Label = $".."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Clickfortext"):
		label.text="My kid....he's gone missing inside.Please get him back to me!"
