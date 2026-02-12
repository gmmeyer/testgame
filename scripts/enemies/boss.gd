extends CharacterBody2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

const GRAVITY = 900.0
const MAX_FALL_SPEED = 500.0

# Boss stats
var max_health: int = 10
var health: int = 10
var base_speed: float = 60.0
var direction: float = -1.0
var is_dead: bool = false
var invincible: bool = false
var invincible_timer: float = 0.0
const INVINCIBLE_DURATION = 1.0

# Phase management
enum Phase { PATROL, RAGE, FURY }
var current_phase: Phase = Phase.PATROL

# Movement
var jump_timer: float = 0.0
var jump_interval: float = 4.0
var jump_force: float = -350.0

# Shooting
var shoot_timer: float = 0.0
var shoot_interval: float = 3.0

# Ground pound (Phase 3)
var ground_pound_timer: float = 0.0
var ground_pound_interval: float = 5.0
var is_ground_pounding: bool = false
var ground_pound_rising: bool = false
var ground_pound_peak_y: float = 0.0

# References
var player_ref: CharacterBody2D
var sprite: Sprite2D
var stomp_area: Area2D
var hit_area: Area2D
var boss_texture: ImageTexture

signal boss_defeated()

func setup_boss(player: CharacterBody2D):
	player_ref = player
	_build_visual()

func _build_visual():
	collision_layer = 8   # enemy layer
	collision_mask = 1    # world collision

	# Boss is 32x32
	sprite = Sprite2D.new()
	sprite.name = "Sprite"
	boss_texture = AssetGenerator.create_texture_from_data(
		AssetGenerator.get_boss_frame(), AssetGenerator.get_boss_palette(), 32
	)
	sprite.texture = boss_texture
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)

	# Collision shape (bigger than normal enemies)
	var col = CollisionShape2D.new()
	col.name = "CollisionShape"
	var rect = RectangleShape2D.new()
	rect.size = Vector2(24, 28)
	col.shape = rect
	add_child(col)

	# Stomp area (top of boss)
	stomp_area = Area2D.new()
	stomp_area.name = "StompArea"
	stomp_area.collision_layer = 16  # layer 5
	stomp_area.collision_mask = 0
	var stomp_col = CollisionShape2D.new()
	var stomp_rect = RectangleShape2D.new()
	stomp_rect.size = Vector2(22, 8)
	stomp_col.shape = stomp_rect
	stomp_col.position = Vector2(0, -12)
	stomp_area.add_child(stomp_col)
	add_child(stomp_area)

	# Hit area (sides and bottom)
	hit_area = Area2D.new()
	hit_area.name = "HitArea"
	hit_area.collision_layer = 8  # enemy layer
	hit_area.collision_mask = 0
	var hit_col = CollisionShape2D.new()
	var hit_rect = RectangleShape2D.new()
	hit_rect.size = Vector2(24, 20)
	hit_col.shape = hit_rect
	hit_col.position = Vector2(0, 4)
	hit_area.add_child(hit_col)
	add_child(hit_area)

	# Health bar background
	var health_bg = ColorRect.new()
	health_bg.name = "HealthBG"
	health_bg.size = Vector2(30, 4)
	health_bg.position = Vector2(-15, -22)
	health_bg.color = Color(0.2, 0.2, 0.2)
	add_child(health_bg)

	# Health bar fill
	var health_bar = ColorRect.new()
	health_bar.name = "HealthBar"
	health_bar.size = Vector2(30, 4)
	health_bar.position = Vector2(-15, -22)
	health_bar.color = Color(0.9, 0.1, 0.1)
	add_child(health_bar)

func _ready():
	pass

func _physics_process(delta: float):
	if is_dead:
		return

	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.y = min(velocity.y, MAX_FALL_SPEED)

	# Update phase based on health
	_update_phase()

	# Phase-specific behavior
	match current_phase:
		Phase.PATROL:
			_phase_patrol(delta)
		Phase.RAGE:
			_phase_rage(delta)
		Phase.FURY:
			_phase_fury(delta)

	move_and_slide()

	# Wall bounce
	if is_on_wall():
		direction *= -1

	# Invincibility flashing
	if invincible:
		invincible_timer -= delta
		sprite.modulate.a = 0.4 if fmod(invincible_timer * 8, 1.0) > 0.5 else 1.0
		if invincible_timer <= 0:
			invincible = false
			sprite.modulate = Color.WHITE

	# Face direction
	sprite.flip_h = direction > 0

	# Update health bar
	_update_health_bar()

func _update_phase():
	if health > 7:
		current_phase = Phase.PATROL
	elif health > 3:
		current_phase = Phase.RAGE
	else:
		current_phase = Phase.FURY

func _phase_patrol(delta: float):
	var speed = base_speed
	velocity.x = direction * speed

	# Periodic jump
	if is_on_floor():
		jump_timer += delta
		if jump_timer >= jump_interval:
			jump_timer = 0.0
			velocity.y = jump_force

func _phase_rage(delta: float):
	var speed = base_speed * 1.5
	velocity.x = direction * speed

	# Jump more frequently
	if is_on_floor():
		jump_timer += delta
		if jump_timer >= 2.5:
			jump_timer = 0.0
			velocity.y = jump_force

	# Shoot projectiles
	shoot_timer += delta
	if shoot_timer >= shoot_interval:
		shoot_timer = 0.0
		_fire_projectile(-1.0)
		_fire_projectile(1.0)

func _phase_fury(delta: float):
	var speed = base_speed * 2.0

	if is_ground_pounding:
		_do_ground_pound(delta)
		return

	velocity.x = direction * speed

	# Jump very frequently
	if is_on_floor():
		jump_timer += delta
		if jump_timer >= 1.5:
			jump_timer = 0.0
			velocity.y = jump_force

	# Spread shot
	shoot_timer += delta
	if shoot_timer >= 2.0:
		shoot_timer = 0.0
		_fire_projectile(-1.0)
		_fire_projectile(1.0)
		# Third projectile aimed at player
		if player_ref and is_instance_valid(player_ref):
			var dir = sign(player_ref.global_position.x - global_position.x)
			if dir == 0:
				dir = direction
			_fire_projectile(dir)

	# Ground pound
	ground_pound_timer += delta
	if ground_pound_timer >= ground_pound_interval and is_on_floor():
		ground_pound_timer = 0.0
		_start_ground_pound()

func _start_ground_pound():
	is_ground_pounding = true
	ground_pound_rising = true
	velocity.x = 0
	velocity.y = -400
	ground_pound_peak_y = global_position.y - 100

func _do_ground_pound(delta: float):
	if ground_pound_rising:
		if velocity.y >= 0 or global_position.y <= ground_pound_peak_y:
			ground_pound_rising = false
			velocity.y = 500  # Slam down fast
	else:
		velocity.x = 0
		if is_on_floor():
			is_ground_pounding = false
			# Shockwave effect - shake screen
			_create_shockwave()

func _create_shockwave():
	# Create visual shockwave indicators
	for side in [-1, 1]:
		var wave = ColorRect.new()
		wave.size = Vector2(8, 4)
		wave.position = Vector2(side * 10, 12)
		wave.color = Color(1, 0.5, 0, 0.8)
		add_child(wave)
		var tween = create_tween()
		tween.tween_property(wave, "position:x", wave.position.x + side * 60, 0.3)
		tween.parallel().tween_property(wave, "modulate:a", 0.0, 0.3)
		tween.tween_callback(wave.queue_free)

	# Damage player if on ground near boss
	if player_ref and is_instance_valid(player_ref) and not player_ref.is_dead:
		if player_ref.is_on_floor():
			var dist = abs(player_ref.global_position.x - global_position.x)
			if dist < 80:
				player_ref.take_damage()

func _fire_projectile(dir: float):
	var proj_script = load("res://scripts/enemies/projectile.gd")
	var proj = Area2D.new()
	proj.name = "BossProjectile"
	proj.set_script(proj_script)
	proj.setup(global_position + Vector2(dir * 16, -4), dir)
	get_parent().add_child(proj)

func take_stomp_damage():
	if invincible or is_dead:
		return
	health -= 1
	invincible = true
	invincible_timer = INVINCIBLE_DURATION

	# Knockback reaction
	sprite.modulate = Color(1, 0.3, 0.3)

	if health <= 0:
		_die()

func _die():
	is_dead = true
	velocity = Vector2.ZERO

	# Disable collisions
	collision_layer = 0
	collision_mask = 0
	stomp_area.set_deferred("monitoring", false)
	stomp_area.set_deferred("monitorable", false)
	hit_area.set_deferred("monitoring", false)
	hit_area.set_deferred("monitorable", false)

	# Death animation: flash and explode
	var tween = create_tween()
	for i in range(10):
		tween.tween_property(sprite, "modulate", Color(1, 0, 0), 0.1)
		tween.tween_property(sprite, "modulate", Color.WHITE, 0.1)

	tween.tween_property(sprite, "scale", Vector2(2, 2), 0.3)
	tween.parallel().tween_property(sprite, "modulate:a", 0.0, 0.3)
	tween.tween_callback(func(): boss_defeated.emit())
	tween.tween_callback(queue_free)

func _update_health_bar():
	var bar = get_node_or_null("HealthBar")
	if bar:
		bar.size.x = 30.0 * (float(health) / float(max_health))
		# Color changes with health
		if health > 7:
			bar.color = Color(0.2, 0.8, 0.2)
		elif health > 3:
			bar.color = Color(0.9, 0.7, 0.1)
		else:
			bar.color = Color(0.9, 0.1, 0.1)
