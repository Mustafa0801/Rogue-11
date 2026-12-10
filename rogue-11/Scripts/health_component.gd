extends Node2D

class_name HealthComponent

@export var max_health: float = 100.0
var health: float

@export var animated_sprite: AnimatedSprite2D

func _ready() -> void:
	health = max_health

func take_damage(damage: float) -> void:
	health -= damage
	print("enemy damage taken: "+str(damage))
	
	if health <= 0:
		die()
	
func die() -> void:
	print("enemy killed")
	if animated_sprite:
		animated_sprite.play("death")
	
	get_parent().queue_free()
	
