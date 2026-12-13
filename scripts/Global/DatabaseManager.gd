# res://scripts/Global/DatabaseManager.gd
extends Node

var database: SQLite
var db_path: String = "user://highscore.db"

# Methode zum Setzen des Datenbankpfads (optional, falls überschrieben werden soll)
func set_db_path(path: String) -> void:
	db_path = path

# Called when the node enters the scene tree for the first time.
func _ready():
	database = SQLite.new()
	database.path = db_path
	
	if database.open_db():
		print("Datenbank erfolgreich geöffnet.")
		create_table_if_not_exists()
	else:
		print("Fehler beim Öffnen der Datenbank.")

# Funktion, um die Tabelle zu erstellen (nur, falls sie nicht existiert)
func create_table_if_not_exists() -> void:
	var create_table_query = """
		CREATE TABLE IF NOT EXISTS highscores (
			id INTEGER PRIMARY KEY AUTOINCREMENT,
			date TEXT NOT NULL,
			points INTEGER NOT NULL,
			waves INTEGER NOT NULL
		);
	"""
	database.query(create_table_query)
	
# Methode zum Einfügen eines Highscores
func insert_highscore(date: String, points: int, waves: int) -> bool:
	if not database.is_open():
		print("Datenbankverbindung ist nicht geöffnet.")
		return false
	
	var insert_query = """
		INSERT INTO highscores (date, points, waves)
		VALUES ('%s', %d, %d);
	""" % [date, points, waves]
	
	var success = database.query(insert_query)
	
	if success:
		print("Highscore erfolgreich eingetragen.")
	else:
		print("Fehler beim Eintragen des Highscores.")
	
	return success

# Methode zum Laden der Top-n Scores (optional)
func load_top_n_scores(number: int) -> Array:
	database.query("SELECT * FROM highscores ORDER BY points DESC LIMIT %d" % number)
	
	var result = []
	for i in database.query_result:
		result.append(i)
	
	return result

# Methode zum Schließen der Datenbank (optional)
func close_db() -> void:
	if database and database.is_open():
		database.close()



func _on_btn_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")
