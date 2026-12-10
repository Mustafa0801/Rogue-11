extends Node2D

var attack_points: float = 10.0
var rarity: String = "common"

func _on_hitbox_area_entered(area: Area2D) -> void:
	print("boom")
	
	if Input.is_action_pressed("attack"):
		if area is HitboxComponent:
			var enemy: HitboxComponent = area
			
			enemy.damage(attack_points)



func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		$Sword.play("swing_"+rarity)
		
		$Effects.visible = true
		$Effects.play(rarity)
	
	elif Input.is_action_just_released("attack"):
		$Sword.play("idle_"+rarity)
		$Sword.rotation = 0
		$Effects.visible = false


func flip() -> void:
	$Sword.flip_h = true
	$Sword.offset.x = -25.0
	
	$Effects.flip_h = true
	$Effects.offset.x = -75.0
	
	$Hitbox.position.x = -26.0


func reset() -> void:
	$Sword.flip_h = false
	$Sword.offset.x = 0
	
	$Effects.flip_h = false
	$Effects.offset.x = 0
	
	$Hitbox.position.x = 0
	
