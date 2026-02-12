extends AnimatableBody2D

var point_a: Vector2 = Vector2.ZERO
var point_b: Vector2 = Vector2.ZERO
var speed: float = 50.0
var moving_to_b: bool = true

func setup(a: Vector2, b: Vector2, spd: float = 50.0):
	point_a = a
	point_b = b
	speed = spd
	position = a

	collision_layer = 1  # world geometry
	collision_mask = 0

	# Visual: simple colored rectangle
	var sprite = Sprite2D.new()
	sprite.name = "Sprite"
	var img = Image.create(48, 8, false, Image.FORMAT_RGBA8)
	for y in range(8):
		for x in range(48):
			if y == 0 or y == 7 or x == 0 or x == 47:
				img.set_pixel(x, y, Color(0.3, 0.3, 0.35))
			else:
				img.set_pixel(x, y, Color(0.5, 0.5, 0.55))
	sprite.texture = ImageTexture.create_from_image(img)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	# Collision
	var col = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(48, 8)
	col.shape = rect
	add_child(col)

func _physics_process(delta: float):
	var target = point_b if moving_to_b else point_a
	var direction = (target - position).normalized()
	var distance = position.distance_to(target)
	var move_amount = speed * delta

	if move_amount >= distance:
		position = target
		moving_to_b = not moving_to_b
	else:
		position += direction * move_amount
