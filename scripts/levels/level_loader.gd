extends Node

const AssetGenerator = preload("res://scripts/asset_generator.gd")
const TilesetBuilder = preload("res://scripts/tileset_builder.gd")
const LevelBase = preload("res://scripts/levels/level_base.gd")
const LevelThemes = preload("res://scripts/levels/level_themes.gd")
const LevelData = preload("res://scripts/levels/level_data.gd")
const PlayerBuilder = preload("res://scripts/player/player_builder.gd")
const EnemyBuilder = preload("res://scripts/enemies/enemy_builder.gd")

var game_manager: Node
var level_container: Node2D
var current_player: CharacterBody2D

signal level_end_reached()
signal player_died()
signal boss_defeated()

func setup(gm: Node, container: Node2D):
	game_manager = gm
	level_container = container

func load_level(level_number: int):
	# Clear existing level
	for child in level_container.get_children():
		child.queue_free()

	# Wait a frame for cleanup
	await get_tree().process_frame

	var level_def = LevelData.get_level(level_number)
	if level_def.is_empty():
		push_warning("No level data for level " + str(level_number))
		return

	var theme = LevelThemes.get_theme(level_def["theme"])

	# Background
	var bg = ColorRect.new()
	bg.name = "Background"
	bg.color = theme["background_color"]
	bg.size = Vector2(level_def["width"] * 16, level_def["height"] * 16)
	bg.position = Vector2.ZERO
	bg.z_index = -10
	level_container.add_child(bg)

	# Build tileset and tilemap
	var tileset = TilesetBuilder.build_tileset(theme["tile_palette"])
	var tilemap = LevelBase.build_tilemap_layer(level_def["grid"], tileset)
	level_container.add_child(tilemap)

	# Entity container
	var entities = Node2D.new()
	entities.name = "Entities"
	level_container.add_child(entities)

	# Spawn player
	current_player = PlayerBuilder.create_player()
	var start_pos = level_def.get("player_start", Vector2i(3, 15))

	if game_manager.has_checkpoint:
		current_player.position = game_manager.checkpoint_position
	else:
		current_player.position = Vector2(start_pos.x * 16 + 8, start_pos.y * 16 - 8)

	current_player.setup(game_manager)
	current_player.died.connect(_on_player_died)
	level_container.add_child(current_player)

	# Set camera limits
	var camera = current_player.get_node("Camera")
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = level_def["width"] * 16
	camera.limit_bottom = level_def["height"] * 16

	# Spawn enemies
	for enemy_def in level_def.get("enemies", []):
		var pos = Vector2(enemy_def["pos"].x * 16 + 8, enemy_def["pos"].y * 16 - 8)
		var enemy = EnemyBuilder.create_enemy(enemy_def["type"], pos)
		if enemy.has_method("set_player"):
			enemy.set_player(current_player)
		entities.add_child(enemy)

	# Spawn coins
	for coin_pos in level_def.get("coins", []):
		var coin_script = load("res://scripts/objects/coin.gd")
		var coin = Area2D.new()
		coin.name = "Coin"
		coin.set_script(coin_script)
		coin.position = Vector2(coin_pos.x * 16 + 8, coin_pos.y * 16 - 8)
		coin.coin_collected.connect(_on_coin_collected)
		entities.add_child(coin)

	# Spawn objects
	for obj_def in level_def.get("objects", []):
		var pos = Vector2(obj_def["pos"].x * 16 + 8, obj_def["pos"].y * 16 - 8)
		match obj_def["type"]:
			"checkpoint":
				var cp_script = load("res://scripts/objects/checkpoint.gd")
				var cp = Area2D.new()
				cp.name = "Checkpoint"
				cp.set_script(cp_script)
				cp.position = pos
				cp.set_game_manager(game_manager)
				entities.add_child(cp)
			"level_end":
				var le_script = load("res://scripts/objects/level_end.gd")
				var le = Area2D.new()
				le.name = "LevelEnd"
				le.set_script(le_script)
				le.position = pos
				le.level_end_reached.connect(_on_level_end)
				entities.add_child(le)
			"spike":
				var spike_script = load("res://scripts/objects/spike.gd")
				var spike = Area2D.new()
				spike.name = "Spike"
				spike.set_script(spike_script)
				spike.position = pos
				entities.add_child(spike)
			"spring":
				var spring_script = load("res://scripts/objects/spring.gd")
				var spring = Area2D.new()
				spring.name = "Spring"
				spring.set_script(spring_script)
				spring.position = pos
				entities.add_child(spring)
			"moving_platform":
				var mp_script = load("res://scripts/objects/moving_platform.gd")
				var mp = AnimatableBody2D.new()
				mp.name = "MovingPlatform"
				mp.set_script(mp_script)
				var point_a = pos
				var point_b = pos + Vector2(obj_def.get("move_x", 0) * 16, obj_def.get("move_y", 0) * 16)
				mp.setup(point_a, point_b, obj_def.get("speed", 50.0))
				entities.add_child(mp)

	# Spawn boss if level 11
	if level_number == 11 and level_def.get("has_boss", false):
		var boss_script = load("res://scripts/enemies/boss.gd")
		var boss_node = CharacterBody2D.new()
		boss_node.name = "Boss"
		boss_node.set_script(boss_script)
		var boss_pos_data = level_def.get("boss_pos", Vector2i(15, 13))
		boss_node.position = Vector2(boss_pos_data.x * 16 + 16, boss_pos_data.y * 16 - 16)
		boss_node.setup_boss(current_player)
		boss_node.boss_defeated.connect(_on_boss_defeated)
		entities.add_child(boss_node)

	# Update HUD
	var main = get_parent()
	if main and main.has_node("HUDLayer/HUD"):
		var hud = main.get_node("HUDLayer/HUD")
		hud.update_all()

	# Apply level-specific modifiers
	if level_def.get("ice_physics", false):
		current_player.set_ice_friction(0.3)
	else:
		current_player.set_ice_friction(1.0)

	if level_def.has("wind_force"):
		current_player.set_wind(level_def["wind_force"])
	else:
		current_player.set_wind(0.0)

func _on_coin_collected():
	if game_manager:
		game_manager.add_coin()

func _on_level_end():
	level_end_reached.emit()

func _on_player_died():
	# Wait for death animation
	await get_tree().create_timer(1.0).timeout
	player_died.emit()

func _on_boss_defeated():
	boss_defeated.emit()
