extends Control

@export var enabled = false

func _ready() -> void:
	self.hide()

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")
	self.hide()
	enabled = true
	
func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")
	self.show()

func testESC():
	if not enabled:
		return
	
	# Reagiert auf ESC-Taste
	if Input.is_action_just_pressed("Pause"):
		if get_tree().paused:
			print("Weiter")
			resume()
		else:
			print("Pause")
			pause()

func _on_btn_to_start_screen_pressed() -> void:
	Globals.current_spaceship = 0
	Globals.current_color = 0
	Globals.current_points = 0
	Globals.current_waves = 0
	self.hide()
	resume()
	get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")

func _on_btn_continue_pressed() -> void:
	resume()
	
func _input(_event: InputEvent) -> void:
	testESC()
