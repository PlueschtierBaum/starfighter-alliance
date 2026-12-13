# GdUnit generated TestSuite
class_name DatabaseManagerTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

const TEST_DB_PATH = "user://test_highscore.db"

func before_each():
	# Ensure that the DatabaseManager is available as an Autoload
	assert(DatabaseManager != null, "DatabaseManager is not set up as an Autoload.")
	
	# Set the database path to the test database
	DatabaseManager.set_db_path(TEST_DB_PATH)
	
	# Initialize the test database
	DatabaseManager._ready()  # Simulate the `_ready()` call to ensure the table is created.
	
	# Clear the highscore table before each test
	_reset_database()

func after_each():
	# Optional: Additional cleanup after each test
	_reset_database()  # Or delete the file if not needed
	var file = FileAccess.open(TEST_DB_PATH, FileAccess.WRITE)
	if file:
		file.remove()

func _reset_database():
	DatabaseManager.database.query("DELETE FROM highscores")

# Test 1: Verifies that saving a higher highscore updates the top 10 list.
func test_saving_higher_score_updates_top_list() -> void:
	before_each()

	# Arrange: Create 10 entries with ascending points
	for i in range(1, 11):
		var date_str = "2024-12-06"
		var points = i * 100  # 100, 200, ..., 1000
		var waves = 5
		var insert_query = "INSERT INTO highscores (date, points, waves) VALUES ('%s', %d, %d)" % [date_str, points, waves]
		var insert_result = DatabaseManager.database.query(insert_query)
		assert_bool(insert_result).is_true()
	
	# Act: Insert a new highscore with higher points
	var better_points = 2000
	var better_date = "2024-12-07"
	var better_waves = 10
	var better_insert_query = "INSERT INTO highscores (date, points, waves) VALUES ('%s', %d, %d)" % [better_date, better_points, better_waves]
	var better_insert_result = DatabaseManager.database.query(better_insert_query)
	assert_bool(better_insert_result).is_true()

	# Load the top 10 scores
	var top_scores = DatabaseManager.load_top_n_scores(10)

	# Assert: The new highscore should be at the top
	assert_int(top_scores.size()).is_equal(10)
	var top_entry = top_scores[0]
	assert_int(top_entry["points"]).is_equal(better_points)
	assert_that(top_entry["date"]).is_equal(better_date)
	assert_int(top_entry["waves"]).is_equal(better_waves)

# Test 2: Verifies that load_top_n_scores returns only n entries and that they are correctly sorted.
func test_load_top_n_scores_returns_correct_count_and_order() -> void:
	before_each()
	
	# Arrange: Create 15 entries with ascending points
	for i in range(1, 16):
		var date_str = "2024-12-06"
		var points = i * 100  # 100, 200, ..., 1500
		var waves = 5
		var insert_query = "INSERT INTO highscores (date, points, waves) VALUES ('%s', %d, %d)" % [date_str, points, waves]
		var insert_result = DatabaseManager.database.query(insert_query)
		assert_bool(insert_result).is_true()

	# Act: Load the top 10 scores
	var top_n = 10
	var top_scores = DatabaseManager.load_top_n_scores(top_n)

	# Assert: Exactly 10 entries should be returned
	assert_int(top_scores.size()).is_equal(top_n)

	# Check that the highscores are correctly sorted in descending order
	for i in range(0, top_n - 1):
		var current_score = top_scores[i]["points"]
		var next_score = top_scores[i + 1]["points"]
		
		assert_bool(current_score > next_score).is_true()

	# Additionally: Verify specific values
	assert_int(top_scores[0]["points"]).is_equal(1500)
	assert_int(top_scores[9]["points"]).is_equal(600)
