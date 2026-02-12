extends Node

const TilesetBuilder = preload("res://scripts/tileset_builder.gd")

static func build_tilemap_layer(grid: Array, tileset: TileSet) -> TileMapLayer:
	var layer = TileMapLayer.new()
	layer.name = "TileMapLayer"
	layer.tile_set = tileset

	for y in range(grid.size()):
		var row = grid[y]
		for x in range(row.size()):
			var tile_id = row[x]
			if tile_id > 0:
				var atlas_coords = TilesetBuilder.tile_id_to_atlas(tile_id)
				if atlas_coords != Vector2i(-1, -1):
					layer.set_cell(Vector2i(x, y), 0, atlas_coords)

	return layer

# ===== Level Grid Helper Functions =====

static func create_empty_grid(width: int, height: int) -> Array:
	var grid = []
	for y in range(height):
		var row = []
		for x in range(width):
			row.append(0)
		grid.append(row)
	return grid

static func fill_ground(grid: Array, start_x: int, end_x: int, ground_y: int, depth: int = 4):
	var height = grid.size()
	for x in range(max(0, start_x), min(end_x, grid[0].size())):
		if ground_y >= 0 and ground_y < height:
			grid[ground_y][x] = 1  # ground_top
		for y in range(ground_y + 1, min(ground_y + depth, height)):
			grid[y][x] = 2  # ground_fill

static func make_pit(grid: Array, start_x: int, width: int, ground_y: int, depth: int = 4):
	var height = grid.size()
	for x in range(max(0, start_x), min(start_x + width, grid[0].size())):
		for y in range(max(0, ground_y), min(ground_y + depth, height)):
			grid[y][x] = 0

static func make_platform(grid: Array, x: int, y: int, width: int, tile: int = 3):
	if y < 0 or y >= grid.size():
		return
	for i in range(width):
		var px = x + i
		if px >= 0 and px < grid[y].size():
			grid[y][px] = tile

static func make_column(grid: Array, x: int, top_y: int, bottom_y: int, tile: int = 3):
	for y in range(max(0, top_y), min(bottom_y + 1, grid.size())):
		if x >= 0 and x < grid[y].size():
			grid[y][x] = tile

static func make_staircase(grid: Array, start_x: int, ground_y: int, steps: int, direction: int = 1, tile: int = 3):
	# direction: 1 = ascending right, -1 = ascending left
	for step in range(steps):
		var x = start_x + step * direction
		for y_off in range(step + 1):
			var y = ground_y - y_off
			if y >= 0 and y < grid.size() and x >= 0 and x < grid[0].size():
				grid[y][x] = tile if y_off > 0 else 1

static func make_wall(grid: Array, x: int, top_y: int, height: int, tile: int = 3):
	for y in range(top_y, min(top_y + height, grid.size())):
		if y >= 0 and x >= 0 and x < grid[0].size():
			grid[y][x] = tile
