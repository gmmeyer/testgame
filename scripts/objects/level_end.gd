extends Area2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var triggered: bool = false

signal level_end_reached()

func _ready():
	collision_layer = 64  # layer 7
	collision_mask = 2   # detect player body

	var sprite = Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_level_end_sprite(), AssetGenerator.get_flag_palette()
	)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	var col = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(8, 16)
	col.shape = rect
	add_child(col)

	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if triggered:
		return
	if body.collision_layer & 2:  # Player
		triggered = true
		level_end_reached.emit()
