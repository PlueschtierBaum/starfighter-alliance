extends Button

@onready var file_dialog = $FileDialog  # Reference to the FileDialog node
@onready var dialog = $AcceptDialog  # Reference to the AcceptDialog node

# Called when the node enters the scene tree for the first time.
func _ready():
	# Set minimum and initial size for the FileDialog
	file_dialog.min_size = Vector2(600, 400)
	file_dialog.size = Vector2(800, 600)
	file_dialog.filters = ["*.json"]  # Filter to show only JSON files

# Called when the button is pressed.
func _pressed():
	file_dialog.popup()  # Show the FileDialog

# Callback function when a file is selected in the FileDialog.
func _on_file_dialog_file_selected(path: String) -> void:
	load_json(path)
	print("JSON file read successfully.")

# Sets an integer global variable if the value is valid.
# Ensures the value is a float representing an integer and meets specific conditions.
func set_int_if_valid(spaceship: Dictionary, global_var_name: String, key: String) -> void:
	if spaceship.has(key) and typeof(spaceship[key]) == TYPE_FLOAT:
		var val: float = spaceship[key]
		# Check if the value is an integer
		if floor(val) == val:
			var int_val = int(val)
			# If the key is "lives", ensure the value is not negative
			if key == "lives" and int_val < 0:
				# Do not apply negative values for 'lives'
				return
			# Otherwise, set the global variable as usual
			Globals.set(global_var_name, int_val)

# Sets a float global variable if the value is valid.
func set_float_if_valid(spaceship: Dictionary, global_var_name: String, key: String) -> void:
	if spaceship.has(key) and typeof(spaceship[key]) == TYPE_FLOAT:
		Globals.set(global_var_name, float(spaceship[key]))

# Loads and parses the JSON configuration file.
func load_json(file_path):
	var file = FileAccess.open(file_path, FileAccess.ModeFlags.READ)
	if not file:
		dialog.dialog_text = "Unable to open file: %s" % file_path
		dialog.popup_centered()
		return

	var json_content = file.get_as_text()
	file.close()

	var json = JSON.new()
	var parse_error = json.parse(json_content)
	if parse_error != OK:
		dialog.dialog_text = "Error parsing the JSON file."
		dialog.popup_centered()
		return

	var parsed_data = json.get_data()
	
	# Verify that "spaceships" exists and is an array
	if not parsed_data.has("spaceships") or typeof(parsed_data["spaceships"]) != TYPE_ARRAY:
		dialog.dialog_text = "No valid 'spaceships' list found."
		dialog.popup_centered()
		return

	var spaceships = parsed_data["spaceships"]
	for spaceship in spaceships:
		# Ensure that a name exists and is a string
		if not spaceship.has("name") or typeof(spaceship["name"]) != TYPE_STRING:
			continue

		match spaceship["name"]:
			"X-Fighter":
				set_int_if_valid(spaceship, "xfighter_lives", "lives")
				set_int_if_valid(spaceship, "xfighter_speed", "speed")
				set_int_if_valid(spaceship, "xfighter_shotPower", "shotPower")
				set_float_if_valid(spaceship, "xfighter_shotRate", "shotRate")

			"Y-Fighter":
				set_int_if_valid(spaceship, "yfighter_lives", "lives")
				set_int_if_valid(spaceship, "yfighter_speed", "speed")
				set_int_if_valid(spaceship, "yfighter_shotPower", "shotPower")
				set_float_if_valid(spaceship, "yfighter_shotRate", "shotRate")

			"Millenium Falcon":
				set_int_if_valid(spaceship, "millenium_lives", "lives")
				set_int_if_valid(spaceship, "millenium_speed", "speed")
				set_int_if_valid(spaceship, "millenium_shotPower", "shotPower")
				set_float_if_valid(spaceship, "millenium_shotRate", "shotRate")

	dialog.dialog_text = "Successfully read."
	file_dialog.hide()
	dialog.popup_centered()
