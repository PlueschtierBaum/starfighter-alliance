extends Control

@onready var background = $BackgroundLeft
@onready var shader_material = background.material as ShaderMaterial
@onready var label_lives = $"./VBoxContainer/Lives"
@onready var label_speed = $"./VBoxContainer/Speed"
@onready var label_shotPower = $"./VBoxContainer/ShotPower"
@onready var label_shotRate = $"./VBoxContainer/ShotRate"


var total_offset = 0.0
var is_active = false

func _ready() -> void:
	self.modulate = Color(0.2, 0.2, 0.2, 1)
	label_lives.text = "Leben: " + str(Globals.xfighter_lives)
	label_speed.text = "Geschwindigkeit: " + str(Globals.xfighter_speed)
	label_shotPower.text = "Schaden: " + str(Globals.xfighter_shotPower)
	label_shotRate.text = "Feuerrate: " + str(Globals.xfighter_shotRate) + "s"

func _process(delta: float) -> void:
	if is_active:
		total_offset -= delta * 0.1
	shader_material.set_shader_parameter("offset", total_offset)

func _on_left_mouse_entered() -> void:
	is_active = true
	self.modulate = Color(1, 1, 1, 1)  # Zurücksetzen auf normale Farbe

func _on_left_mouse_exited() -> void:
	is_active = false
	self.modulate = Color(0.2, 0.2, 0.2, 1)  # Graues Overlay anwenden


func _on_left_gui_input(event: InputEvent) -> void:
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed):
		Globals.current_spaceship = 1
		Globals.current_color = 1
		Globals.current_lives = Globals.xfighter_lives
		Globals.current_speed = Globals.xfighter_speed
		Globals.current_shotPower = Globals.xfighter_shotPower
		Globals.current_shotRate = Globals.xfighter_shotRate
		$"../../SelectColor/Spaceship".texture = preload("res://assets/Spaceships/XWing/XWing_Red.png")
		$"../../SelectColor/OptionButton".select(0)
		$"..".visible = false
