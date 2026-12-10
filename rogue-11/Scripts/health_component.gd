extends Node2D

class_name HealthComponent

@export var max_health: float = 100.0
var health: float

@export var animation: AnimationPlayer

func _ready() -> void:
	health = max_health

func take_damage(damage: float) -> void:
	health -= damage
	
	if health <= 0:
		die()
	
func die() -> void:
	if animation:
		animation.play("death")
