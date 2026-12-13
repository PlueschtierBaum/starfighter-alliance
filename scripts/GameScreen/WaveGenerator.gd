extends Node2D

var speed = 3.0  # Initial speed (changed to float to ensure floating-point division)
var screen_height = 1080  # Screen height in pixels
var current_timeout = 0.0  # Timer duration based on speed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_timer()  # Initialize the timer
	spawnWave(3)  # Spawn the first wave with speed 3

var obstacleTypes = {
	1: load("res://scenes/Obstacle/Meteorite.tscn"),
	2: load("res://scenes/Obstacle/Satellite.tscn")
}

func _process(_delta: float) -> void:
	pass  # Currently no processing each frame

# Spawns a wave of obstacles with the specified speed.
func spawnWave(_speed: int) -> void:
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	
	Globals.current_waves += 1  # Increment the current wave count
	Globals.current_points += 5  # Award points for the new wave

	$"../Waves".text = str(Globals.current_waves) + ". Wave"  # Update the wave label

	var gap_index = rng.randi_range(0, 4)  # Choose a random position for the gap (0 to 4)

	for i in range(5):
		# Check if this position is the gap
		if i == gap_index:
			continue  # Skip adding an obstacle at the gap position

		# Select a random obstacle type
		var key = rng.randi_range(1, 2)
		var obstacle_scene = obstacleTypes.get(key)
		
		# Instance the obstacle
		var obstacle_instance = obstacle_scene.instantiate()
		
		obstacle_instance.speed = speed  # Set the obstacle's speed

		# Set the obstacle's position based on the marker
		var marker_node = get_node("Marker2D" + str(i + 1))
		obstacle_instance.global_position = marker_node.global_position

		obstacle_instance.add_to_group("Obstacle")  # Add to the "Obstacle" group

		add_child(obstacle_instance)  # Add the obstacle to the scene

	print("New wave started with speed:", speed)

# Updates the timer based on the current speed.
func update_timer() -> void:
	# Calculate the time required for a wave to exit the screen
	current_timeout = screen_height / (speed * 30)
	print("Calculated interval for the next wave:", current_timeout)

	# Reconfigure the timer
	$Cooldown.stop()
	$Cooldown.wait_time = current_timeout
	$Cooldown.start()

# Called when the cooldown timer times out.
func _on_cooldown_timeout() -> void:
	# Increase speed, capping at 150
	speed = min(speed * 1.1, 150)
	
	spawnWave(speed)  # Spawn a new wave with the updated speed

	update_timer()  # Recalculate and configure the timer
