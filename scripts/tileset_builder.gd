extends Node

const AssetGenerator = preload("res://scripts/asset_generator.gd")

static func build_tileset(theme_palette: Dictionary) -> TileSet:
	var tileset = TileSet.new()
	tileset.tile_size = Vector2i(16, 16)

	# Build atlas image from tile data
	var ground_top = AssetGenerator.get_ground_top(theme_palette)
	var ground_fill = AssetGenerator.get_ground_fill(theme_palette)
	var brick = AssetGenerator.get_brick_tile()
	var special = AssetGenerator.get_special_tile()

	var tile_list = [ground_top, ground_fill, brick, special]
	var atlas_tex = AssetGenerator.create_atlas_texture(tile_list, theme_palette)

	# Create atlas source
	var atlas_source = TileSetAtlasSource.new()
	atlas_source.texture = atlas_tex
	atlas_source.texture_region_size = Vector2i(16, 16)

	# Create tiles in atlas
	for i in range(tile_list.size()):
		atlas_source.create_tile(Vector2i(i, 0))

	# Add source to tileset
	var source_id = tileset.add_source(atlas_source)

	# Add physics layer (layer 0) for solid collision
	tileset.add_physics_layer()
	tileset.set_physics_layer_collision_layer(0, 1)  # world geometry layer
	tileset.set_physics_layer_collision_mask(0, 0)

	# Set collision polygons for all solid tiles
	for i in range(tile_list.size()):
		var tile_data = atlas_source.get_tile_data(Vector2i(i, 0), 0)
		if tile_data:
			# Full tile collision polygon
			var polygon = PackedVector2Array([
				Vector2(0, 0),
				Vector2(16, 0),
				Vector2(16, 16),
				Vector2(0, 16)
			])
			tile_data.add_collision_polygon(0)
			tile_data.set_collision_polygon_points(0, 0, polygon)

	return tileset

# Tile ID mapping:
# 0 = air (no tile)
# 1 = ground_top -> atlas (0, 0)
# 2 = ground_fill -> atlas (1, 0)
# 3 = brick -> atlas (2, 0)
# 4 = special -> atlas (3, 0)

static func tile_id_to_atlas(tile_id: int) -> Vector2i:
	match tile_id:
		1: return Vector2i(0, 0)  # ground_top
		2: return Vector2i(1, 0)  # ground_fill
		3: return Vector2i(2, 0)  # brick
		4: return Vector2i(3, 0)  # special
		_: return Vector2i(-1, -1)  # invalid
