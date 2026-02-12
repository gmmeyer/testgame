extends "res://scripts/enemies/enemy_base.gd"

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var anim_timer: float = 0.0
var anim_frame: int = 0
var frame1_tex: ImageTexture
var frame2_tex: ImageTexture

func _ready():
	sprite = $Sprite
	stomp_area = $StompArea
	hit_area = $HitArea
	setup_base(1, 50.0)

	var palette = AssetGenerator.get_enemy_palette()
	frame1_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_walker_frame1(), palette)
	frame2_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_walker_frame2(), palette)

func _enemy_behavior(delta: float):
	velocity.x = direction * speed

	# Reverse on wall hit
	if is_on_wall():
		direction *= -1

	# Reverse at ledges (raycast check)
	if is_on_floor():
		# Check if there's ground ahead
		var check_pos = global_position + Vector2(direction * 10, 16)
		var space = get_world_2d().direct_space_state
		var query = PhysicsRayQueryParameters2D.create(
			global_position + Vector2(direction * 8, 0),
			global_position + Vector2(direction * 8, 20)
		)
		query.collision_mask = 1
		query.exclude = [get_rid()]
		var result = space.intersect_ray(query)
		if result.is_empty():
			direction *= -1

	# Animation
	anim_timer += delta
	if anim_timer > 0.2:
		anim_timer = 0.0
		anim_frame = 1 - anim_frame
	sprite.texture = frame1_tex if anim_frame == 0 else frame2_tex
	sprite.flip_h = direction > 0
