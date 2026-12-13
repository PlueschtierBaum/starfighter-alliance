extends Control

func _on_color_selected(index: int) -> void:
	var folder

	if Globals.current_spaceship == 1:
		folder = "XWing"
	elif Globals.current_spaceship == 2:
		folder = "YFighter"
	else:
		folder = "MillenniumFalcon"

	var path = "res://assets/Spaceships/" + folder + "/" + folder + "_" + Globals.availably_colors[index + 1] + ".png"
	$Spaceship.texture = load(path)
	Globals.current_color = index + 1

func _on_btn_random_color_pressed() -> void:
	var script = load("res://scripts/SpaceshipSelectionScreen/ServerHandler.cs") as CSharpScript
	if script == null:
		print("Fehler beim Laden des C#-Skripts.")
		return

	var ServerHandler = script.new()
	add_child(ServerHandler)  # Füge den ServerHandler dem Szenenbaum hinzu, falls nötig

	var result = ServerHandler.GetCodeAndColor()
	if result != null and result.has("code") and result.has("color"):
		var code = result["code"]
		var color_name = result["color"]
		print("Empfangener Code: ", code)
		print("Empfangene Farbe: ", color_name)

		# Farbe zuweisen
		Globals.current_color = get_color_id(color_name)
		$OptionButton.select(Globals.current_color - 1)
		print("Aktuelle Farbe gesetzt auf ID: ", Globals.current_color)

		# Raumschiff-Textur aktualisieren
		_update_spaceship_texture()
	else:
		print("Keine Internetverbindung oder Fehler beim Abrufen der Farbe. Verwende lokale Zufallsfarbe.")
		Globals.current_color = get_random_color_local()
		_update_spaceship_texture()
		$OptionButton.select(Globals.current_color - 1)

func get_random_color_local() -> int:
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	return rng.randi_range(1, 9)

func get_color_id(color_name):
	for id in Globals.availably_colors:
		if Globals.availably_colors[id].to_lower() == color_name.to_lower():
			return id
	return 0  # 0 zurückgeben, wenn die Farbe nicht gefunden wurde

func _update_spaceship_texture():
	var folder

	if Globals.current_spaceship == 1:
		folder = "XWing"
	elif Globals.current_spaceship == 2:
		folder = "YFighter"
	else:
		folder = "MillenniumFalcon"

	var color_name = Globals.availably_colors[Globals.current_color]
	var path = "res://assets/Spaceships/" + folder + "/" + folder + "_" + color_name + ".png"
	$Spaceship.texture = load(path)




func _on_btn_back_pressed() -> void:
	$"../SelectSpaceship".visible = true
