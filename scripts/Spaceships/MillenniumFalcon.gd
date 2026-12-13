extends CharacterBody2D

const projectile = preload("res://scenes/Spaceship/projectile.tscn")

@onready var marker_2d = $Marker2D
@onready var cooldown = $Cooldown
@onready var shootingsound = $ShootingSound
@onready var movingsound = $MovingSound


func shoot():
	var bulletNode = projectile.instantiate()
	get_tree().root.add_child(bulletNode)
	bulletNode.damage = Globals.current_shotPower
	bulletNode.global_position = marker_2d.global_position
	if Globals.current_shotRate == 0:
		cooldown.stop()  # Stoppt den Timer, da keine Wartezeit erforderlich ist
	else:
		cooldown.wait_time = Globals.current_shotRate
		cooldown.start()  # Stellt sicher, dass der Timer läuft
	
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Skin.texture = load("res://assets/Spaceships/MillenniumFalcon/MillenniumFalcon_" + Globals.availably_colors.get(Globals.current_color) + ".png")
	cooldown.wait_time = Globals.current_shotRate

func play_moving_sound():
	if movingsound == null:
		return
		
	if not movingsound.playing:
		movingsound.play()

func stop_moving_sound():
	if movingsound == null:
		return
		
	if movingsound.playing:
		movingsound.stop()

func _physics_process(_delta):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("move_left"):
		direction.x -= 1  # Links
		play_moving_sound()
	if Input.is_action_pressed("move_right"):
		direction.x += 1  # Rechts
		play_moving_sound()
	if Input.is_action_pressed("move_up"):
		direction.y -= 1  # Oben
		play_moving_sound()
	if Input.is_action_pressed("move_down"):
		direction.y += 1  # Unten
		play_moving_sound()

	if Input.is_action_just_pressed("shoot") and cooldown.is_stopped():
		shoot()
		if shootingsound != null:
			shootingsound.play()

	# Normiere die Richtung und multipliziere mit der Geschwindigkeit
	if direction != Vector2.ZERO:
		direction = direction.normalized() * Globals.current_speed
		velocity = direction
	else:
		velocity = Vector2.ZERO
		stop_moving_sound()

	move_and_slide()
