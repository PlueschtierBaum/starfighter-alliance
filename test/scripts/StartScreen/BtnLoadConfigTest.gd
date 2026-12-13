extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

const __source = 'res://scripts/StartScreen/BtnLoadConfig.gd'
const valide_json = 'res://test/scripts/StartScreen/valide.json'
const invalide_json = 'res://test/scripts/StartScreen/invalide.json'

# This function resets the globals to their default values,
# so that every test starts with a defined base.
func _before():
	Globals.millenium_lives = 10
	Globals.millenium_speed = 300
	Globals.millenium_shotPower = 1
	Globals.millenium_shotRate = 1.0

	Globals.xfighter_lives = 3
	Globals.xfighter_speed = 800
	Globals.xfighter_shotPower = 2
	Globals.xfighter_shotRate = 0.5

	Globals.yfighter_lives = 4
	Globals.yfighter_speed = 600
	Globals.yfighter_shotPower = 3
	Globals.yfighter_shotRate = 0.8

# Helper function to call the load_json
# Here we simply create an instance of the button (if necessary)
func load_config_file(file_path: String):
	_before()
	var btn = auto_free(load("res://scripts/StartScreen/BtnLoadConfig.gd").new())

	var file_dlg = FileDialog.new()
	file_dlg.name = "FileDialog"
	btn.add_child(file_dlg)

	var accept_dlg = AcceptDialog.new()
	accept_dlg.name = "AcceptDialog"
	btn.add_child(accept_dlg)

	btn._ready()

	btn.load_json(file_path)


func test_load_valide_json() -> void:
	# Act
	load_config_file(valide_json)

	# Assert X-Fighter (from valide.json)
	assert_int(Globals.xfighter_lives).is_equal(5)
	assert_int(Globals.xfighter_speed).is_equal(200)
	assert_int(Globals.xfighter_shotPower).is_equal(10)
	assert_that(Globals.xfighter_shotRate).is_equal_approx(0.5, 0.000001)

	# Assert Y-Fighter (from valide.json)
	assert_int(Globals.yfighter_lives).is_equal(3)
	assert_int(Globals.yfighter_speed).is_equal(150)
	assert_int(Globals.yfighter_shotPower).is_equal(10)
	assert_that(Globals.yfighter_shotRate).is_equal_approx(0.3, 0.000001)

	# Assert Millenium Falcon (from valide.json)
	assert_int(Globals.millenium_lives).is_equal(3)
	assert_int(Globals.millenium_speed).is_equal(300) 
	assert_int(Globals.millenium_shotPower).is_equal(20)
	assert_that(Globals.millenium_shotRate).is_equal_approx(0.7, 0.000001)

func test_load_invalide_json() -> void:
	# Act
	load_config_file(invalide_json)

	# Assert X-Fighter (from invalide.json)
	assert_int(Globals.xfighter_lives).is_equal(3)
	assert_int(Globals.xfighter_speed).is_equal(200)
	assert_int(Globals.xfighter_shotPower).is_equal(10)
	assert_that(Globals.xfighter_shotRate).is_equal_approx(0.5, 0.000001)

	# Assert Y-Fighter (from invalide.json)
	assert_int(Globals.yfighter_lives).is_equal(3)
	assert_int(Globals.yfighter_speed).is_equal(150)
	assert_int(Globals.yfighter_shotPower).is_equal(3)
	assert_that(Globals.yfighter_shotRate).is_equal_approx(0.8, 0.000001) 

	# Assert Millenium Falcon (from invalide.json)
	assert_int(Globals.millenium_lives).is_equal(10)
	assert_int(Globals.millenium_speed).is_equal(300)
	assert_int(Globals.millenium_shotPower).is_equal(20)
	assert_that(Globals.millenium_shotRate).is_equal_approx(1.0, 0.000001)
