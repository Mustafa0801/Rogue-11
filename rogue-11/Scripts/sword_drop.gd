extends Node2D

class_name Drop

const SPEED: float = 120.0

func _physics_process(delta: float) -> void:
	if position.y < 90.0:
		position.y += SPEED * delta
