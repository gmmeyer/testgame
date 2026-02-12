extends Area2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var anim_timer: float = 0.0
var anim_frame: int = 0
var frame1_tex: ImageTexture
var frame2_tex: ImageTexture
var sprite: Sprite2D
var collected: bool = false

signal coin_collected()

func _ready():
	collision_layer = 32  # layer 6
	collision_mask = 2   # detect player body

	# Build sprite
	sprite = Sprite2D.new()
	sprite.name = "Sprite"
	var palette = AssetGenerator.get_coin_palette()
	frame1_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_coin_frame1(), palette)
	frame2_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_coin_frame2(), palette)
	sprite.texture = frame1_tex
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	# Collision shape
	var col = CollisionShape2D.new()
	var circle = CircleShape2D.new()
	circle.radius = 5.0
	col.shape = circle
	add_child(col)

	body_entered.connect(_on_body_entered)

func _physics_process(delta: float):
	if collected:
		return
	anim_timer += delta
	if anim_timer > 0.3:
		anim_timer = 0.0
		anim_frame = 1 - anim_frame
	sprite.texture = frame1_tex if anim_frame == 0 else frame2_tex

func _on_body_entered(body):
	if collected:
		return
	if body.collision_layer & 2:  # Player layer
		collected = true
		coin_collected.emit()
		# Collection animation
		var tween = create_tween()
		tween.tween_property(sprite, "position:y", sprite.position.y - 20, 0.2)
		tween.parallel().tween_property(sprite, "modulate:a", 0.0, 0.2)
		tween.tween_callback(queue_free)
