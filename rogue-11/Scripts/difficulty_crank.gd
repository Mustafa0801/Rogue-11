extends AnimatedSprite2D

var diff_level: int = 1

@onready var diff_timer: Timer = $"Diff Timer"
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var enemy_spawn: Spawner

var min_time: float = 10.0
var max_time: float = 20.0

func _ready() -> void:
	diff_timer.wait_time = randf_range(min_time, max_time)
	diff_timer.start()

func _on_diff_timer_timeout() -> void:
	diff_level += 1
	if diff_level <= 11:
		play(str(diff_level))
	elif diff_level == 12:
		play("11_fire")
	
	match diff_level:
		2:
			enemy_spawn.change_diff(0.55, 0.35, 0.1, 0, 0, 0, 0)
		3:
			enemy_spawn.change_diff(0.4, 0.4, 0.2, 0, 0, 0, 0)
			animation_player.play("shake")
			animation_player.speed_scale = 0.75
			$ShakeSFX.play()
		4:
			enemy_spawn.change_diff(0.3, 0.5, 0.2, 0, 0, 0, 0)
			animation_player.speed_scale = 0.9
		5:
			enemy_spawn.change_diff(0.15, 0.55, 0.3, 0, 0, 0.5, 1.0)
			animation_player.speed_scale = 1
		6:
			enemy_spawn.change_diff(0.05, 0.5, 0.4, 0.05, 0, 1.5, 2.0)
			animation_player.speed_scale = 1.2
		7:
			enemy_spawn.change_diff(0, 0.3, 0.55, 0.15, 0, 0, 0)
			animation_player.speed_scale = 1.5
		8:
			enemy_spawn.change_diff(0, 0.15, 0.6, 0.25, 0, 0, 0)
			animation_player.speed_scale = 1.7
		9:
			enemy_spawn.change_diff(0, 0, 0.65, 0.35, 0, 0, 0)
			animation_player.speed_scale = 1.9
		10:
			enemy_spawn.change_diff(0, 0, 0.5, 0.45, 0.05, 0.8, 1.6)
			animation_player.speed_scale = 2
		11:
			enemy_spawn.change_diff(0, 0, 0, 0, 1.0, 2.0, 3.0)
			animation_player.speed_scale = 2.25
		12:
			enemy_spawn.change_diff(0, 0, 0.1, 0.6, 0.3, 0.7, 1.2)
			animation_player.speed_scale = 2.5
			$FireSFX.play()
	
	if diff_level < 12:
		diff_timer.wait_time = randf_range(min_time, max_time)
		diff_timer.start()
