extends Node

static func setup():
	var actions = {
		"move_left": [KEY_LEFT, KEY_A],
		"move_right": [KEY_RIGHT, KEY_D],
		"jump": [KEY_SPACE, KEY_UP, KEY_W],
		"pause": [KEY_ESCAPE],
		"confirm": [KEY_ENTER, KEY_SPACE],
	}
	for action_name in actions:
		if not InputMap.has_action(action_name):
			InputMap.add_action(action_name)
		for key in actions[action_name]:
			var ev = InputEventKey.new()
			ev.keycode = key
			var already_has = false
			for existing in InputMap.action_get_events(action_name):
				if existing is InputEventKey and existing.keycode == key:
					already_has = true
					break
			if not already_has:
				InputMap.action_add_event(action_name, ev)
