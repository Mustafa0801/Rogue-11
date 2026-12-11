extends Node2D

class_name HealthComponent

@export var max_health: float = 100.0
var health: float
var dead: bool = false
@export var animation: AnimationPlayer

func _ready() -> void:
	health = max_health

func take_damage(damage: float) -> void:
	if health > 0:
		health -= damage
	else:
		if not dead:
			dead = true
			die()
	
func die() -> void:
	GameManager.add_score(roundi(max_health))
	if animation:
		animation.play("death")
