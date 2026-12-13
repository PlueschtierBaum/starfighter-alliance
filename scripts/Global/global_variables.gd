extends Node

var millenium_lives = 10
var millenium_speed = 300
var millenium_shotPower = 1
var millenium_shotRate = 1

var xfighter_lives = 3
var xfighter_speed = 800
var xfighter_shotPower = 2
var xfighter_shotRate = 0.5

var yfighter_lives = 4
var yfighter_speed = 600
var yfighter_shotPower = 3
var yfighter_shotRate = 0.8





var current_lives = 3
var current_waves = 0
var current_points = 0
var current_speed = 0
var current_shotPower = 1
var current_shotRate = 1

# 1: X-Fighter
# 2: Y-Fighter
# 3: Millennium Falcon
var current_spaceship = 0

# 1: RED
# 2: BLUE
# 3: YELLOW
# 4: ORANGE
# 5: GREEN
# 6: VIOLET
# 7: WHITE
# 8: BLACK
# 9: TRANSPARENT
var current_color = 1

var availably_colors = {
	1: "Red",
	2: "Blue",
	3: "Yellow",
	4: "Orange",
	5: "Green",
	6: "Violet",
	7: "White",
	8: "Black",
	9: "Transparent"
}
