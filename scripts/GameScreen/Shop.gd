extends Control

@export var enabled = false

var count_speed_upgrades: int = 0
var count_shotPower_upgrades: int = 0
var count_shotRate_upgrades: int = 0

var speedPrice: int = 20
var shotPowerPrice: int = 40
var shotRatePrice: int = 100

# Labels displaying current values
@onready var LblCurrentSpeed = $PanelContainer/VBoxContainer/VBoxContainer3/HBoxContainer/LblCurrentSpeed
@onready var LblCurrentShotPower = $PanelContainer/VBoxContainer/VBoxContainer2/HBoxContainer/LblCurrentShotPower
@onready var LblCurrentShotRate = $PanelContainer/VBoxContainer/VBoxContainer/HBoxContainer/LblCurrentShotRate

# Labels displaying new upgraded values
@onready var LblNewSpeed = $PanelContainer/VBoxContainer/VBoxContainer3/HBoxContainer/LblNewSpeed
@onready var LblNewShotPower = $PanelContainer/VBoxContainer/VBoxContainer2/HBoxContainer/LblNewShotPower
@onready var LblNewShotRate = $PanelContainer/VBoxContainer/VBoxContainer/HBoxContainer/LblNewShotRate

# Labels displaying the prices for upgrades
@onready var LblSpeedPrice = $PanelContainer/VBoxContainer/VBoxContainer3/LblSpeedPrice
@onready var LblShotPowerPrice = $PanelContainer/VBoxContainer/VBoxContainer2/LblShotPowerPrice
@onready var LblShotRatePrice = $PanelContainer/VBoxContainer/VBoxContainer/LblShotRatePrice

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.hide()  # Initially hide the upgrade panel

# Loads the current and potential new upgrade values into their respective labels.
func load_current_values():
	# Display current upgrade values
	LblCurrentSpeed.text = str(Globals.current_speed)
	LblCurrentShotPower.text = str(Globals.current_shotPower)
	LblCurrentShotRate.text = str(Globals.current_shotRate) + "s"

	# Calculate and display new upgrade values
	LblNewSpeed.text = "➝ " + str(Globals.current_speed + 100)
	LblNewShotPower.text = "➝ " + str(Globals.current_shotPower + 1)
	
	if Globals.current_shotRate >= 0.5:
		LblNewShotRate.text = "➝ " + str(Globals.current_shotRate - 0.5) + "s"
	else:
		LblNewShotRate.text = "➝ 0s"
		
	# Hide shot rate upgrade options if already at minimum
	if Globals.current_shotRate == 0:
		$PanelContainer/VBoxContainer/VBoxContainer/LblShotRatePrice.visible = false
		$PanelContainer/VBoxContainer/VBoxContainer/BtnBuyShotRate.visible = false
	
	# Display the cost for each upgrade
	LblSpeedPrice.text = "Cost: " + str(speedPrice) + " Points"
	LblShotPowerPrice.text = "Cost: " + str(shotPowerPrice) + " Points"
	LblShotRatePrice.text = "Cost: " + str(shotRatePrice) + " Points"

# Pauses the game and displays the upgrade panel with current values.
func pause():
	get_tree().paused = true  # Pause the game
	$AnimationPlayer.play("Blur")  # Play blur animation
	self.show()  # Show the upgrade panel
	load_current_values()  # Load the current and new values

# Resumes the game and hides the upgrade panel.
func resume():
	get_tree().paused = false  # Unpause the game
	$AnimationPlayer.play_backwards("Blur")  # Reverse the blur animation
	self.hide()  # Hide the upgrade panel

# Callback function for the resume button press.
func _on_btn_resume_pressed() -> void:
	resume()  # Resume the game

# Handles input events to toggle the upgrade panel.
func _input(_event: InputEvent) -> void:
	handle_input()

# Checks for specific input actions to pause or resume the upgrade panel.
func handle_input() -> void:
	if not enabled:
		return
	
	if Input.is_action_just_pressed("Shop") and not get_tree().paused:
		pause()  # Open the upgrade panel
	elif Input.is_action_just_pressed("Shop") and get_tree().paused:
		resume()  # Close the upgrade panel

# --- Upgrade Purchase Functions ---

# Handles the purchase of a speed upgrade.
func _on_btn_buy_speed_pressed() -> void:
	if Globals.current_points >= speedPrice:
		Globals.current_points -= speedPrice  # Deduct points
		Globals.current_speed += 100  # Increase speed
		speedPrice += 10  # Increase the price for the next upgrade
		load_current_values()  # Refresh the displayed values

# Handles the purchase of a shot power upgrade.
func _on_btn_buy_shot_power_pressed() -> void:
	if Globals.current_points >= shotPowerPrice:
		Globals.current_points -= shotPowerPrice  # Deduct points
		Globals.current_shotPower += 1  # Increase shot power
		shotPowerPrice += 20  # Increase the price for the next upgrade
		load_current_values()  # Refresh the displayed values

# Handles the purchase of a shot rate upgrade.
func _on_btn_buy_shot_rate_pressed() -> void:
	if Globals.current_points >= shotRatePrice:
		Globals.current_points -= shotRatePrice  # Deduct points
		
		# Decrease shot rate if possible
		if Globals.current_shotRate >= 0.5:
			Globals.current_shotRate -= 0.5
		else:
			Globals.current_shotRate = 0  # Set to minimum if below threshold
		
		shotRatePrice += 50  # Increase the price for the next upgrade
		load_current_values()  # Refresh the displayed values
