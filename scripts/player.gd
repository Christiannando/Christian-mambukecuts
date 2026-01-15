extends CharacterBody3D

# Movement
const SPEED = 7.0
const JUMP_FORCE = 12.0
const SPRINT_SPEED = 14.0
const SNEAK_SPEED = 3.5
const GRAVITY = 9.8
const MOUSE_SENSITIVITY = 0.003

# Sprint & Sneak
var is_sprinting = false
var is_sneaking = false

# Survival
var max_health = 20
var current_health = 20
var max_hunger = 20
var current_hunger = 20
var hunger_decay_rate = 0.01

# Camera
@onready var camera = $Camera3D
var camera_x_rotation = 0.0

# Raycast for block interaction
@onready var raycast = $RayCast3D
var interaction_range = 5.0

# World reference
var world: Node3D
var inventory = {}  # Dictionary: block_type -> count

# References
@onready var hud = get_node("/root/Main/HUD")

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	world = get_node("/root/Main/World")
	
	# Setup raycast
	raycast.enabled = true
	
	# Initialize inventory
	inventory = {
		"dirt": 10,
		"stone": 5,
		"wood": 3,
	}
	
	# Setup HUD
	update_hud()

func _physics_process(delta):
	# Decay hunger over time
	current_hunger = max(0, current_hunger - hunger_decay_rate * delta)
	
	# If hungry, lose health
	if current_hunger <= 0:
		current_health = max(0, current_health - 5 * delta)
	# If full, regenerate health
	elif current_hunger > 15:
		current_health = min(max_health, current_health + 2 * delta)
	
	# Get input direction
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# Check sprint and sneak
	is_sprinting = Input.is_action_pressed("ui_select")  # Ctrl
	is_sneaking = Input.is_action_pressed("ui_shift")     # Shift
	
	# Hunger drain with sprint
	if is_sprinting and input_dir != Vector2.ZERO:
		current_hunger = max(0, current_hunger - hunger_decay_rate * 3 * delta)
	
	# Determine speed
	var current_speed = SPEED
	if is_sprinting and not is_sneaking:
		current_speed = SPRINT_SPEED
	elif is_sneaking:
		current_speed = SNEAK_SPEED
	
	# Calculate movement direction relative to camera
	var forward = -global_transform.basis.z.normalized()
	var right = global_transform.basis.x.normalized()
	var direction = (forward * input_dir.y + right * input_dir.x).normalized()
	
	# Apply velocity
	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
	
	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE
	
	# Apply gravity
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	
	# Move the player
	move_and_slide()
	
	# Block interaction
	handle_block_interaction()
	
	# Update HUD
	update_hud()

func _input(event):
	# Mouse look
	if event is InputEventMouseMotion:
		var mouse_delta = event.relative
		
		# Rotate player left/right (Y axis)
		rotate_y(-mouse_delta.x * MOUSE_SENSITIVITY)
		
		# Rotate camera up/down (X axis)
		camera_x_rotation -= mouse_delta.y * MOUSE_SENSITIVITY
		camera_x_rotation = clamp(camera_x_rotation, -PI/2, PI/2)
		camera.rotation.x = camera_x_rotation
	
	# Toggle mouse mode with ESC
	if event.is_action_pressed("ui_cancel"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func handle_block_interaction():
	# Update raycast to point forward
	raycast.target_position = Vector3(0, 0, -interaction_range)
	
	if Input.is_action_just_pressed("ui_focus_next"):  # Left click - break block
		if raycast.is_colliding():
			var collider = raycast.get_collider()
			var block_pos = world.get_block_at(raycast.get_collision_point() - raycast.get_collision_normal() * 0.5)
			world.break_block(block_pos)
			# Drop item to inventory
			var block_type = world.get_block_type(block_pos)
			if block_type:
				add_block_to_inventory(block_type)
	
	if Input.is_action_just_pressed("ui_focus_prev"):  # Right click - place block
		if raycast.is_colliding():
			var block_pos = world.get_block_at(raycast.get_collision_point() + raycast.get_collision_normal() * 0.5)
			if has_block_in_inventory():
				var selected_block = get_selected_block()
				world.place_block(block_pos, selected_block)
				remove_block_from_inventory(selected_block)

func has_block_in_inventory() -> bool:
	for block_type in inventory:
		if inventory[block_type] > 0:
			return true
	return false

func get_selected_block() -> String:
	# Return first block type with count > 0
	for block_type in inventory:
		if inventory[block_type] > 0:
			return block_type
	return "stone"

func add_block_to_inventory(block_type: String):
	if block_type not in inventory:
		inventory[block_type] = 0
	inventory[block_type] += 1

func remove_block_from_inventory(block_type: String):
	if block_type in inventory and inventory[block_type] > 0:
		inventory[block_type] -= 1

func update_hud():
	if hud:
		hud.update_health(int(current_health), max_health)
		hud.update_hunger(int(current_hunger), max_hunger)
		hud.update_inventory(inventory)

func take_damage(amount: float):
	current_health = max(0, current_health - amount)
	if current_health <= 0:
		die()

func die():
	print("Player died!")
	current_health = max_health
	global_position = Vector3(0, 5, 0)
	current_hunger = max_hunger
