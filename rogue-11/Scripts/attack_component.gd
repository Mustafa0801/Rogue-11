extends Node2D

class_name AttackComponent

@export var attack_damage: float = 10.0
@export var animated_sprite: AnimatedSprite2D

func attack() -> float:
	animated_sprite.play("attack")
	return attack_damage
	
func walk() -> void:
	animated_sprite.play("walk")
