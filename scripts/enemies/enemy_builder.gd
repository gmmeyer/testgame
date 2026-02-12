extends Node

const AssetGenerator = preload("res://scripts/asset_generator.gd")

static func create_enemy(type: String, pos: Vector2) -> CharacterBody2D:
	var enemy: CharacterBody2D
	match type:
		"walker":
			enemy = _build_walker()
		"flyer":
			enemy = _build_flyer()
		"jumper":
			enemy = _build_jumper()
		"shooter":
			enemy = _build_shooter()
		"charger":
			enemy = _build_charger()
		_:
			enemy = _build_walker()

	enemy.position = pos
	return enemy

static func _build_base_enemy(tex: ImageTexture, script_path: String) -> CharacterBody2D:
	var enemy = CharacterBody2D.new()
	enemy.collision_layer = 8  # layer 4
	enemy.collision_mask = 1   # collide with world

	# Sprite
	var sprite = Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = tex
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	enemy.add_child(sprite)

	# Collision shape
	var col = CollisionShape2D.new()
	col.name = "CollisionShape"
	var rect = RectangleShape2D.new()
	rect.size = Vector2(12, 14)
	col.shape = rect
	enemy.add_child(col)

	# Stomp area (on top of enemy - detected by player's stomp detector)
	var stomp = Area2D.new()
	stomp.name = "StompArea"
	stomp.collision_layer = 16  # layer 5
	stomp.collision_mask = 0
	var stomp_col = CollisionShape2D.new()
	var stomp_rect = RectangleShape2D.new()
	stomp_rect.size = Vector2(12, 6)
	stomp_col.shape = stomp_rect
	stomp_col.position = Vector2(0, -6)
	stomp.add_child(stomp_col)
	enemy.add_child(stomp)

	# Hit area (sides/bottom - damages player)
	var hit = Area2D.new()
	hit.name = "HitArea"
	hit.collision_layer = 8  # layer 4
	hit.collision_mask = 0
	var hit_col = CollisionShape2D.new()
	var hit_rect = RectangleShape2D.new()
	hit_rect.size = Vector2(12, 10)
	hit_col.shape = hit_rect
	hit_col.position = Vector2(0, 2)
	hit.add_child(hit_col)
	enemy.add_child(hit)

	# Attach script
	var script = load(script_path)
	enemy.set_script(script)

	return enemy

static func _build_walker() -> CharacterBody2D:
	var tex = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_walker_frame1(), AssetGenerator.get_enemy_palette()
	)
	return _build_base_enemy(tex, "res://scripts/enemies/enemy_walker.gd")

static func _build_flyer() -> CharacterBody2D:
	var tex = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_flyer_frame1(), AssetGenerator.get_flyer_palette()
	)
	var enemy = _build_base_enemy(tex, "res://scripts/enemies/enemy_flyer.gd")
	# Flyers don't collide with world the same way
	enemy.collision_mask = 0
	return enemy

static func _build_jumper() -> CharacterBody2D:
	var tex = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_jumper_frame1(), AssetGenerator.get_jumper_palette()
	)
	return _build_base_enemy(tex, "res://scripts/enemies/enemy_jumper.gd")

static func _build_shooter() -> CharacterBody2D:
	var tex = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_shooter_frame1(), AssetGenerator.get_shooter_palette()
	)
	return _build_base_enemy(tex, "res://scripts/enemies/enemy_shooter.gd")

static func _build_charger() -> CharacterBody2D:
	var tex = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_charger_frame1(), AssetGenerator.get_charger_palette()
	)
	return _build_base_enemy(tex, "res://scripts/enemies/enemy_charger.gd")
