extends Node

# Each theme defines colors for tiles: 1=surface, 2=fill, 3=dark fill, 4=brick, 5=mortar, 6=special highlight
# Plus background_color for the level

static func get_theme(theme_name: String) -> Dictionary:
	match theme_name:
		"grassland":
			return {
				"tile_palette": {
					1: Color(0.2, 0.7, 0.15),    # green grass
					2: Color(0.55, 0.35, 0.15),   # brown dirt
					3: Color(0.4, 0.25, 0.1),     # dark dirt
					4: Color(0.6, 0.4, 0.2),      # brick
					5: Color(0.4, 0.3, 0.15),     # mortar
					6: Color(1.0, 0.85, 0.0),     # gold highlight
				},
				"background_color": Color(0.4, 0.7, 1.0),
			}
		"cave":
			return {
				"tile_palette": {
					1: Color(0.45, 0.45, 0.5),    # gray stone top
					2: Color(0.35, 0.35, 0.4),    # stone
					3: Color(0.25, 0.25, 0.3),    # dark stone
					4: Color(0.4, 0.4, 0.45),     # brick
					5: Color(0.25, 0.25, 0.3),    # mortar
					6: Color(0.3, 0.6, 0.8),      # crystal blue
				},
				"background_color": Color(0.1, 0.1, 0.15),
			}
		"sky":
			return {
				"tile_palette": {
					1: Color(0.6, 0.4, 0.2),      # wood plank top
					2: Color(0.5, 0.3, 0.15),     # wood
					3: Color(0.35, 0.2, 0.1),     # dark wood
					4: Color(0.55, 0.35, 0.18),   # brick
					5: Color(0.35, 0.2, 0.1),     # mortar
					6: Color(1.0, 0.6, 0.2),      # orange sunset
				},
				"background_color": Color(0.95, 0.55, 0.25),
			}
		"ice":
			return {
				"tile_palette": {
					1: Color(0.85, 0.92, 1.0),    # ice surface
					2: Color(0.7, 0.8, 0.95),     # ice
					3: Color(0.55, 0.65, 0.85),   # dark ice
					4: Color(0.75, 0.85, 0.95),   # ice brick
					5: Color(0.5, 0.6, 0.8),      # mortar
					6: Color(0.6, 0.85, 1.0),     # highlight
				},
				"background_color": Color(0.75, 0.85, 1.0),
			}
		"desert":
			return {
				"tile_palette": {
					1: Color(0.9, 0.75, 0.4),     # sand top
					2: Color(0.8, 0.65, 0.3),     # sand
					3: Color(0.65, 0.5, 0.25),    # dark sand
					4: Color(0.85, 0.7, 0.35),    # sandstone
					5: Color(0.6, 0.45, 0.2),     # mortar
					6: Color(0.95, 0.85, 0.5),    # highlight
				},
				"background_color": Color(0.95, 0.7, 0.3),
			}
		"forest":
			return {
				"tile_palette": {
					1: Color(0.15, 0.4, 0.15),    # dark moss
					2: Color(0.3, 0.2, 0.1),      # dark wood
					3: Color(0.2, 0.12, 0.06),    # very dark
					4: Color(0.35, 0.25, 0.12),   # bark
					5: Color(0.2, 0.12, 0.06),    # mortar
					6: Color(0.5, 0.2, 0.6),      # purple glow
				},
				"background_color": Color(0.08, 0.12, 0.08),
			}
		"lava":
			return {
				"tile_palette": {
					1: Color(0.35, 0.2, 0.2),     # dark red stone
					2: Color(0.25, 0.15, 0.15),   # dark stone
					3: Color(0.15, 0.08, 0.08),   # very dark
					4: Color(0.3, 0.18, 0.18),    # brick
					5: Color(0.15, 0.08, 0.08),   # mortar
					6: Color(1.0, 0.5, 0.0),      # lava glow
				},
				"background_color": Color(0.15, 0.05, 0.02),
			}
		"crystal":
			return {
				"tile_palette": {
					1: Color(0.5, 0.2, 0.6),      # purple crystal
					2: Color(0.3, 0.15, 0.4),     # dark purple
					3: Color(0.2, 0.08, 0.25),    # very dark
					4: Color(0.4, 0.18, 0.5),     # brick
					5: Color(0.2, 0.08, 0.25),    # mortar
					6: Color(0.3, 0.8, 0.9),      # cyan glow
				},
				"background_color": Color(0.05, 0.02, 0.1),
			}
		"castle":
			return {
				"tile_palette": {
					1: Color(0.6, 0.6, 0.65),     # light stone
					2: Color(0.45, 0.45, 0.5),    # stone
					3: Color(0.3, 0.3, 0.35),     # dark stone
					4: Color(0.55, 0.55, 0.6),    # brick
					5: Color(0.3, 0.3, 0.35),     # mortar
					6: Color(0.9, 0.9, 1.0),      # white cloud
				},
				"background_color": Color(0.4, 0.65, 1.0),
			}
		"dark":
			return {
				"tile_palette": {
					1: Color(0.25, 0.1, 0.3),     # dark purple
					2: Color(0.15, 0.05, 0.2),    # darker
					3: Color(0.08, 0.02, 0.12),   # darkest
					4: Color(0.2, 0.08, 0.25),    # brick
					5: Color(0.08, 0.02, 0.12),   # mortar
					6: Color(0.8, 0.1, 0.1),      # red glow
				},
				"background_color": Color(0.03, 0.01, 0.05),
			}
		"boss":
			return {
				"tile_palette": {
					1: Color(0.3, 0.1, 0.1),      # dark red
					2: Color(0.2, 0.08, 0.08),    # darker
					3: Color(0.12, 0.04, 0.04),   # darkest
					4: Color(0.25, 0.08, 0.08),   # brick
					5: Color(0.12, 0.04, 0.04),   # mortar
					6: Color(1.0, 0.3, 0.0),      # fire glow
				},
				"background_color": Color(0.08, 0.02, 0.02),
			}
		_:
			return get_theme("grassland")
