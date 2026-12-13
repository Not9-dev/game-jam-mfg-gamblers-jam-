extends CharacterBody2D



const JUMP_VELOCITY = -400.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var time_slowing_timer: Timer = $TimeSlowingAbilityTimer
@onready var panel: Panel = $Panel
@onready var speed_timer: Timer = $SpeedUpAbilityTimer
@onready var ability_cooldown: Timer = $AbilityCooldown
@onready var texture_progress_bar_2: TextureProgressBar = $HealthBar/TextureProgressBar2
@onready var texture_progress_bar: TextureProgressBar = $HealthBar/TextureProgressBar
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2


func _ready() -> void:
	Global.SPEED=200
	Engine.time_scale=1.0
	Global.extra_health_activated=false
	Global.allowed_to_move=true


func _physics_process(delta: float) -> void:
	
	

		
	if Input.is_action_just_pressed("Menu") and ability_cooldown.is_stopped():
		panel.visible=true
		Global.allowed_to_move=false

	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta




	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor() and Global.allowed_to_move==true:
		velocity.y = JUMP_VELOCITY
		audio_stream_player_2d_2.play()
		
	if Input.is_action_just_released("Jump"):
		if velocity.y < 0:
			velocity.y*=0.4

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")

	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	if direction == 0:
			animated_sprite_2d.play("Idle")
	else:
		animated_sprite_2d.play("Movement")

	if direction and Global.allowed_to_move==true:
		velocity.x = direction * Global.SPEED
		if audio_stream_player_2d.playing:
			pass
		elif is_on_floor():
			audio_stream_player_2d.play()


	else:
		velocity.x = move_toward(velocity.x, 0, Global.SPEED)


	move_and_slide()


func _on_area_2d_mouse_entered() -> void:
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_killzone_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
