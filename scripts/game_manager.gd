extends Node

signal health_changed(new_health: int)
signal lives_changed(new_lives: int)
signal score_changed(new_score: int)
signal coins_changed(new_coins: int)
signal player_died()
signal game_over()
signal level_completed()

var current_level: int = 1
var lives: int = 3
var score: int = 0
var coins: int = 0
var player_health: int = 3
var max_health: int = 3
var checkpoint_position: Vector2 = Vector2.ZERO
var has_checkpoint: bool = false
var total_levels: int = 11

func reset_game():
	current_level = 1
	lives = 3
	score = 0
	coins = 0
	player_health = max_health
	checkpoint_position = Vector2.ZERO
	has_checkpoint = false

func add_score(amount: int):
	score += amount
	score_changed.emit(score)

func add_coin():
	coins += 1
	add_score(10)
	coins_changed.emit(coins)
	if coins >= 100:
		coins -= 100
		add_life()

func add_life():
	lives += 1
	lives_changed.emit(lives)

func take_damage() -> bool:
	player_health -= 1
	health_changed.emit(player_health)
	if player_health <= 0:
		lose_life()
		return true
	return false

func lose_life():
	lives -= 1
	lives_changed.emit(lives)
	if lives <= 0:
		game_over.emit()
	else:
		player_health = max_health
		health_changed.emit(player_health)
		player_died.emit()

func set_checkpoint(pos: Vector2):
	checkpoint_position = pos
	has_checkpoint = true

func advance_level():
	current_level += 1
	has_checkpoint = false
	checkpoint_position = Vector2.ZERO
	player_health = max_health
	health_changed.emit(player_health)
	level_completed.emit()

func reset_level():
	player_health = max_health
	health_changed.emit(player_health)
