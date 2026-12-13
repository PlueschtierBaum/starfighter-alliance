extends Button

func _on_pressed() -> void:
	$"../../SelectSpaceship".visible = true
	get_tree().change_scene_to_file("res://scenes/GameScreen/GameScreen.tscn")
