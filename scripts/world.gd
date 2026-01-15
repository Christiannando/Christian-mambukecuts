extends Node3D

# Block properties
var block_size = 1.0
var world_blocks = {}  # Dictionary: Vector3i -> block_type
var block_nodes = {}   # Dictionary: Vector3i -> MeshInstance3D node

func _ready():
	# Create basic ground
	generate_ground()
	
	# Add some test blocks
	place_block(Vector3i(0, 0, 0), "stone")
	place_block(Vector3i(1, 0, 0), "stone")
	place_block(Vector3i(-1, 0, 0), "stone")
	place_block(Vector3i(0, 0, 1), "stone")
	place_block(Vector3i(0, 0, -1), "stone")
	place_block(Vector3i(0, 1, 0), "stone")
	place_block(Vector3i(0, 2, 0), "dirt")
	place_block(Vector3i(1, 1, 0), "wood")

func generate_ground():
	# Create ground platform (15x15)
	for x in range(-7, 8):
		for z in range(-7, 8):
			place_block(Vector3i(x, -1, z), "dirt")
	
	# Add some stone layer below
	for x in range(-10, 10):
		for z in range(-10, 10):
			if randf() < 0.7:
				place_block(Vector3i(x, -2, z), "stone")
	
	# Add some features
	for i in range(5):
		place_block(Vector3i(randf_range(-3, 3), 0, randf_range(-3, 3)), "stone")
	
	# Add some grass blocks
	for i in range(3):
		var x = randi_range(-5, 5)
		var z = randi_range(-5, 5)
		place_block(Vector3i(x, 0, z), "grass_block")

func place_block(pos: Vector3i, block_type: String = "stone"):
	if pos in world_blocks:
		return  # Block already exists
	
	var block = create_block_mesh(block_type)
	block.position = Vector3(pos) * block_size
	add_child(block)
	world_blocks[pos] = block_type
	block_nodes[pos] = block

func break_block(pos: Vector3i):
	if pos in world_blocks:
		var block = block_nodes[pos]
		if block is Node:
			block.queue_free()
		world_blocks.erase(pos)
		block_nodes.erase(pos)

func get_block_type(pos: Vector3i) -> String:
	if pos in world_blocks:
		return world_blocks[pos]
	return ""
