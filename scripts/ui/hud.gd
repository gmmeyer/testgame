extends Control

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var game_manager: Node
var heart_containers: Array = []
var lives_label: Label
var score_label: Label
var level_label: Label
var coin_label: Label
var heart_full_tex: ImageTexture
var heart_empty_tex: ImageTexture

func setup(gm: Node):
	game_manager = gm
	_build_ui()
	_connect_signals()

func _build_ui():
	# Generate heart textures
	heart_full_tex = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_heart_full(), AssetGenerator.get_heart_palette(), 8
	)
	heart_empty_tex = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_heart_empty(), AssetGenerator.get_heart_empty_palette(), 8
	)

	# Hearts row (top-left)
	var heart_row = HBoxContainer.new()
	heart_row.position = Vector2(8, 8)
	add_child(heart_row)

	for i in range(3):
		var heart = TextureRect.new()
		heart.texture = heart_full_tex
		heart.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		heart.custom_minimum_size = Vector2(24, 24)
		heart.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		heart_row.add_child(heart)
		heart_containers.append(heart)

	# Lives label
	lives_label = Label.new()
	lives_label.text = "x3"
	lives_label.position = Vector2(8, 36)
	lives_label.add_theme_font_size_override("font_size", 14)
	lives_label.add_theme_color_override("font_color", Color.WHITE)
	add_child(lives_label)

	# Score label (top center)
	score_label = Label.new()
	score_label.text = "SCORE: 0"
	score_label.position = Vector2(250, 8)
	score_label.add_theme_font_size_override("font_size", 16)
	score_label.add_theme_color_override("font_color", Color.WHITE)
	add_child(score_label)

	# Level label (top right area)
	level_label = Label.new()
	level_label.text = "LEVEL 1"
	level_label.position = Vector2(530, 8)
	level_label.add_theme_font_size_override("font_size", 14)
	level_label.add_theme_color_override("font_color", Color.WHITE)
	add_child(level_label)

	# Coin count (below level)
	coin_label = Label.new()
	coin_label.text = "COINS: 0"
	coin_label.position = Vector2(530, 28)
	coin_label.add_theme_font_size_override("font_size", 12)
	coin_label.add_theme_color_override("font_color", Color(1.0, 0.85, 0.0))
	add_child(coin_label)

func _connect_signals():
	if game_manager:
		game_manager.health_changed.connect(_on_health_changed)
		game_manager.lives_changed.connect(_on_lives_changed)
		game_manager.score_changed.connect(_on_score_changed)
		game_manager.coins_changed.connect(_on_coins_changed)

func update_all():
	if not game_manager:
		return
	_on_health_changed(game_manager.player_health)
	_on_lives_changed(game_manager.lives)
	_on_score_changed(game_manager.score)
	_on_coins_changed(game_manager.coins)
	level_label.text = "LEVEL " + str(game_manager.current_level)

func _on_health_changed(new_health: int):
	for i in range(heart_containers.size()):
		heart_containers[i].texture = heart_full_tex if i < new_health else heart_empty_tex

func _on_lives_changed(new_lives: int):
	lives_label.text = "x" + str(new_lives)

func _on_score_changed(new_score: int):
	score_label.text = "SCORE: " + str(new_score)

func _on_coins_changed(new_coins: int):
	coin_label.text = "COINS: " + str(new_coins)
