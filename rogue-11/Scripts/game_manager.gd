extends Node

var score: int = 0
var best: int = 0 



func _ready() -> void:
	Engine.time_scale = 1

func add_score(points: int) -> void:
	score += points
	if score > best:
		best = score

func go_main_menu() -> void:
	score = 0
	Music.pitch_scale = 1.0
	Music.play()
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	
