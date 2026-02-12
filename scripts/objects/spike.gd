extends Area2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

func _ready():
	collision_layer = 32  # layer 6 (hazards)
	collision_mask = 2   # detect player body

	# Sprite
	var sprite = Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_spike_sprite(), AssetGenerator.get_spike_palette()
	)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	# Collision shape
	var col = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(14, 8)
	col.shape = rect
	col.position = Vector2(0, 4)
	add_child(col)
