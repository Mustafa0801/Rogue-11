extends Node2D

class_name Drop

const SPEED: float = 120.0
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _physics_process(delta: float) -> void:
	if position.y < 90.0:
		position.y += SPEED * delta

func _ready() -> void:
	await get_tree().create_timer(0.25).timeout
	audio_stream_player_2d.play()
