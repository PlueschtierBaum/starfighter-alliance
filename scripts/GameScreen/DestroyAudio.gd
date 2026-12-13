###
#
# DestroyAudio class can play spaceship and obstacle destroy sounds and damage
# sound globally.
extends AudioStreamPlayer2D

const destroy_obstacle = preload("res://assets/Obstacles/explosionCrunch_000.mp3")
const destroy_spaceship = preload("res://assets/GameScreen/explosionCrunch_003.mp3")
const damage_spaceship = preload("res://assets/GameScreen/Hurting The Robot.wav")

func destroy_obstacle_sound():
	stream = destroy_obstacle
	play()

func destroy_spaceship_sound():
	stream = destroy_spaceship
	play()

func damage_spaceship_sound():
	stream = damage_spaceship
	play()
