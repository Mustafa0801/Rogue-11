extends Node2D

var attack_points: float = 5
var rarity: String = "common"
var next_rarity: String
var can_attack: bool = false

@export var drop_spawner: Spawner

func _on_hitbox_area_entered(area: Area2D) -> void:
	if Input.is_action_pressed("attack"):
		if area is HitboxComponent:
			var enemy: HitboxComponent = area
			
			enemy.damage(attack_points)

func _ready() -> void:
	drop_spawner.connect("sword_spawned", _on_sword_spawned)

func _process(_delta: float) -> void:
	if Input.is_action_pressed("attack"):
		$Sword.play("swing_"+rarity)
		
		$Effects.visible = true
		$Effects.play(rarity)
	else:
		$Sword.play("idle_"+rarity)
		$Effects.visible = false

func _on_sword_spawned(new_rarity: String) -> void:
	next_rarity = new_rarity 

func pick_up() -> void:
	match next_rarity:
		"uncommon":
			attack_points = 10.0
		"rare":
			attack_points = 15.0
		"epic":
			attack_points = 20.0
		"legendary":
			attack_points = 30.0
		"mythic":
			attack_points = 40.0
	
	rarity = next_rarity
	$Sword.play("idle_"+rarity)
	$PickupSFX.play(2)
	$Effects.visible = false

func _on_pickup_area_area_entered(area: Area2D) -> void:
	pick_up()
	print("pick up")
	var animation = area.get_parent().get_node("AnimationPlayer")
	animation.play("pickup")

func flip() -> void:
	$Sword.flip_h = true
	$Sword.offset.x = -25.0
	
	$Effects.flip_h = true
	$Effects.offset.x = -75.0
	
	$Hitbox.position.x = -29.0


func reset() -> void:
	$Sword.flip_h = false
	$Sword.offset.x = 0
	
	$Effects.flip_h = false
	$Effects.offset.x = 0
	
	$Hitbox.position.x = 0
	
