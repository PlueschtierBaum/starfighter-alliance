extends Node2D

func _ready() -> void:
	
	# Dictionary for mapping spaceship IDs to their scene paths.
	var spaceship_scenes = {
		1: "res://scenes/Spaceship/XWing.tscn",
		2: "res://scenes/Spaceship/YFighter.tscn",
		3: "res://scenes/Spaceship/MillenniumFalcon.tscn"
	}

	# Get the scene path based on the current spaceship ID, or use a default path if not found.
	var scene_path = spaceship_scenes.get(Globals.current_spaceship, "res://scenes/Spaceship/MillenniumFalcon.tscn")

	# Load and instantiate the spaceship scene dynamically at runtime.
	var spaceship_scene = load(scene_path)
	if spaceship_scene:
		var spaceship_instance = spaceship_scene.instantiate()
		spaceship_instance.position = Vector2(960, 880)
		add_child(spaceship_instance)
	else:
		print("Error: Scene could not be loaded: ", scene_path)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$Lives.text = "Leben: " + str(Globals.current_lives)
	$Points.text = "Punkte: " + str(Globals.current_points)
