extends Area2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var direction: float = -1.0
var speed: float = 120.0
var lifetime: float = 5.0
var timer: float = 0.0

func setup(pos: Vector2, dir: float):
	position = pos
	direction = dir

	collision_layer = 8  # enemy layer (layer 4)
	collision_mask = 1   # collide with world to detect walls

	# Create sprite
	var sprite = Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_projectile_sprite(),
		AssetGenerator.get_projectile_palette(),
		8
	)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	# Collision shape
	var col = CollisionShape2D.new()
	var circle = CircleShape2D.new()
	circle.radius = 3.0
	col.shape = circle
	add_child(col)

func _ready():
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float):
	position.x += direction * speed * delta
	timer += delta
	if timer >= lifetime:
		queue_free()

func _on_body_entered(body):
	# Destroy on hitting world geometry
	if body is TileMapLayer or (body is StaticBody2D):
		queue_free()
