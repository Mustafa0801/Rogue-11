extends Node2D


func _ready() -> void:
	if GameManager.best != 0:
		$Highscore.text = "Highscore: " + str(GameManager.best)
		$Highscore.visible = true
	else:
		$Highscore.visible = false


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
