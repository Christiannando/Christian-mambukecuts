extends Node3D
class_name DayNightCycle

# Time management
var current_time = 0.0  # 0 = midnight, 0.5 = noon
var day_length = 300.0  # 5 minutes per day (300 seconds)
var is_day = true

# References
@onready var sun = get_parent().get_node("DirectionalLight3D")
@onready var environment = get_parent().get_node("WorldEnvironment/Environment")

# Signals
signal time_changed(new_time: float)
signal day_started
signal night_started

func _ready():
	if sun == null or environment == null:
		print("Warning: Sun or Environment not found!")
		return
	
	current_time = 0.3  # Start at day

func _process(delta):
	# Update time
	current_time += delta / day_length
	if current_time >= 1.0:
		current_time -= 1.0
	
	# Update environment
	update_environment()
	
	# Check day/night transition
	check_day_night_transition()
	
	time_changed.emit(current_time)

func update_environment():
	# Calculate sun position based on time
	# 0.25 = sunrise, 0.5 = noon, 0.75 = sunset
	var sun_angle = (current_time - 0.25) * PI
	
	if sun:
		sun.rotation.x = sin(sun_angle) * 1.2
		sun.rotation.y = -PI / 4
		
		# Adjust light intensity
		var light_intensity = max(0.2, sin(sun_angle) + 0.2)
		sun.energy_multiplier = light_intensity * 3.0
	
	if environment:
		# Change sky color based on time
		var sky_color: Color
		if current_time < 0.25:  # Night
			sky_color = Color(0.1, 0.1, 0.2)
		elif current_time < 0.5:  # Sunrise to Noon
			var t = (current_time - 0.25) / 0.25
			sky_color = Color(0.1, 0.1, 0.2).lerp(Color(0.53, 0.81, 0.92), t)
		elif current_time < 0.75:  # Noon to Sunset
			var t = (current_time - 0.5) / 0.25
			sky_color = Color(0.53, 0.81, 0.92).lerp(Color(1.0, 0.6, 0.2), t)
		else:  # Sunset to Night
			var t = (current_time - 0.75) / 0.25
			sky_color = Color(1.0, 0.6, 0.2).lerp(Color(0.1, 0.1, 0.2), t)
		
		environment.background_color = sky_color
		
		# Adjust ambient light
		var ambient_intensity = max(0.3, sin((current_time - 0.25) * PI) + 0.3)
		environment.ambient_light_energy = ambient_intensity

func check_day_night_transition():
	var was_day = is_day
	
	if current_time > 0.25 and current_time < 0.75:
		is_day = true
	else:
		is_day = false
	
	# Emit signals on transition
	if is_day and not was_day:
		day_started.emit()
		print("Day started!")
	elif not is_day and was_day:
		night_started.emit()
		print("Night started!")

func get_time_of_day() -> String:
	if current_time < 0.25:
		return "Night"
	elif current_time < 0.5:
		return "Morning"
	elif current_time < 0.75:
		return "Afternoon"
	else:
		return "Evening"

func get_current_time() -> float:
	return current_time

func is_night() -> bool:
	return not is_day
