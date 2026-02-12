extends "res://scripts/enemies/enemy_base.gd"

const AssetGenerator = preload("res://scripts/asset_generator.gd")

var normal_speed: float = 30.0
var charge_speed: float = 150.0
var detection_range: float = 150.0
var is_charging: bool = false
var charge_timer: float = 0.0
var charge_duration: float = 1.5
var cooldown_timer: float = 0.0
var cooldown_duration: float = 1.0
var player_ref: CharacterBody2D = null

func _ready():
	sprite = $Sprite
	stomp_area = $StompArea
	hit_area = $HitArea
	setup_base(1, 30.0)
	normal_speed = speed

	var palette = AssetGenerator.get_charger_palette()
	sprite.texture = AssetGenerator.create_texture_from_data(AssetGenerator.get_charger_frame1(), palette)

func set_player(player: CharacterBody2D):
	player_ref = player

func _enemy_behavior(delta: float):
	if is_charging:
		charge_timer += delta
		velocity.x = direction * charge_speed
		# Flash red while charging
		sprite.modulate = Color(1, 0.5, 0.5) if fmod(charge_timer * 8, 1.0) > 0.5 else Color.WHITE
		if charge_timer >= charge_duration or is_on_wall():
			is_charging = false
			charge_timer = 0.0
			cooldown_timer = 0.0
			sprite.modulate = Color.WHITE
	else:
		cooldown_timer += delta
		velocity.x = direction * normal_speed

		# Check for player in range
		if cooldown_timer >= cooldown_duration and player_ref and is_instance_valid(player_ref):
			var dist = abs(player_ref.global_position.x - global_position.x)
			var y_diff = abs(player_ref.global_position.y - global_position.y)
			if dist < detection_range and y_diff < 40:
				# Charge toward player
				direction = sign(player_ref.global_position.x - global_position.x)
				if direction == 0:
					direction = -1
				is_charging = true
				charge_timer = 0.0

		# Normal patrol: reverse at walls/ledges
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
			if result.is_empty() and not is_charging:
				direction *= -1

	sprite.flip_h = direction > 0
