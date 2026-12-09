extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var can_doublejump: bool = true

const JUMP_BUFFER: float = 0.1
var jump_buffer_timer: float = 0.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		can_doublejump = true
	
	
	# jump buffer and double jump
	if Input.is_action_just_pressed("jump"):
		if can_doublejump and not is_on_floor():
			velocity.y = JUMP_VELOCITY
			can_doublejump = false
		else:
			jump_buffer_timer = JUMP_BUFFER
	else:
		jump_buffer_timer -= delta
	
	if is_on_floor() and jump_buffer_timer > 0:
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
