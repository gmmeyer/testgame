extends Area2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var activated: bool = false
var sprite: Sprite2D
var game_manager: Node = null

func _ready():
	collision_layer = 64  # layer 7
	collision_mask = 2   # detect player body

	sprite = Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_checkpoint_sprite(), AssetGenerator.get_flag_palette()
	)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	var col = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(8, 16)
	col.shape = rect
	add_child(col)

	body_entered.connect(_on_body_entered)

func set_game_manager(gm: Node):
	game_manager = gm

func _on_body_entered(body):
	if activated:
		return
	if body.collision_layer & 2:  # Player
		activated = true
		if game_manager:
			game_manager.set_checkpoint(global_position + Vector2(0, -8))
		# Visual feedback - change color
		sprite.modulate = Color(1.0, 0.8, 0.2)
		var tween = create_tween()
		tween.tween_property(sprite, "scale", Vector2(1.3, 1.3), 0.1)
		tween.tween_property(sprite, "scale", Vector2(1.0, 1.0), 0.1)
