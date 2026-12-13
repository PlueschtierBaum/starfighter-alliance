extends Control

# Callback function triggered when the "Start Game" button is pressed.
func _on_btn_start_game_pressed() -> void:
	# Change the current scene to the Spaceship Selection Screen.
	get_tree().change_scene_to_file("res://scenes/SpaceshipSelectionScreen/SpaceshipSelectionScreen.tscn")

# Callback function triggered when the "Highscore" button is pressed.
func _on_btn_highscore_pressed() -> void:
	# Change the current scene to the Highscore Screen.
	get_tree().change_scene_to_file("res://scenes/HighscoreScreen.tscn");

# Callback function triggered when the "Quit Game" button is pressed.
func _on_btn_quit_game_pressed() -> void:
	# Exit the game.
	get_tree().quit();

# Callback function triggered when the mouse enters the "Start Game" button area.
func _on_btn_start_game_mouse_entered() -> void:
	# Play the button hover sound.
	ButtonAudio.play_click()

# Callback function triggered when the mouse enters the "Highscore" button area.
func _on_btn_highscore_mouse_entered() -> void:
	# Play the button hover sound.
	ButtonAudio.play_click()

# Callback function triggered when the mouse enters the "Load Config" button area.
func _on_btn_load_config_mouse_entered() -> void:
	# Play the button hover sound.
	ButtonAudio.play_click()

# Callback function triggered when the mouse enters the "Quit Game" button area.
func _on_btn_quit_game_mouse_entered() -> void:
	# Play the button hover sound.
	ButtonAudio.play_click()
