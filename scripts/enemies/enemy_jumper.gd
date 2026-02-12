extends "res://scripts/enemies/enemy_base.gd"

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var jump_timer: float = 0.0
var jump_interval: float = 2.0
var jump_force: float = -300.0

func _ready():
	sprite = $Sprite
	stomp_area = $StompArea
	hit_area = $HitArea
	setup_base(1, 0.0)

	var palette = AssetGenerator.get_jumper_palette()
	sprite.texture = AssetGenerator.create_texture_from_data(AssetGenerator.get_jumper_frame1(), palette)

func _enemy_behavior(delta: float):
	# Stationary, just jumps periodically
	velocity.x = 0

	if is_on_floor():
		jump_timer += delta
		if jump_timer >= jump_interval:
			jump_timer = 0.0
			velocity.y = jump_force

	# Squash and stretch animation
	if is_on_floor():
		sprite.scale = Vector2(1.1, 0.9)
	elif velocity.y < 0:
		sprite.scale = Vector2(0.85, 1.2)
	else:
		sprite.scale = Vector2(1.0, 1.0)
