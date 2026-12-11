extends Area2D

class_name HitboxComponent

@export var health_component: HealthComponent
@export var attack_component: AttackComponent

var player_body: CharacterBody2D 

func damage(attack: float) -> void:
	if health_component:
		health_component.take_damage(attack)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		player_body = body
		$Timer.start()

func _on_timer_timeout() -> void:
	if attack_component and health_component.health > 0:
		var damage_to_player: float = attack_component.attack()
		if player_body:
			player_body.take_damage(damage_to_player)
	$Timer.wait_time = 0.75
	$Timer.start()

func _on_body_exited(_body: Node2D) -> void:
	$Timer.stop()
	$Timer.wait_time = 0.15
	if attack_component and health_component.health > 0:
		attack_component.walk()
