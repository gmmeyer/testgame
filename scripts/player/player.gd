extends CharacterBody2D

const AssetGenerator = preload("res://scripts/asset_generator.gd")

# Movement constants
const SPEED = 200.0
const JUMP_VELOCITY = -330.0
const GRAVITY = 900.0
const MAX_FALL_SPEED = 600.0
const ACCELERATION = 1500.0
const FRICTION = 1200.0
const COYOTE_TIME = 0.1
const JUMP_BUFFER_TIME = 0.1
const STOMP_BOUNCE = -250.0
const INVINCIBILITY_DURATION = 1.5

# State
var coyote_timer: float = 0.0
var jump_buffer_timer: float = 0.0
var invincible: bool = false
var invincible_timer: float = 0.0
var facing_right: bool = true
var is_dead: bool = false
var ice_friction_multiplier: float = 1.0
var wind_force: float = 0.0

# Animation
var anim_timer: float = 0.0
var anim_frame: int = 0
var player_palette: Dictionary
var idle_tex: ImageTexture
var run1_tex: ImageTexture
var run2_tex: ImageTexture
var jump_tex: ImageTexture

# References
var sprite: Sprite2D
var stomp_detector: Area2D
var hurt_box: Area2D
var game_manager: Node

signal died()
signal stomp_killed_enemy()

func _ready():
	sprite = $Sprite
	stomp_detector = $StompDetector
	hurt_box = $HurtBox

	# Generate textures
	player_palette = AssetGenerator.get_player_palette()
	idle_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_player_idle(), player_palette)
	run1_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_player_run1(), player_palette)
	run2_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_player_run2(), player_palette)
	jump_tex = AssetGenerator.create_texture_from_data(AssetGenerator.get_player_jump(), player_palette)

	# Connect signals
	stomp_detector.area_entered.connect(_on_stomp_area_entered)
	hurt_box.area_entered.connect(_on_hurt_area_entered)

func setup(gm: Node):
	game_manager = gm

func _physics_process(delta: float):
	if is_dead:
		return

	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.y = min(velocity.y, MAX_FALL_SPEED)
		coyote_timer -= delta
	else:
		coyote_timer = COYOTE_TIME

	# Jump buffer
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = JUMP_BUFFER_TIME

	jump_buffer_timer -= delta

	# Jump
	if jump_buffer_timer > 0.0 and coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		jump_buffer_timer = 0.0
		coyote_timer = 0.0

	# Variable jump height
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y *= 0.5

	# Horizontal movement
	var input_dir = 0.0
	if Input.is_action_pressed("move_right"):
		input_dir += 1.0
	if Input.is_action_pressed("move_left"):
		input_dir -= 1.0

	# Apply wind force
	var effective_speed = SPEED
	var effective_accel = ACCELERATION * ice_friction_multiplier
	var effective_friction = FRICTION * ice_friction_multiplier

	if input_dir != 0.0:
		velocity.x = move_toward(velocity.x, input_dir * effective_speed + wind_force, effective_accel * delta)
		facing_right = input_dir > 0
	else:
		velocity.x = move_toward(velocity.x, wind_force, effective_friction * delta)

	move_and_slide()

	# Update animation
	_update_animation(delta)

	# Invincibility timer
	if invincible:
		invincible_timer -= delta
		# Flash effect
		sprite.modulate.a = 0.3 if fmod(invincible_timer * 10, 1.0) > 0.5 else 1.0
		if invincible_timer <= 0:
			invincible = false
			sprite.modulate.a = 1.0

	# Fall death
	if global_position.y > 1000:
		die()

func _update_animation(delta: float):
	sprite.flip_h = not facing_right

	if not is_on_floor():
		sprite.texture = jump_tex
	elif abs(velocity.x) > 10:
		anim_timer += delta
		if anim_timer > 0.15:
			anim_timer = 0.0
			anim_frame = 1 - anim_frame
		sprite.texture = run1_tex if anim_frame == 0 else run2_tex
	else:
		sprite.texture = idle_tex
		anim_timer = 0.0
		anim_frame = 0

func _on_stomp_area_entered(area: Area2D):
	if is_dead:
		return
	if velocity.y > 0:  # Player is falling
		var enemy = area.get_parent()
		if enemy.has_method("take_stomp_damage"):
			enemy.take_stomp_damage()
			velocity.y = STOMP_BOUNCE
			stomp_killed_enemy.emit()
			if game_manager:
				game_manager.add_score(100)

func _on_hurt_area_entered(area: Area2D):
	if is_dead or invincible:
		return
	# Check if this is an enemy stomp area (we handle those in stomp detector)
	var parent = area.get_parent()
	if parent.has_method("take_stomp_damage") and velocity.y > 0 and global_position.y < parent.global_position.y:
		return  # This will be handled by stomp detector
	take_damage()

func take_damage():
	if invincible or is_dead:
		return
	if game_manager:
		var dead = game_manager.take_damage()
		if dead:
			die()
		else:
			start_invincibility()

func start_invincibility():
	invincible = true
	invincible_timer = INVINCIBILITY_DURATION

func die():
	if is_dead:
		return
	is_dead = true
	velocity = Vector2.ZERO
	# Death animation: fly upward then fall
	velocity.y = -300
	collision_layer = 0
	collision_mask = 0
	# Disable all areas
	stomp_detector.set_deferred("monitoring", false)
	hurt_box.set_deferred("monitoring", false)
	died.emit()

func set_ice_friction(multiplier: float):
	ice_friction_multiplier = multiplier

func set_wind(force: float):
	wind_force = force
