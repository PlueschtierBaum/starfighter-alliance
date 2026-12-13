extends Timer

var countdown_value = 3  # Startwert des Countdowns

# Called when the node enters die Szene für das erste Mal.
func _ready() -> void:
	$"../Label".visible = true
	self.wait_time = 1  # Timer auf 1 Sekunde setzen
	self.one_shot = false  # Timer wiederholt sich
	$"../Label".text = str(countdown_value)  # Erste Zahl sofort anzeigen
	self.start()  # Timer starten
	get_tree().paused = true
	pass

# Signal wird aufgerufen, wenn der Timer abläuft.
func _on_timeout() -> void:
	if countdown_value > 1:
		countdown_value -= 1  # Countdown-Wert verringern
		$"../Label".text = str(countdown_value)  # Countdown-Wert anzeigen
	elif countdown_value == 1:
		countdown_value -= 1  # Countdown-Wert verringern
		$"../Label".text = "Los!"
	else:
		countdown_value -= 1  # Countdown-Wert verringern
		$"../Label".visible = false
		get_tree().paused = false
		$"../PauseMenu".enabled = true
		$"../Shop".enabled = true
		self.stop()
