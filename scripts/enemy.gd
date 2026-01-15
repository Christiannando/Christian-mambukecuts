extends CharacterBody3D
class_name Enemy

# Enemy properties
var enemy_type = "zombie"
var max_health = 10
var current_health = 10
var damage = 2
var speed = 3.0
var detection_range = 20.0
var attack_range = 2.0
var attack_cooldown = 1.5
var last_attack_time = 0.0

# References
var player: CharacterBody3D
var world: Node3D

# Behavior
var target_position = Vector3.ZERO
var is_attacking = false

func _ready():
	player = get_node("/root/Main/Player")
	world = get_node("/root/Main/World")
	
	# Setup appearance
	var mesh = MeshInstance3D.new()
	var box_mesh = BoxMesh.new()
	box_mesh.size = Vector3(0.6, 1.2, 0.6)
	mesh.mesh = box_mesh
	
	# Set color based on type
	var material = StandardMaterial3D.new()
	match enemy_type:
		"zombie":
			material.albedo_color = Color.from_string("#2D5016", Color.WHITE)
		"skeleton":
			material.albedo_color = Color.WHITE
		"creeper":
			material.albedo_color = Color.GREEN
		_:
			material.albedo_color = Color.GRAY
	
	mesh.set_surface_override_material(0, material)
	add_child(mesh)
	
	# Add collision
	var collision = CollisionShape3D.new()
	collision.shape = BoxShape3D.new()
	collision.shape.size = Vector3(0.6, 1.2, 0.6)
	add_child(collision)

func _physics_process(delta):
	if player == null:
		return
	
	var distance_to_player = global_position.distance_to(player.global_position)
	
	# Check if player is in detection range
	if distance_to_player < detection_range:
		# Move towards player
		var direction = (player.global_position - global_position).normalized()
		
		if distance_to_player > attack_range:
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
			is_attacking = false
		else:
			# In attack range
			velocity.x = 0
			velocity.z = 0
			is_attacking = true
			
			# Attack player
			last_attack_time += delta
			if last_attack_time >= attack_cooldown:
				attack_player()
				last_attack_time = 0.0
	else:
		# Idle behavior
		velocity.x = 0
		velocity.z = 0
		is_attacking = false
	
	# Apply gravity
	velocity.y -= 9.8 * delta
	
	move_and_slide()

func attack_player():
	if player:
		player.take_damage(damage)
		print("Enemy attacks player for %d damage!" % damage)

func take_damage(amount: int):
	current_health -= amount
	print("%s takes %d damage! Health: %d/%d" % [enemy_type, amount, current_health, max_health])
	
	if current_health <= 0:
		die()

func die():
	print("%s died!" % enemy_type)
	queue_free()

func drop_loot():
	# Could drop items here
	if randf() < 0.5:
		return "bone"
	return ""

func get_health_percentage() -> float:
	return float(current_health) / float(max_health)
