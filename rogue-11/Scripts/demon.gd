extends CharacterBody2D

const SPEED = 200.0
var player_pos
var target_pos
@export var player: CharacterBody2D

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if player:
		player_pos = player.position
		target_pos = (player_pos - position).normalized()
		
		if position.distance_to(target_pos)>3:
			position.x += target_pos.x * SPEED * delta

	move_and_slide()
