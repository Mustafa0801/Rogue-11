extends Node2D

class_name Spawner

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

var current_sword: int = 1
var sword_available: bool = false
signal sword_spawned(rarity: String)
@export var sword_drop: PackedScene

var min_time: float = 1.5
var max_time: float = 3.0
@onready var enemy_timer: Timer = $"Enemy Timer"

var sword_min_time: float = 20.0
var sword_max_time: float = 30.0
@onready var sword_timer: Timer = $"Sword Timer"

func change_diff(bm, dem, skel, gol, reap, _min, _max: float) -> void:
	bm_chance = bm
	demon_chance = dem
	skeleton_chance = skel
	golem_chance = gol
	reaper_chance = reap
	if _min != 0 and _max != 0:
		min_time = _min
		max_time = _max
	else:
		min_time -= 0.2
		max_time -= 0.25

func _ready() -> void:
	enemy_timer.wait_time = randf_range(min_time, max_time)
	enemy_timer.start()
	
	sword_timer.wait_time = randf_range(sword_min_time, sword_max_time)
	sword_timer.start()


func _on_enemy_timer_timeout() -> void:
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
	
	enemy_to_spawn.position = Vector2(randf_range(-290, 290), position.y)
	add_sibling(enemy_to_spawn)
	
	enemy_timer.wait_time = randf_range(min_time, max_time)
	enemy_timer.start()


func _on_sword_timer_timeout() -> void:
	if sword_available:
		return
	
	var sword_to_spawn = sword_drop.instantiate()
	sword_to_spawn.position = Vector2(randf_range(-275, 275), position.y)
	add_sibling(sword_to_spawn)
	if sword_to_spawn.has_node("AnimatedSprite"):
		var animated_sprite: AnimatedSprite2D = sword_to_spawn.get_node("AnimatedSprite")
		match current_sword:
			1:
				animated_sprite.play("uncommon")
				sword_spawned.emit("uncommon")
				current_sword = 2
			2:
				animated_sprite.play("rare")
				sword_spawned.emit("rare")
				current_sword = 3
			3:
				animated_sprite.play("epic")
				sword_spawned.emit("epic")
				current_sword = 4
			4:
				animated_sprite.play("legendary")
				sword_spawned.emit("legendary")
				current_sword = 5
			5:
				animated_sprite.play("mythic")
				sword_spawned.emit("mythic")
				current_sword = 6
		
		sword_available = true
		
		sword_to_spawn.tree_exited.connect(sword_despawned)
		
		var avg: float = (sword_min_time + sword_max_time) / 2
		if sword_timer.wait_time > avg:
			sword_min_time *= 0.9 
			sword_max_time *= 0.9
		elif sword_timer.wait_time < avg:
			sword_min_time *= 1.5
			sword_max_time *= 1.5
		
		if current_sword <= 5:
			sword_timer.wait_time = randf_range(sword_min_time, sword_max_time)
			sword_timer.start()

func sword_despawned() -> void:
	sword_available = false
