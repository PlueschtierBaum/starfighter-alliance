extends ItemList

var database_manager

func _ready() -> void:
	# DatabaseManager instanziieren
	database_manager = preload("res://scripts/Global/DatabaseManager.gd").new()
	
	# Explizit die ready-Methode des DatabaseManagers aufrufen
	database_manager._ready()

	# Highscores laden
	var top_scores = database_manager.load_top_n_scores(20)
	for entry in top_scores:
		# Angenommen, entry enthält die Keys "date", "points", und "waves"
		var text = "Datum: %s | Punkte: %d | Wellen: %d" % [entry["date"], entry["points"], entry["waves"]]
		add_item(text)
