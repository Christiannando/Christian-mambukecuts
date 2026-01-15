extends CanvasLayer

var health_label = Label.new()
var hunger_label = Label.new()
var inventory_label = Label.new()
var time_label = Label.new()
var crosshair_control: Control

@onready var day_night_cycle = get_parent().get_node("DayNightCycle")

func _ready():
	# Health Bar
	health_label.text = "Health: 20/20"
	health_label.position = Vector2(10, 10)
	health_label.add_theme_font_size_override("font_sizes/font_size", 20)
	health_label.add_theme_color_override("font_color", Color.RED)
	add_child(health_label)
	
	# Hunger Bar
	hunger_label.text = "Hunger: 20/20"
	hunger_label.position = Vector2(10, 35)
	hunger_label.add_theme_font_size_override("font_sizes/font_size", 20)
	hunger_label.add_theme_color_override("font_color", Color.ORANGE)
	add_child(hunger_label)
	
	# Time Label
	time_label.text = "Time: Day"
	time_label.position = Vector2(10, 60)
	time_label.add_theme_font_size_override("font_sizes/font_size", 18)
	time_label.add_theme_color_override("font_color", Color.YELLOW)
	add_child(time_label)
	
	# Inventory Label
	inventory_label.text = "Inventory: "
	inventory_label.position = Vector2(10, 85)
	inventory_label.add_theme_font_size_override("font_sizes/font_size", 14)
	inventory_label.add_theme_color_override("font_color", Color.WHITE)
	add_child(inventory_label)
	
	# Crosshair
	draw_crosshair()
	
	# Connect to day/night cycle
	if day_night_cycle:
		day_night_cycle.time_changed.connect(_on_time_changed)

func draw_crosshair():
	crosshair_control = Control.new()
	add_child(crosshair_control)
	
	# Connect to draw signal to render crosshair
	crosshair_control.draw.connect(_on_crosshair_draw)

func _on_crosshair_draw():
	var center = get_viewport().get_visible_rect().get_center()
	var size = 10
	var thickness = 2
	var color = Color(1, 1, 1, 0.7)
	
	# Horizontal line
	crosshair_control.draw_line(center - Vector2(size, 0), center + Vector2(size, 0), color, thickness)
	# Vertical line
	crosshair_control.draw_line(center - Vector2(0, size), center + Vector2(0, size), color, thickness)
	
	# Center dot
	crosshair_control.draw_circle(center, 2, color)

func update_health(current: int, max_health: int):
	health_label.text = "Health: %d/%d" % [current, max_health]

func update_hunger(current: int, max_hunger: int):
	hunger_label.text = "Hunger: %d/%d" % [current, max_hunger]

func update_inventory(inventory: Dictionary):
	var inv_text = "Inventory: "
	for block_type in inventory:
		if inventory[block_type] > 0:
			inv_text += "%s: %d  " % [block_type.capitalize(), inventory[block_type]]
	inventory_label.text = inv_text

func _on_time_changed(new_time: float):
	var time_of_day = day_night_cycle.get_time_of_day()
	var hours = int(new_time * 24)
	time_label.text = "Time: %s (%02d:00)" % [time_of_day, hours]
