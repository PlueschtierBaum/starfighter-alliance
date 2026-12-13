extends Control

@onready var item_list = $ItemList
@onready var LblPoints = $LblPoints
@onready var LblWaves = $LblWaves
@onready var spaceship = $Spaceship

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Stop any existing spaceship sounds
	DestroyAudio.destroy_spaceship_sound()
	
	# Update the points and waves labels with current values
	LblPoints.text = "Points: " + str(Globals.current_points)
	LblWaves.text = "Waves: " + str(Globals.current_waves)
	
	# Determine the texture path based on the selected spaceship and color
	var spaceship_texture_path = "res://assets/Spaceships/"
	
	match Globals.current_spaceship:
		1:
			spaceship_texture_path += "XWing/XWing_"
		2:
			spaceship_texture_path += "YFighter/YFighter_"
		3:
			spaceship_texture_path += "MillenniumFalcon/MillenniumFalcon_"
			
	spaceship_texture_path += Globals.availably_colors.get(Globals.current_color) + ".png"
	
	# Load and set the spaceship texture
	spaceship.texture = load(spaceship_texture_path)

	# Update the highscore in the database
	_update_highscore()
	
	# Load and display the top 10 high scores
	_display_top_highscores()

# Function to record the highscore in the database
func _update_highscore() -> void:
	var points = Globals.current_points
	var waves = Globals.current_waves

	# Get the current date and time
	var date_dict = Time.get_datetime_dict_from_system()
	var datetime = "%d-%02d-%02d %02d:%02d:%02d" % [
		date_dict.year,
		date_dict.month,
		date_dict.day,
		date_dict.hour,
		date_dict.minute,
		date_dict.second
	]

	var database_manager = DatabaseManager
	database_manager.set_db_path("user://highscore.db")
	database_manager.database.close_db()

	# Attempt to open the database and insert the new highscore
	if database_manager.database.open_db():
		var insert_query = """
			INSERT INTO highscores (date, points, waves)
			VALUES ('%s', %d, %d);
		""" % [datetime, points, waves]
		database_manager.database.query(insert_query)
		database_manager.database.close_db()
		print("Highscore successfully recorded.")
	else:
		print("Error opening the database to record the highscore.")

# Function to display the Top 10 Highscores
func _display_top_highscores() -> void:
	var database_manager = DatabaseManager
	database_manager.set_db_path("user://highscore.db")
	
	# Attempt to open the database and retrieve the top scores
	if database_manager.database.open_db():
		# Load the top 10 entries
		var top_scores = database_manager.load_top_n_scores(10)
		item_list.clear()
		for entry in top_scores:
			var text = "Date: %s | Points: %d | Waves: %d" % [
				entry["date"], entry["points"], entry["waves"]
			]
			item_list.add_item(text)
		database_manager.database.close_db()
	else:
		print("Error opening the database to retrieve the Top 10 list.")

# Callback function for when the button is pressed
func _on_button_pressed() -> void:
	# Reset global variables to default values
	Globals.current_spaceship = 0
	Globals.current_color = 0
	Globals.current_points = 0
	Globals.current_waves = 0
	# Change the scene back to the Start Screen
	get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")
