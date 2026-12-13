# GdUnit generated TestSuite
class_name XWingTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

const __source = "res://scripts/Spaceships/XWing.gd"
const FRAME_DELTA = 1.0 / 60.0

# Sets up the spaceship for the tests.
func _setup_spaceship() -> CharacterBody2D:
	
	for spaceship in _find_spaceships():
		spaceship.queue_free()
	
	var spaceship = preload(__source).new()
	
	# Add mock nodes
	var skin = Sprite2D.new()
	skin.name = "Skin"
	spaceship.add_child(skin)

	var marker1 = Marker2D.new()
	marker1.name = "Marker2D"
	spaceship.add_child(marker1)

	var marker2 = Marker2D.new()
	marker2.name = "Marker2D2"
	spaceship.add_child(marker2)

	var cooldown = Timer.new()
	cooldown.name = "Cooldown"
	cooldown.one_shot = true
	cooldown.process_callback = Timer.TIMER_PROCESS_IDLE
	spaceship.add_child(cooldown)
	
	add_child(spaceship)
	
	spaceship._ready()

	return spaceship

# Finds all projectiles in the SceneTree.
func _find_projectiles() -> Array:
	var projectiles = []
	for child in get_tree().get_root().get_children():
		if child is Projectile:
			projectiles.append(child)
	return projectiles

# Finds all spaceships (`XWing`) in the SceneTree.
func _find_spaceships() -> Array:
	var spaceships = []
	for child in get_tree().get_root().get_children():
		if child is XWing:
			spaceships.append(child)
	return spaceships

# Simulates a specific number of frames for the given spaceship.
func _simulate_frame(spaceship: CharacterBody2D, frames: int = 1) -> void:
	for i in range(frames):
		spaceship._physics_process(FRAME_DELTA)

# Test 1: Checks if shooting spawns two projectiles.
func test_shoot_spawns_two_projectiles() -> void:
	Globals.current_shotPower = 5
	Globals.current_shotRate = 0  # No cooldown
	var spaceship = _setup_spaceship()

	# Initially, there should be no projectiles in the SceneTree
	var initial_projectiles = _find_projectiles()
	assert_int(initial_projectiles.size()).is_equal(0)
	
	# Trigger shooting
	spaceship.shoot()
	
	# Check if two new projectiles have been added
	var projectiles = _find_projectiles()
	assert_that(projectiles.size()).is_equal(2)

	# Check if the projectiles have the correct damage
	for projectile in projectiles:
		assert_that(projectile.damage).is_equal(5)

# Test 2: Movement to the left.
func test_movement_left() -> void:
	Globals.current_speed = 200
	var spaceship = _setup_spaceship()
	Input.action_press("move_left")
	_simulate_frame(spaceship)
	Input.action_release("move_left")
	assert_that(spaceship.velocity.x).is_equal_approx(-200.0, 0.1)
	assert_that(spaceship.velocity.y).is_equal_approx(0.0, 0.1)

# Test 3 Movement to the right.
func test_movement_right() -> void:
	Globals.current_speed = 200
	var spaceship = _setup_spaceship()
	Input.action_press("move_right")
	_simulate_frame(spaceship)
	Input.action_release("move_right")
	assert_that(spaceship.velocity.x).is_equal_approx(200.0, 0.1)
	assert_that(spaceship.velocity.y).is_equal_approx(0.0, 0.1)
	
# Test 4: Diagonal movement to the right and upwards.
func test_movement_diagonal_right_up() -> void:
	Globals.current_speed = 300
	var spaceship = _setup_spaceship()
	Input.action_press("move_right")
	Input.action_press("move_up")
	_simulate_frame(spaceship)
	Input.action_release("move_right")
	Input.action_release("move_up")

	var expected_velocity = Vector2(300, -300).normalized() * 300
	assert_that(spaceship.velocity.x).is_equal_approx(expected_velocity.x, 0.1)
	assert_that(spaceship.velocity.y).is_equal_approx(expected_velocity.y, 0.1)

# Test 5: That no movement occurs when there is no input.
func test_no_movement_when_no_input() -> void:
	Globals.current_speed = 200
	var spaceship = _setup_spaceship()
	_simulate_frame(spaceship)
	assert_that(spaceship.velocity.x).is_equal_approx(0.0, 0.1)
	assert_that(spaceship.velocity.y).is_equal_approx(0.0, 0.1)
	
# Test 6: Collision with a meteorite.
func test_meteorite_collision() -> void:
	# Arrange
	Globals.current_lives = 3  # Example: the spaceship has 3 lives
	Globals.current_speed = 200
	var spaceship = _setup_spaceship()
	spaceship.global_position = Vector2(100, 300)  # Place spaceship further down

	var meteorite_scene = preload("res://scenes/Obstacle/Meteorite.tscn")
	var meteorite = meteorite_scene.instantiate()
	meteorite.speed = 50
	meteorite.global_position = Vector2(100, 200)
	meteorite.monitoring = true
	meteorite.monitorable = true

	add_child(meteorite)

	assert_signal(meteorite).wait_until(1000).is_emitted("body_entered", [spaceship])

# Test 7: If projectiles spawn at the marker positions.
func test_projectiles_spawn_at_marker_positions() -> void:
	Globals.current_shotPower = 5
	Globals.current_shotRate = 0  # No cooldown
	var spaceship = _setup_spaceship()

	# Save the marker positions before shooting
	var marker_pos_1 = spaceship.get_node("Marker2D").global_position
	var marker_pos_2 = spaceship.get_node("Marker2D2").global_position

	for projectile in _find_projectiles():
		projectile.queue_free()

	# Create a timer that times out immediately (0.1 seconds)
	var timer = get_tree().create_timer(0.1)
	await timer.timeout

	# Trigger shooting
	spaceship.shoot()
	
	# Check if two new projectiles have been added
	var projectiles = _find_projectiles()
	assert_that(projectiles.size()).is_equal(2)

	# Check if the projectiles spawn at the marker positions
	assert_that(projectiles[0].global_position.x).is_equal_approx(marker_pos_1.x, 0.01)
	assert_that(projectiles[0].global_position.y).is_equal_approx(marker_pos_1.y, 0.01)
	assert_that(projectiles[1].global_position.x).is_equal_approx(marker_pos_2.x, 0.01)
	assert_that(projectiles[1].global_position.y).is_equal_approx(marker_pos_2.y, 0.01)

# Test 8: If the game starts without errors.
func test_game_starts_without_errors() -> void:
	# Act: Load the main scene (StartScreen, MainScene, etc.)
	var start_scene = preload("res://scenes/StartScreen.tscn")
	var instance = start_scene.instantiate()
	add_child(instance)
	
	# Assert: Scene should be successfully instantiated and added to the tree
	assert_that(instance).is_not_null()
	assert_that(instance.is_inside_tree()).is_true()
