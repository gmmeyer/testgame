extends CharacterBody2D

const GRAVITY = 900.0
const MAX_FALL_SPEED = 600.0

var health: int = 1
var speed: float = 60.0
var is_dead: bool = false
var direction: float = -1.0

var sprite: Sprite2D
var stomp_area: Area2D
var hit_area: Area2D

signal died(enemy: CharacterBody2D)

func setup_base(hp: int = 1, spd: float = 60.0):
	health = hp
	speed = spd

func _physics_process(delta: float):
	if is_dead:
		_death_physics(delta)
		return

	# Apply gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.y = min(velocity.y, MAX_FALL_SPEED)

	# Enemy-specific behavior
	_enemy_behavior(delta)

	move_and_slide()

	# Off-screen cleanup
	if global_position.y > 1000:
		queue_free()

func _enemy_behavior(_delta: float):
	# Override in subclasses
	pass

func _death_physics(delta: float):
	velocity.y += GRAVITY * delta
	position += velocity * delta
	if global_position.y > 1000:
		queue_free()

func take_stomp_damage():
	health -= 1
	if health <= 0:
		die()
	else:
		_on_hurt()

func _on_hurt():
	# Override for hurt reaction (boss uses this)
	if sprite:
		sprite.modulate = Color(1, 0.5, 0.5)
		var tween = create_tween()
		tween.tween_property(sprite, "modulate", Color.WHITE, 0.2)

func die():
	if is_dead:
		return
	is_dead = true
	died.emit(self)
	# Disable collision
	collision_layer = 0
	collision_mask = 0
	if stomp_area:
		stomp_area.set_deferred("monitoring", false)
		stomp_area.set_deferred("monitorable", false)
	if hit_area:
		hit_area.set_deferred("monitoring", false)
		hit_area.set_deferred("monitorable", false)
	# Death animation: squish and fly up
	if sprite:
		sprite.scale.y = 0.3
	velocity = Vector2(0, -200)
	# Remove after short delay
	var timer = get_tree().create_timer(1.0)
	timer.timeout.connect(queue_free)
