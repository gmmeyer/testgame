extends Node2D

var game_manager: Node
var level_loader: Node
var hud_layer: CanvasLayer
var screen_layer: CanvasLayer
var current_level_container: Node2D

var title_screen
var game_over_screen
var level_complete_screen
var win_screen
var hud

enum GameState { TITLE, PLAYING, LEVEL_COMPLETE, GAME_OVER, WIN }
var state: GameState = GameState.TITLE

func _ready():
	var InputSetup = load("res://scripts/input_setup.gd")
	InputSetup.setup()

	# Create game manager
	var GMScript = load("res://scripts/game_manager.gd")
	game_manager = Node.new()
	game_manager.name = "GameManager"
	game_manager.set_script(GMScript)
	add_child(game_manager)

	# Create level container
	current_level_container = Node2D.new()
	current_level_container.name = "CurrentLevel"
	add_child(current_level_container)

	# Create HUD layer
	hud_layer = CanvasLayer.new()
	hud_layer.name = "HUDLayer"
	hud_layer.layer = 10
	add_child(hud_layer)

	var HUDScript = load("res://scripts/ui/hud.gd")
	hud = Control.new()
	hud.name = "HUD"
	hud.set_script(HUDScript)
	hud_layer.add_child(hud)
	hud.setup(game_manager)
	hud.visible = false

	# Create screen overlay layer
	screen_layer = CanvasLayer.new()
	screen_layer.name = "ScreenLayer"
	screen_layer.layer = 20
	add_child(screen_layer)

	# Create UI screens
	var TitleScript = load("res://scripts/ui/title_screen.gd")
	title_screen = Control.new()
	title_screen.name = "TitleScreen"
	title_screen.set_script(TitleScript)
	screen_layer.add_child(title_screen)
	title_screen.setup()
	title_screen.start_pressed.connect(_on_start_pressed)

	var GOScript = load("res://scripts/ui/game_over_screen.gd")
	game_over_screen = Control.new()
	game_over_screen.name = "GameOverScreen"
	game_over_screen.set_script(GOScript)
	screen_layer.add_child(game_over_screen)
	game_over_screen.setup()
	game_over_screen.restart_pressed.connect(_on_restart_pressed)
	game_over_screen.visible = false

	var LCScript = load("res://scripts/ui/level_complete_screen.gd")
	level_complete_screen = Control.new()
	level_complete_screen.name = "LevelCompleteScreen"
	level_complete_screen.set_script(LCScript)
	screen_layer.add_child(level_complete_screen)
	level_complete_screen.setup()
	level_complete_screen.continue_pressed.connect(_on_continue_pressed)
	level_complete_screen.visible = false

	var WinScript = load("res://scripts/ui/win_screen.gd")
	win_screen = Control.new()
	win_screen.name = "WinScreen"
	win_screen.set_script(WinScript)
	screen_layer.add_child(win_screen)
	win_screen.setup()
	win_screen.restart_pressed.connect(_on_restart_pressed)
	win_screen.visible = false

	# Create level loader
	var LLScript = load("res://scripts/levels/level_loader.gd")
	level_loader = Node.new()
	level_loader.name = "LevelLoader"
	level_loader.set_script(LLScript)
	add_child(level_loader)
	level_loader.setup(game_manager, current_level_container)
	level_loader.level_end_reached.connect(_on_level_end_reached)
	level_loader.player_died.connect(_on_player_died)
	level_loader.boss_defeated.connect(_on_boss_defeated)

	# Connect game manager signals
	game_manager.game_over.connect(_on_game_over)

	# Start at title
	_show_title()

func _show_title():
	state = GameState.TITLE
	title_screen.visible = true
	game_over_screen.visible = false
	level_complete_screen.visible = false
	win_screen.visible = false
	hud.visible = false
	_clear_level()

func _clear_level():
	for child in current_level_container.get_children():
		child.queue_free()

func _on_start_pressed():
	game_manager.reset_game()
	title_screen.visible = false
	hud.visible = true
	state = GameState.PLAYING
	level_loader.load_level(game_manager.current_level)

func _on_level_end_reached():
	if state != GameState.PLAYING:
		return
	state = GameState.LEVEL_COMPLETE
	game_manager.advance_level()
	if game_manager.current_level > game_manager.total_levels:
		_on_boss_defeated()
	else:
		level_complete_screen.show_screen(game_manager.current_level - 1, game_manager.score)
		level_complete_screen.visible = true

func _on_continue_pressed():
	level_complete_screen.visible = false
	state = GameState.PLAYING
	_clear_level()
	await get_tree().process_frame
	level_loader.load_level(game_manager.current_level)

func _on_player_died():
	if game_manager.lives > 0:
		game_manager.reset_level()
		_clear_level()
		await get_tree().process_frame
		level_loader.load_level(game_manager.current_level)

func _on_game_over():
	state = GameState.GAME_OVER
	game_over_screen.show_screen(game_manager.score)
	game_over_screen.visible = true
	hud.visible = false

func _on_boss_defeated():
	state = GameState.WIN
	win_screen.show_screen(game_manager.score, game_manager.coins)
	win_screen.visible = true
	hud.visible = false

func _on_restart_pressed():
	game_over_screen.visible = false
	win_screen.visible = false
	_show_title()
