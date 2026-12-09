extends CharacterBody2D


var SPEED = 200
const JUMP_VELOCITY = -400.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var time_slowing_timer: Timer = $TimeSlowingAbilityTimer

@onready var speed_timer: Timer = $SpeedUpAbilityTimer





func _physics_process(delta: float) -> void:
	
	
	if Input.is_action_just_pressed("Speed Up"):
		speed_timer.start()
		SPEED*=2

	if Input.is_action_just_pressed("Time Slowing"):
		time_slowing_timer.start()
		Engine.time_scale*=0.5
		
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta




	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
		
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

	if direction:
		velocity.x = direction * SPEED

	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)


	move_and_slide()






func _on_speed_up_ability_timer_timeout() -> void:
	SPEED*=0.5


func _on_time_slowing_ability_timer_timeout() -> void:
	Engine.time_scale*=2
