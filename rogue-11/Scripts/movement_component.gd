extends Node2D

@export var animated_sprite: AnimatedSprite2D
var default_flip: bool 

@export var SPEED = 200.0

var player_pos
var target_pos

@onready var player = get_parent().get_parent().get_node("Player")
@export var enemy: CharacterBody2D

func _ready() -> void:
	default_flip = animated_sprite.flip_h

func _physics_process(delta: float) -> void:
	if not enemy.is_on_floor():
		enemy.velocity += enemy.get_gravity() * delta

	if player:
		player_pos = player.position
		target_pos = (player_pos - enemy.position).normalized()
		
		if enemy.position.distance_to(target_pos)>3:
			enemy.position.x += target_pos.x * SPEED * delta
	
	if player_pos.x < enemy.position.x:
		animated_sprite.flip_h = !default_flip
	else:
		animated_sprite.flip_h = default_flip
	
	enemy.move_and_slide()
