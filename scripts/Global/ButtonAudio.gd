extends AudioStreamPlayer2D

const click_sound = preload("res://assets/zipclick.mp3")

func _ready():
	self.stream = click_sound

func play_click():
	self.play()
