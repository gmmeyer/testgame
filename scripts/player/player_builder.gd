extends Node

const AssetGenerator = preload("res://scripts/asset_generator.gd")

static func create_player() -> CharacterBody2D:
	var player = CharacterBody2D.new()
	player.name = "Player"
	player.collision_layer = 2
	player.collision_mask = 1

	# Main sprite
	var sprite = Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_player_idle(), AssetGenerator.get_player_palette()
	)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	player.add_child(sprite)

	# Main collision shape
	var col_shape = CollisionShape2D.new()
	col_shape.name = "CollisionShape"
	var rect = RectangleShape2D.new()
	rect.size = Vector2(10, 14)
	col_shape.shape = rect
	player.add_child(col_shape)

	# Stomp detector (area at bottom of player for stomping enemies)
	var stomp_area = Area2D.new()
	stomp_area.name = "StompDetector"
	stomp_area.collision_layer = 0
	stomp_area.collision_mask = 16  # layer 5 for enemy stomp areas
	var stomp_col = CollisionShape2D.new()
	var stomp_rect = RectangleShape2D.new()
	stomp_rect.size = Vector2(10, 4)
	stomp_col.shape = stomp_rect
	stomp_col.position = Vector2(0, 7)
	stomp_area.add_child(stomp_col)
	player.add_child(stomp_area)

	# Hurt box (detects damage from enemies and hazards)
	var hurt_box = Area2D.new()
	hurt_box.name = "HurtBox"
	hurt_box.collision_layer = 0
	hurt_box.collision_mask = 8 | 32  # layer 4 (enemies) + layer 6 (hazards)
	var hurt_col = CollisionShape2D.new()
	var hurt_rect = RectangleShape2D.new()
	hurt_rect.size = Vector2(8, 10)
	hurt_col.shape = hurt_rect
	hurt_col.position = Vector2(0, -1)
	hurt_box.add_child(hurt_col)
	player.add_child(hurt_box)

	# Camera2D
	var camera = Camera2D.new()
	camera.name = "Camera"
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 8.0
	camera.drag_horizontal_enabled = true
	camera.drag_vertical_enabled = true
	camera.drag_left_margin = 0.2
	camera.drag_right_margin = 0.2
	camera.drag_top_margin = 0.3
	camera.drag_bottom_margin = 0.3
	player.add_child(camera)

	# Attach player script
	var script = load("res://scripts/player/player.gd")
	player.set_script(script)

	return player
