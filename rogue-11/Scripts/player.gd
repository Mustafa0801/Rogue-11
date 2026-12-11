extends CharacterBody2D

class_name Player

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var weapon: Node2D = $Weapon
@export var health_bar: ProgressBar 

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const MAX_HEALTH = 100.0

var health: float = MAX_HEALTH
var can_doublejump: bool = true

const JUMP_BUFFER: float = 0.1
var jump_buffer_timer: float = 0.0

var can_move: bool = true
var death_occured: bool = false

func _ready() -> void:
	health_bar.value = int(MAX_HEALTH)

func _physics_process(delta: float) -> void:
	if can_move:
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
		
		# flipping sprite
		if direction < 0:
			animated_sprite.flip_h = true
			weapon.flip()
		elif direction > 0:
			animated_sprite.flip_h = false
			weapon.reset()
		
		# playing animation
		if health > 0:
			if is_on_floor():
				if velocity.x == 0:
					animated_sprite.play("idle")
					animated_sprite.offset.x = 0
				else:
					animated_sprite.play("run")
					animated_sprite.offset.x = -10.0 * direction
			else:
				animated_sprite.offset.x = -6.0 * direction
				if can_doublejump:
					animated_sprite.play("fall")
				else:
					animated_sprite.play("double_jump")
				
		
		# velocity for movement
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()


func take_damage(damage: float) -> void:
	if health > 0:
		health -= damage
		health_bar.value = roundi(health)
		health_bar.get_node("AnimationPlayer").play("damage")
		$HitSFX.play()
		$AnimationPlayer.play("hit")
	if health <= 0:
		if not death_occured:
			death_occured = true
			can_move = false
			$AnimationPlayer.play("death")
