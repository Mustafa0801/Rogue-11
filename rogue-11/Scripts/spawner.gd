extends Node2D

@export var blood_monster: PackedScene
@export var demon: PackedScene
@export var skeleton: PackedScene
@export var golem: PackedScene
@export var reaper: PackedScene

var bm_chance: float = 0.7
var demon_chance: float = 0.25
var skeleton_chance: float = 0.05
var golem_chance: float = 0
var reaper_chance: float = 0

var enemy_to_spawn

var min_time: float = 3.0
var max_time: float = 6.0
@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.wait_time = randf_range(min_time, max_time)
	timer.start()


func _on_timer_timeout() -> void:
	var choice: float = randf()
	
	if choice <= bm_chance:
		enemy_to_spawn = blood_monster.instantiate()
	elif choice <= (bm_chance + demon_chance):
		enemy_to_spawn = demon.instantiate()
	elif choice <= (bm_chance + demon_chance + skeleton_chance):
		enemy_to_spawn = skeleton.instantiate()
	elif choice <= (bm_chance + demon_chance + skeleton_chance + golem_chance):
		enemy_to_spawn = golem.instantiate()
	else:
		enemy_to_spawn = reaper.instantiate()
	
	enemy_to_spawn.position = position
	add_sibling(enemy_to_spawn)
