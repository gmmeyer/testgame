extends "res://scripts/enemies/enemy_base.gd"

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var base_y: float = 0.0
var time: float = 0.0
var amplitude: float = 30.0
var frequency: float = 2.0
var anim_timer: float = 0.0
var anim_frame: int = 0
var frame1_tex: ImageTexture
var frame2_tex: ImageTexture

func _ready():
	sprite = $Sprite
	stomp_area = $StompArea
	hit_area = $HitArea
	setup_base(1, 40.0)
	base_y = position.y

	var palette = AssetGenerator.get_flyer_palette()
	frame1_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_flyer_frame1(), palette)
	frame2_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_flyer_frame2(), palette)

func _enemy_behavior(delta: float):
	time += delta
	# Horizontal movement
	position.x += direction * speed * delta
	# Sine wave vertical
	position.y = base_y + sin(time * frequency) * amplitude

	# Don't use move_and_slide for flyers
	velocity = Vector2.ZERO

	# Animation
	anim_timer += delta
	if anim_timer > 0.15:
		anim_timer = 0.0
		anim_frame = 1 - anim_frame
	sprite.texture = frame1_tex if anim_frame == 0 else frame2_tex
	sprite.flip_h = direction > 0

func _physics_process(delta: float):
	if is_dead:
		_death_physics(delta)
		return
	_enemy_behavior(delta)
	if global_position.y > 1000:
		queue_free()
