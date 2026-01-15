extends Node3D
class_name EnemySpawner

# Spawning properties
var enemy_scenes = []
var spawn_delay = 5.0  # Spawn every 5 seconds
var last_spawn_time = 0.0
var max_enemies = 10
var spawn_distance = 30.0

# References
@onready var player = get_parent().get_node("Player")
@onready var world = get_parent().get_node("World")
@onready var day_night_cycle = get_parent().get_node("DayNightCycle")

var current_enemies = []

func _ready():
	if day_night_cycle:
		day_night_cycle.night_started.connect(_on_night_started)
		day_night_cycle.day_started.connect(_on_day_started)

func _process(delta):
	if day_night_cycle and day_night_cycle.is_day:
		# Don't spawn during day
		return
	
	last_spawn_time += delta
	if last_spawn_time >= spawn_delay and current_enemies.size() < max_enemies:
		spawn_enemy()
		last_spawn_time = 0.0
	
	# Clean up dead enemies
	current_enemies = current_enemies.filter(func(enemy): return is_instance_valid(enemy))

func spawn_enemy():
	if player == null:
		return
	
	# Random spawn position around player
	var angle = randf() * TAU
	var distance = spawn_distance
	var spawn_pos = player.global_position + Vector3(
		cos(angle) * distance,
		5.0,
		sin(angle) * distance
	)
	
	# Clamp Y to prevent enemies spawning underground
	spawn_pos.y = max(2.0, spawn_pos.y)
	
	# Create enemy
	var enemy = Enemy.new()
	var random_type = ["zombie", "skeleton", "creeper"][randi() % 3]
	enemy.enemy_type = random_type
	
	match random_type:
		"zombie":
			enemy.max_health = 10
			enemy.current_health = 10
			enemy.damage = 2
			enemy.speed = 3.0
		"skeleton":
			enemy.max_health = 8
			enemy.current_health = 8
			enemy.damage = 1
			enemy.speed = 4.0
		"creeper":
			enemy.max_health = 12
			enemy.current_health = 12
			enemy.damage = 5
			enemy.speed = 2.0
	
	enemy.global_position = spawn_pos
	get_parent().add_child(enemy)
	current_enemies.append(enemy)
	
	print("Spawned %s at %s" % [random_type, spawn_pos])

func _on_night_started():
	spawn_delay = 3.0  # Faster spawning at night

func _on_day_started():
	spawn_delay = 10.0  # Slower spawning during day
	# Kill all enemies
	for enemy in current_enemies:
		if is_instance_valid(enemy):
			enemy.die()
	current_enemies.clear()
