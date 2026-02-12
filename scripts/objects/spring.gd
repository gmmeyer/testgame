extends Area2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var bounce_force: float = -450.0
var sprite: Sprite2D

func _ready():
	collision_layer = 64  # layer 7 (triggers)
	collision_mask = 2   # detect player body

	sprite = Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_spring_sprite(), AssetGenerator.get_spring_palette()
	)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	var col = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(12, 12)
	col.shape = rect
	add_child(col)

	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.collision_layer & 2 and body.velocity.y > 0:  # Player falling
		body.velocity.y = bounce_force
		# Compress animation
		var tween = create_tween()
		tween.tween_property(sprite, "scale", Vector2(1.3, 0.6), 0.05)
		tween.tween_property(sprite, "scale", Vector2(0.8, 1.3), 0.1)
		tween.tween_property(sprite, "scale", Vector2(1.0, 1.0), 0.1)
