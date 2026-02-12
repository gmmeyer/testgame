extends "res://scripts/enemies/enemy_base.gd"

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var shoot_timer: float = 0.0
var shoot_interval: float = 3.0
var player_ref: CharacterBody2D = null

func _ready():
	sprite = $Sprite
	stomp_area = $StompArea
	hit_area = $HitArea
	setup_base(1, 20.0)

	var palette = AssetGenerator.get_shooter_palette()
	sprite.texture = AssetGenerator.create_texture_from_data(AssetGenerator.get_shooter_frame1(), palette)

func set_player(player: CharacterBody2D):
	player_ref = player

func _enemy_behavior(delta: float):
	# Slow walker behavior
	velocity.x = direction * speed

	if is_on_wall():
		direction *= -1

	if is_on_floor():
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

	# Shooting
	shoot_timer += delta
	if shoot_timer >= shoot_interval:
		shoot_timer = 0.0
		_fire_projectile()

	sprite.flip_h = direction > 0

func _fire_projectile():
	var proj_script = load("res://scripts/enemies/projectile.gd")
	var proj = Area2D.new()
	proj.name = "Projectile"
	proj.set_script(proj_script)

	# Determine direction to player
	var shoot_dir = -1.0
	if player_ref and is_instance_valid(player_ref):
		shoot_dir = sign(player_ref.global_position.x - global_position.x)
		if shoot_dir == 0:
			shoot_dir = direction

	proj.setup(global_position, shoot_dir)
	get_parent().add_child(proj)
