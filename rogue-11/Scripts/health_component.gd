extends Node2D

class_name HealthComponent

@export var max_health: float = 100.0
var health: float
var dead: bool = false
@export var animation: AnimationPlayer

@onready var fx: AnimationPlayer = $AnimationPlayer
@onready var damage_num: Label = $DamageNum


func _ready() -> void:
	health = max_health
	visible = false

func take_damage(damage: float) -> void:
	visible = true
	if health > 0:
		health -= damage
		damage_num.text = str(int(damage))
		if damage < 15.0:
			fx.play("spark")
		elif damage < 30.0:
			fx.play("slash")
		else:
			fx.play("slash")
			fx.play("explosion")
	if health <= 0:
		if not dead:
			dead = true
			fx.play("explosion")
			die()
	
func die() -> void:
	GameManager.add_score(roundi(max_health))
	if animation:
		animation.play("death")
