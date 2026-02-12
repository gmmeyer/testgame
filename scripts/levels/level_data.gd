extends Node

const LevelBase = preload("res://scripts/levels/level_base.gd")

static func get_level(level_number: int) -> Dictionary:
	match level_number:
		1: return _level_1()
		2: return _level_2()
		3: return _level_3()
		4: return _level_4()
		5: return _level_5()
		6: return _level_6()
		7: return _level_7()
		8: return _level_8()
		9: return _level_9()
		10: return _level_10()
		11: return _level_11()
		_: return {}

# =============================================================================
# Level 1 - Green Hills (Tutorial)
# =============================================================================
static func _level_1() -> Dictionary:
	var width = 100
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Full ground
	LevelBase.fill_ground(grid, 0, width, ground_y, 3)

	# Two small pits for jumping practice
	LevelBase.make_pit(grid, 20, 2, ground_y, 3)
	LevelBase.make_pit(grid, 42, 3, ground_y, 3)

	# Three brick platforms at comfortable heights
	LevelBase.make_platform(grid, 12, 13, 4, 3)
	LevelBase.make_platform(grid, 30, 14, 5, 3)
	LevelBase.make_platform(grid, 60, 13, 4, 3)

	# A gentle staircase near the middle
	LevelBase.make_staircase(grid, 70, ground_y - 1, 4, 1, 3)

	return {
		"name": "Green Hills",
		"theme": "grassland",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"enemies": [
			{"type": "walker", "pos": Vector2i(18, 16)},
			{"type": "walker", "pos": Vector2i(35, 16)},
			{"type": "walker", "pos": Vector2i(55, 16)},
			{"type": "walker", "pos": Vector2i(80, 16)},
		],
		"coins": [
			Vector2i(10, 15), Vector2i(11, 15), Vector2i(12, 12),
			Vector2i(13, 12), Vector2i(14, 12), Vector2i(25, 16),
			Vector2i(30, 13), Vector2i(31, 13), Vector2i(32, 13),
			Vector2i(48, 16), Vector2i(60, 12), Vector2i(61, 12),
			Vector2i(75, 14), Vector2i(85, 16), Vector2i(90, 16),
		],
		"objects": [
			{"type": "checkpoint", "pos": Vector2i(50, 16)},
			{"type": "level_end", "pos": Vector2i(95, 16)},
		],
	}

# =============================================================================
# Level 2 - Underground Cavern
# =============================================================================
static func _level_2() -> Dictionary:
	var width = 100
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground
	LevelBase.fill_ground(grid, 0, width, ground_y, 3)

	# Low ceiling of bricks across much of the level
	LevelBase.make_platform(grid, 5, 5, 30, 3)
	LevelBase.make_platform(grid, 5, 6, 30, 3)
	LevelBase.make_platform(grid, 40, 5, 25, 3)
	LevelBase.make_platform(grid, 40, 6, 25, 3)
	LevelBase.make_platform(grid, 70, 5, 25, 3)
	LevelBase.make_platform(grid, 70, 6, 25, 3)

	# Pits (narrow passages over gaps)
	LevelBase.make_pit(grid, 15, 3, ground_y, 3)
	LevelBase.make_pit(grid, 38, 2, ground_y, 3)
	LevelBase.make_pit(grid, 55, 3, ground_y, 3)
	LevelBase.make_pit(grid, 78, 2, ground_y, 3)

	# Vertical wall sections creating narrow passages
	LevelBase.make_wall(grid, 25, 7, 6, 3)
	LevelBase.make_wall(grid, 50, 7, 5, 3)
	LevelBase.make_wall(grid, 68, 7, 6, 3)

	# Some mid-height platforms
	LevelBase.make_platform(grid, 28, 12, 4, 3)
	LevelBase.make_platform(grid, 60, 11, 3, 3)

	return {
		"name": "Underground Cavern",
		"theme": "cave",
		"width": width,
		"height": height,
		"player_start": Vector2i(2, 15),
		"grid": grid,
		"enemies": [
			{"type": "walker", "pos": Vector2i(12, 16)},
			{"type": "walker", "pos": Vector2i(32, 16)},
			{"type": "walker", "pos": Vector2i(60, 16)},
			{"type": "walker", "pos": Vector2i(85, 16)},
			{"type": "jumper", "pos": Vector2i(45, 16)},
			{"type": "jumper", "pos": Vector2i(75, 16)},
		],
		"coins": [
			Vector2i(8, 16), Vector2i(20, 16), Vector2i(28, 11),
			Vector2i(29, 11), Vector2i(30, 11), Vector2i(42, 16),
			Vector2i(52, 16), Vector2i(60, 10), Vector2i(61, 10),
			Vector2i(72, 16), Vector2i(82, 16), Vector2i(90, 16),
		],
		"objects": [
			{"type": "checkpoint", "pos": Vector2i(50, 16)},
			{"type": "level_end", "pos": Vector2i(95, 16)},
		],
	}

# =============================================================================
# Level 3 - Sunset Bridge
# =============================================================================
static func _level_3() -> Dictionary:
	var width = 100
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground sections with large gaps (sky level - lots of open air)
	LevelBase.fill_ground(grid, 0, 12, ground_y, 3)
	LevelBase.fill_ground(grid, 18, 28, ground_y, 3)
	LevelBase.fill_ground(grid, 35, 42, ground_y, 3)
	LevelBase.fill_ground(grid, 48, 55, ground_y, 3)
	LevelBase.fill_ground(grid, 62, 70, ground_y, 3)
	LevelBase.fill_ground(grid, 80, 100, ground_y, 3)

	# Floating platforms bridging the gaps
	LevelBase.make_platform(grid, 13, 14, 3, 3)
	LevelBase.make_platform(grid, 29, 13, 4, 3)
	LevelBase.make_platform(grid, 43, 15, 3, 3)
	LevelBase.make_platform(grid, 56, 12, 4, 3)
	LevelBase.make_platform(grid, 71, 14, 3, 3)
	LevelBase.make_platform(grid, 75, 11, 3, 3)

	# Higher platforms for exploration
	LevelBase.make_platform(grid, 20, 10, 5, 3)
	LevelBase.make_platform(grid, 50, 8, 4, 3)
	LevelBase.make_platform(grid, 85, 12, 4, 3)

	return {
		"name": "Sunset Bridge",
		"theme": "sky",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"enemies": [
			{"type": "flyer", "pos": Vector2i(15, 10)},
			{"type": "flyer", "pos": Vector2i(45, 11)},
			{"type": "flyer", "pos": Vector2i(73, 9)},
			{"type": "walker", "pos": Vector2i(22, 16)},
			{"type": "walker", "pos": Vector2i(65, 16)},
		],
		"coins": [
			Vector2i(8, 16), Vector2i(13, 13), Vector2i(14, 13),
			Vector2i(20, 9), Vector2i(21, 9), Vector2i(22, 9),
			Vector2i(38, 16), Vector2i(43, 14), Vector2i(44, 14),
			Vector2i(50, 7), Vector2i(51, 7), Vector2i(56, 11),
			Vector2i(65, 16), Vector2i(85, 11), Vector2i(90, 16),
		],
		"objects": [
			{"type": "checkpoint", "pos": Vector2i(50, 16)},
			{"type": "level_end", "pos": Vector2i(95, 16)},
			{"type": "moving_platform", "pos": Vector2i(32, 16), "move_x": 3, "move_y": 0, "speed": 40.0},
			{"type": "moving_platform", "pos": Vector2i(58, 15), "move_x": 0, "move_y": -4, "speed": 35.0},
		],
	}

# =============================================================================
# Level 4 - Frozen Peaks
# =============================================================================
static func _level_4() -> Dictionary:
	var width = 100
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground with icy terrain
	LevelBase.fill_ground(grid, 0, width, ground_y, 3)

	# Pits
	LevelBase.make_pit(grid, 22, 3, ground_y, 3)
	LevelBase.make_pit(grid, 55, 4, ground_y, 3)
	LevelBase.make_pit(grid, 82, 3, ground_y, 3)

	# Elevated ice platforms (need springs to reach higher ones)
	LevelBase.make_platform(grid, 10, 13, 5, 3)
	LevelBase.make_platform(grid, 30, 11, 4, 3)
	LevelBase.make_platform(grid, 45, 14, 5, 3)
	LevelBase.make_platform(grid, 62, 10, 4, 3)
	LevelBase.make_platform(grid, 75, 13, 5, 3)

	# High platforms reachable by springs
	LevelBase.make_platform(grid, 18, 7, 4, 4)
	LevelBase.make_platform(grid, 68, 6, 5, 4)

	# Ice staircases
	LevelBase.make_staircase(grid, 88, ground_y - 1, 5, 1, 3)

	return {
		"name": "Frozen Peaks",
		"theme": "ice",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"ice_physics": true,
		"enemies": [
			{"type": "walker", "pos": Vector2i(14, 16)},
			{"type": "walker", "pos": Vector2i(40, 16)},
			{"type": "walker", "pos": Vector2i(78, 16)},
			{"type": "flyer", "pos": Vector2i(35, 8)},
			{"type": "flyer", "pos": Vector2i(70, 5)},
		],
		"coins": [
			Vector2i(8, 16), Vector2i(10, 12), Vector2i(11, 12),
			Vector2i(18, 6), Vector2i(19, 6), Vector2i(30, 10),
			Vector2i(45, 13), Vector2i(46, 13), Vector2i(62, 9),
			Vector2i(68, 5), Vector2i(69, 5), Vector2i(90, 14),
		],
		"objects": [
			{"type": "spring", "pos": Vector2i(17, 16)},
			{"type": "spring", "pos": Vector2i(66, 16)},
			{"type": "checkpoint", "pos": Vector2i(50, 16)},
			{"type": "level_end", "pos": Vector2i(95, 16)},
		],
	}

# =============================================================================
# Level 5 - Desert Ruins
# =============================================================================
static func _level_5() -> Dictionary:
	var width = 110
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground
	LevelBase.fill_ground(grid, 0, width, ground_y, 3)

	# Pits
	LevelBase.make_pit(grid, 35, 3, ground_y, 3)
	LevelBase.make_pit(grid, 70, 4, ground_y, 3)

	# Sandstone pillars / columns spread across wide open desert
	LevelBase.make_column(grid, 15, 10, 16, 3)
	LevelBase.make_column(grid, 16, 10, 16, 3)
	LevelBase.make_column(grid, 30, 9, 16, 3)
	LevelBase.make_column(grid, 31, 9, 16, 3)
	LevelBase.make_column(grid, 50, 11, 16, 3)
	LevelBase.make_column(grid, 51, 11, 16, 3)
	LevelBase.make_column(grid, 78, 10, 16, 3)
	LevelBase.make_column(grid, 79, 10, 16, 3)
	LevelBase.make_column(grid, 95, 9, 16, 3)
	LevelBase.make_column(grid, 96, 9, 16, 3)

	# Platforms atop pillars
	LevelBase.make_platform(grid, 14, 9, 4, 3)
	LevelBase.make_platform(grid, 29, 8, 4, 3)
	LevelBase.make_platform(grid, 49, 10, 4, 3)
	LevelBase.make_platform(grid, 77, 9, 4, 3)
	LevelBase.make_platform(grid, 94, 8, 4, 3)

	# Wide platforms in the middle area
	LevelBase.make_platform(grid, 40, 13, 6, 3)
	LevelBase.make_platform(grid, 85, 14, 5, 3)

	return {
		"name": "Desert Ruins",
		"theme": "desert",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"enemies": [
			{"type": "charger", "pos": Vector2i(20, 16)},
			{"type": "charger", "pos": Vector2i(55, 16)},
			{"type": "charger", "pos": Vector2i(88, 16)},
			{"type": "walker", "pos": Vector2i(42, 12)},
			{"type": "walker", "pos": Vector2i(82, 16)},
		],
		"coins": [
			Vector2i(10, 16), Vector2i(14, 8), Vector2i(15, 8),
			Vector2i(29, 7), Vector2i(30, 7), Vector2i(40, 12),
			Vector2i(41, 12), Vector2i(42, 12), Vector2i(49, 9),
			Vector2i(60, 16), Vector2i(77, 8), Vector2i(78, 8),
			Vector2i(85, 13), Vector2i(94, 7), Vector2i(100, 16),
		],
		"objects": [
			{"type": "spike", "pos": Vector2i(25, 16)},
			{"type": "spike", "pos": Vector2i(26, 16)},
			{"type": "spike", "pos": Vector2i(65, 16)},
			{"type": "spike", "pos": Vector2i(66, 16)},
			{"type": "checkpoint", "pos": Vector2i(55, 16)},
			{"type": "level_end", "pos": Vector2i(105, 16)},
		],
	}

# =============================================================================
# Level 6 - Haunted Forest
# =============================================================================
static func _level_6() -> Dictionary:
	var width = 110
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground
	LevelBase.fill_ground(grid, 0, width, ground_y, 3)

	# Pits
	LevelBase.make_pit(grid, 30, 3, ground_y, 3)
	LevelBase.make_pit(grid, 60, 3, ground_y, 3)
	LevelBase.make_pit(grid, 90, 3, ground_y, 3)

	# Dense multi-height platforms (forest canopy layers)
	# Low platforms
	LevelBase.make_platform(grid, 8, 14, 5, 3)
	LevelBase.make_platform(grid, 25, 14, 4, 3)
	LevelBase.make_platform(grid, 45, 14, 5, 3)
	LevelBase.make_platform(grid, 68, 14, 4, 3)
	LevelBase.make_platform(grid, 85, 14, 5, 3)

	# Mid platforms
	LevelBase.make_platform(grid, 14, 10, 5, 3)
	LevelBase.make_platform(grid, 35, 11, 4, 3)
	LevelBase.make_platform(grid, 52, 10, 5, 3)
	LevelBase.make_platform(grid, 74, 11, 4, 3)
	LevelBase.make_platform(grid, 95, 10, 5, 3)

	# High platforms
	LevelBase.make_platform(grid, 20, 7, 4, 3)
	LevelBase.make_platform(grid, 40, 6, 5, 3)
	LevelBase.make_platform(grid, 62, 7, 4, 3)
	LevelBase.make_platform(grid, 80, 6, 5, 3)

	# Tree trunk walls
	LevelBase.make_wall(grid, 18, 8, 9, 3)
	LevelBase.make_wall(grid, 48, 7, 10, 3)
	LevelBase.make_wall(grid, 78, 7, 10, 3)

	return {
		"name": "Haunted Forest",
		"theme": "forest",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"enemies": [
			{"type": "shooter", "pos": Vector2i(14, 9)},
			{"type": "shooter", "pos": Vector2i(52, 9)},
			{"type": "shooter", "pos": Vector2i(95, 9)},
			{"type": "walker", "pos": Vector2i(28, 16)},
			{"type": "walker", "pos": Vector2i(55, 16)},
			{"type": "walker", "pos": Vector2i(88, 16)},
		],
		"coins": [
			Vector2i(10, 13), Vector2i(20, 6), Vector2i(21, 6),
			Vector2i(35, 10), Vector2i(36, 10), Vector2i(40, 5),
			Vector2i(41, 5), Vector2i(62, 6), Vector2i(63, 6),
			Vector2i(74, 10), Vector2i(80, 5), Vector2i(81, 5),
		],
		"objects": [
			{"type": "spike", "pos": Vector2i(33, 16)},
			{"type": "spike", "pos": Vector2i(34, 16)},
			{"type": "spike", "pos": Vector2i(63, 16)},
			{"type": "spike", "pos": Vector2i(93, 16)},
			{"type": "checkpoint", "pos": Vector2i(55, 16)},
			{"type": "level_end", "pos": Vector2i(105, 16)},
		],
	}

# =============================================================================
# Level 7 - Lava Forge
# =============================================================================
static func _level_7() -> Dictionary:
	var width = 100
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Narrow ground sections separated by deadly lava pits
	LevelBase.fill_ground(grid, 0, 10, ground_y, 3)
	LevelBase.fill_ground(grid, 14, 22, ground_y, 3)
	LevelBase.fill_ground(grid, 26, 34, ground_y, 3)
	LevelBase.fill_ground(grid, 38, 48, ground_y, 3)
	LevelBase.fill_ground(grid, 53, 60, ground_y, 3)
	LevelBase.fill_ground(grid, 65, 72, ground_y, 3)
	LevelBase.fill_ground(grid, 77, 85, ground_y, 3)
	LevelBase.fill_ground(grid, 90, 100, ground_y, 3)

	# Platforms bridging some of the lava gaps
	LevelBase.make_platform(grid, 11, 15, 2, 3)
	LevelBase.make_platform(grid, 23, 14, 2, 3)
	LevelBase.make_platform(grid, 35, 15, 2, 3)
	LevelBase.make_platform(grid, 49, 14, 3, 3)
	LevelBase.make_platform(grid, 61, 15, 3, 3)
	LevelBase.make_platform(grid, 73, 14, 3, 3)
	LevelBase.make_platform(grid, 86, 15, 3, 3)

	# Mid platforms for alternative paths
	LevelBase.make_platform(grid, 16, 12, 4, 3)
	LevelBase.make_platform(grid, 42, 11, 4, 3)
	LevelBase.make_platform(grid, 67, 11, 4, 3)

	# Walls creating tight passages
	LevelBase.make_wall(grid, 20, 10, 7, 3)
	LevelBase.make_wall(grid, 46, 9, 8, 3)

	return {
		"name": "Lava Forge",
		"theme": "lava",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"enemies": [
			{"type": "shooter", "pos": Vector2i(16, 11)},
			{"type": "shooter", "pos": Vector2i(67, 10)},
			{"type": "walker", "pos": Vector2i(28, 16)},
			{"type": "walker", "pos": Vector2i(55, 16)},
			{"type": "walker", "pos": Vector2i(80, 16)},
			{"type": "flyer", "pos": Vector2i(50, 8)},
		],
		"coins": [
			Vector2i(6, 16), Vector2i(16, 11), Vector2i(17, 11),
			Vector2i(30, 16), Vector2i(42, 10), Vector2i(43, 10),
			Vector2i(57, 16), Vector2i(67, 10), Vector2i(68, 10),
			Vector2i(92, 16),
		],
		"objects": [
			{"type": "spike", "pos": Vector2i(18, 16)},
			{"type": "spike", "pos": Vector2i(19, 16)},
			{"type": "spike", "pos": Vector2i(44, 16)},
			{"type": "spike", "pos": Vector2i(45, 16)},
			{"type": "spike", "pos": Vector2i(69, 16)},
			{"type": "spike", "pos": Vector2i(70, 16)},
			{"type": "checkpoint", "pos": Vector2i(48, 16)},
			{"type": "level_end", "pos": Vector2i(95, 16)},
		],
	}

# =============================================================================
# Level 8 - Crystal Depths (vertical focus)
# =============================================================================
static func _level_8() -> Dictionary:
	var width = 80
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground
	LevelBase.fill_ground(grid, 0, width, ground_y, 3)

	# Pits
	LevelBase.make_pit(grid, 25, 3, ground_y, 3)
	LevelBase.make_pit(grid, 50, 3, ground_y, 3)

	# Many platforms at various heights for vertical climbing
	# Layer 1 - low
	LevelBase.make_platform(grid, 5, 15, 4, 3)
	LevelBase.make_platform(grid, 18, 14, 4, 3)
	LevelBase.make_platform(grid, 32, 15, 4, 3)
	LevelBase.make_platform(grid, 45, 14, 3, 3)
	LevelBase.make_platform(grid, 58, 15, 4, 3)
	LevelBase.make_platform(grid, 70, 14, 4, 3)

	# Layer 2 - mid
	LevelBase.make_platform(grid, 10, 11, 4, 3)
	LevelBase.make_platform(grid, 22, 10, 3, 3)
	LevelBase.make_platform(grid, 36, 11, 4, 3)
	LevelBase.make_platform(grid, 48, 10, 3, 3)
	LevelBase.make_platform(grid, 55, 11, 4, 3)
	LevelBase.make_platform(grid, 65, 10, 4, 3)

	# Layer 3 - high
	LevelBase.make_platform(grid, 7, 7, 4, 4)
	LevelBase.make_platform(grid, 15, 5, 3, 4)
	LevelBase.make_platform(grid, 28, 6, 4, 4)
	LevelBase.make_platform(grid, 40, 5, 3, 4)
	LevelBase.make_platform(grid, 52, 7, 4, 4)
	LevelBase.make_platform(grid, 62, 5, 4, 4)
	LevelBase.make_platform(grid, 72, 7, 3, 4)

	# Layer 4 - very high
	LevelBase.make_platform(grid, 12, 3, 3, 4)
	LevelBase.make_platform(grid, 35, 3, 4, 4)
	LevelBase.make_platform(grid, 58, 3, 3, 4)

	return {
		"name": "Crystal Depths",
		"theme": "crystal",
		"width": width,
		"height": height,
		"player_start": Vector2i(2, 15),
		"grid": grid,
		"enemies": [
			{"type": "flyer", "pos": Vector2i(20, 8)},
			{"type": "flyer", "pos": Vector2i(45, 6)},
			{"type": "flyer", "pos": Vector2i(65, 4)},
			{"type": "jumper", "pos": Vector2i(35, 16)},
			{"type": "jumper", "pos": Vector2i(60, 16)},
		],
		"coins": [
			Vector2i(7, 6), Vector2i(8, 6), Vector2i(12, 2),
			Vector2i(13, 2), Vector2i(15, 4), Vector2i(28, 5),
			Vector2i(29, 5), Vector2i(35, 2), Vector2i(36, 2),
			Vector2i(40, 4), Vector2i(52, 6), Vector2i(53, 6),
			Vector2i(58, 2), Vector2i(62, 4), Vector2i(63, 4),
		],
		"objects": [
			{"type": "spring", "pos": Vector2i(6, 16)},
			{"type": "spring", "pos": Vector2i(42, 16)},
			{"type": "checkpoint", "pos": Vector2i(40, 16)},
			{"type": "level_end", "pos": Vector2i(75, 16)},
		],
	}

# =============================================================================
# Level 9 - Sky Fortress
# =============================================================================
static func _level_9() -> Dictionary:
	var width = 110
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground with strategic gaps
	LevelBase.fill_ground(grid, 0, 18, ground_y, 3)
	LevelBase.fill_ground(grid, 22, 40, ground_y, 3)
	LevelBase.fill_ground(grid, 45, 65, ground_y, 3)
	LevelBase.fill_ground(grid, 70, 90, ground_y, 3)
	LevelBase.fill_ground(grid, 95, 110, ground_y, 3)

	# Multi-path section: lower path along ground, upper path via platforms
	# Upper path platforms
	LevelBase.make_platform(grid, 10, 10, 6, 3)
	LevelBase.make_platform(grid, 20, 8, 5, 3)
	LevelBase.make_platform(grid, 30, 10, 6, 3)
	LevelBase.make_platform(grid, 42, 7, 5, 4)
	LevelBase.make_platform(grid, 52, 9, 6, 3)
	LevelBase.make_platform(grid, 62, 7, 5, 4)
	LevelBase.make_platform(grid, 72, 10, 6, 3)
	LevelBase.make_platform(grid, 82, 8, 5, 3)
	LevelBase.make_platform(grid, 95, 10, 6, 3)

	# Mid-height connecting platforms
	LevelBase.make_platform(grid, 16, 13, 4, 3)
	LevelBase.make_platform(grid, 37, 13, 5, 3)
	LevelBase.make_platform(grid, 58, 13, 4, 3)
	LevelBase.make_platform(grid, 78, 13, 5, 3)

	# Castle walls
	LevelBase.make_wall(grid, 25, 5, 5, 3)
	LevelBase.make_wall(grid, 50, 5, 5, 3)
	LevelBase.make_wall(grid, 75, 5, 5, 3)

	# Staircases
	LevelBase.make_staircase(grid, 8, ground_y - 1, 4, 1, 3)
	LevelBase.make_staircase(grid, 100, ground_y - 1, 4, 1, 3)

	return {
		"name": "Sky Fortress",
		"theme": "castle",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"wind_force": 30.0,
		"enemies": [
			{"type": "walker", "pos": Vector2i(28, 16)},
			{"type": "walker", "pos": Vector2i(75, 16)},
			{"type": "flyer", "pos": Vector2i(35, 5)},
			{"type": "flyer", "pos": Vector2i(85, 5)},
			{"type": "jumper", "pos": Vector2i(50, 16)},
			{"type": "jumper", "pos": Vector2i(80, 16)},
			{"type": "shooter", "pos": Vector2i(20, 7)},
			{"type": "shooter", "pos": Vector2i(62, 6)},
			{"type": "charger", "pos": Vector2i(55, 16)},
			{"type": "charger", "pos": Vector2i(100, 16)},
		],
		"coins": [
			Vector2i(10, 9), Vector2i(11, 9), Vector2i(20, 7),
			Vector2i(21, 7), Vector2i(30, 9), Vector2i(42, 6),
			Vector2i(43, 6), Vector2i(52, 8), Vector2i(53, 8),
			Vector2i(62, 6), Vector2i(72, 9), Vector2i(73, 9),
			Vector2i(82, 7), Vector2i(83, 7), Vector2i(95, 9),
		],
		"objects": [
			{"type": "moving_platform", "pos": Vector2i(40, 14), "move_x": 5, "move_y": 0, "speed": 45.0},
			{"type": "checkpoint", "pos": Vector2i(55, 16)},
			{"type": "level_end", "pos": Vector2i(105, 16)},
		],
	}

# =============================================================================
# Level 10 - Dark Gauntlet (hardest non-boss level)
# =============================================================================
static func _level_10() -> Dictionary:
	var width = 120
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Ground with many pits
	LevelBase.fill_ground(grid, 0, 12, ground_y, 3)
	LevelBase.fill_ground(grid, 16, 28, ground_y, 3)
	LevelBase.fill_ground(grid, 32, 42, ground_y, 3)
	LevelBase.fill_ground(grid, 46, 56, ground_y, 3)
	LevelBase.fill_ground(grid, 60, 72, ground_y, 3)
	LevelBase.fill_ground(grid, 76, 88, ground_y, 3)
	LevelBase.fill_ground(grid, 92, 100, ground_y, 3)
	LevelBase.fill_ground(grid, 105, 120, ground_y, 3)

	# Platforms across gaps
	LevelBase.make_platform(grid, 13, 14, 2, 3)
	LevelBase.make_platform(grid, 29, 15, 2, 3)
	LevelBase.make_platform(grid, 43, 14, 2, 3)
	LevelBase.make_platform(grid, 57, 15, 2, 3)
	LevelBase.make_platform(grid, 73, 14, 2, 3)
	LevelBase.make_platform(grid, 89, 15, 2, 3)
	LevelBase.make_platform(grid, 101, 14, 3, 3)

	# Elevated platforms for alternate routes and coin collection
	LevelBase.make_platform(grid, 8, 12, 5, 3)
	LevelBase.make_platform(grid, 20, 10, 4, 3)
	LevelBase.make_platform(grid, 35, 11, 5, 3)
	LevelBase.make_platform(grid, 50, 9, 4, 4)
	LevelBase.make_platform(grid, 65, 11, 5, 3)
	LevelBase.make_platform(grid, 80, 10, 4, 3)
	LevelBase.make_platform(grid, 95, 12, 4, 3)
	LevelBase.make_platform(grid, 110, 10, 5, 3)

	# High reward platforms
	LevelBase.make_platform(grid, 25, 6, 3, 4)
	LevelBase.make_platform(grid, 55, 5, 4, 4)
	LevelBase.make_platform(grid, 85, 6, 3, 4)

	# Walls creating narrow gauntlet passages
	LevelBase.make_wall(grid, 18, 8, 9, 3)
	LevelBase.make_wall(grid, 48, 7, 10, 3)
	LevelBase.make_wall(grid, 78, 8, 9, 3)
	LevelBase.make_wall(grid, 108, 7, 10, 3)

	# Staircases
	LevelBase.make_staircase(grid, 38, ground_y - 1, 4, 1, 3)
	LevelBase.make_staircase(grid, 96, ground_y - 1, 3, -1, 3)

	return {
		"name": "Dark Gauntlet",
		"theme": "dark",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"enemies": [
			{"type": "walker", "pos": Vector2i(20, 16)},
			{"type": "walker", "pos": Vector2i(52, 16)},
			{"type": "walker", "pos": Vector2i(82, 16)},
			{"type": "shooter", "pos": Vector2i(35, 10)},
			{"type": "shooter", "pos": Vector2i(95, 11)},
			{"type": "charger", "pos": Vector2i(40, 16)},
			{"type": "charger", "pos": Vector2i(70, 16)},
			{"type": "flyer", "pos": Vector2i(30, 5)},
			{"type": "flyer", "pos": Vector2i(90, 4)},
		],
		"coins": [
			Vector2i(8, 11), Vector2i(9, 11), Vector2i(25, 5),
			Vector2i(26, 5), Vector2i(35, 10), Vector2i(36, 10),
			Vector2i(50, 8), Vector2i(51, 8), Vector2i(55, 4),
			Vector2i(65, 10), Vector2i(85, 5), Vector2i(110, 9),
		],
		"objects": [
			{"type": "spike", "pos": Vector2i(22, 16)},
			{"type": "spike", "pos": Vector2i(23, 16)},
			{"type": "spike", "pos": Vector2i(54, 16)},
			{"type": "spike", "pos": Vector2i(55, 16)},
			{"type": "spike", "pos": Vector2i(84, 16)},
			{"type": "spike", "pos": Vector2i(85, 16)},
			{"type": "spike", "pos": Vector2i(112, 16)},
			{"type": "spring", "pos": Vector2i(10, 16)},
			{"type": "spring", "pos": Vector2i(62, 16)},
			{"type": "checkpoint", "pos": Vector2i(60, 16)},
			{"type": "level_end", "pos": Vector2i(115, 16)},
		],
	}

# =============================================================================
# Level 11 - Boss Arena
# =============================================================================
static func _level_11() -> Dictionary:
	var width = 32
	var height = 20
	var ground_y = 17
	var grid = LevelBase.create_empty_grid(width, height)

	# Flat arena floor
	LevelBase.fill_ground(grid, 0, width, ground_y, 3)

	# Walls on the left and right edges to enclose the arena
	LevelBase.make_wall(grid, 0, 0, 17, 3)
	LevelBase.make_wall(grid, 31, 0, 17, 3)

	# Raised platforms on the sides at y=12 for tactical positioning
	LevelBase.make_platform(grid, 2, 12, 6, 3)
	LevelBase.make_platform(grid, 24, 12, 6, 3)

	# A small center platform above the boss
	LevelBase.make_platform(grid, 13, 9, 6, 4)

	# Columns supporting side platforms
	LevelBase.make_wall(grid, 2, 13, 4, 3)
	LevelBase.make_wall(grid, 7, 13, 4, 3)
	LevelBase.make_wall(grid, 24, 13, 4, 3)
	LevelBase.make_wall(grid, 29, 13, 4, 3)

	return {
		"name": "Boss Arena",
		"theme": "boss",
		"width": width,
		"height": height,
		"player_start": Vector2i(3, 15),
		"grid": grid,
		"has_boss": true,
		"boss_pos": Vector2i(16, 15),
		"enemies": [],
		"coins": [
			Vector2i(3, 11), Vector2i(15, 8), Vector2i(16, 8),
			Vector2i(28, 11),
		],
		"objects": [],
	}
