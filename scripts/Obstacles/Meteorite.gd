extends Area2D

const damage_sound = preload("res://assets/Obstacles/impactMetal_003.mp3")

@export var lives = 10
@export var speed = 10
var rotation_faktor = randi_range(1, 5)

func _physics_process(delta: float) -> void:
	# Korrekte Bewegung nach unten
	global_position -= Vector2(0, -speed)
	# Kontinuierliche Rotation
	global_rotation_degrees += speed * 10 * rotation_faktor * delta

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		DestroyAudio.damage_spaceship_sound()
		# Deferred Entfernen des Meteoriten
		call_deferred("queue_free")
		Globals.current_lives -= 1
		print(Globals.current_lives)
		
		if Globals.current_lives <= 0:
			get_tree().change_scene_to_file("res://scenes/EndScreen.tscn")
			body.queue_free()

func receiveDamage(damage: int):
	lives -= damage
	print(lives)
	
	if lives <= 0:
		Globals.current_points += 20
		# Deferred Entfernen des Meteoriten
		call_deferred("queue_free")
		DestroyAudio.destroy_obstacle_sound()
	else:
		$AudioStreamPlayer2D.stream = damage_sound
	
	$AudioStreamPlayer2D.play()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	# Hier ist queue_free sicher, da es nicht im Physik-Callback liegt
	queue_free()
