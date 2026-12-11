extends Node

@onready var game_over: Label = $"Game Over"
@onready var score_label: Label = $Score
@onready var best_label: Label = $Best
@onready var menu_button: Button = $MenuButton

func show_deathscreen() -> void:
	Engine.time_scale = 0.3
	Music.pitch_scale = 0.7
	score_label.text = "Your score was: " + str(GameManager.score)
	best_label.text = "Best score: " + str(GameManager.best)
	game_over.visible = true
	score_label.visible = true
	best_label.visible = true
	menu_button.visible = true

func _on_menu_button_pressed() -> void:
	game_over.visible = false
	score_label.visible = false
	best_label.visible = false
	menu_button.visible = false
	Music.pitch_scale = 1.0
	GameManager.go_main_menu()
