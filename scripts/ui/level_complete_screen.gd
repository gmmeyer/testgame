extends Control

signal continue_pressed()

var level_label: Label
var score_label: Label
var press_label: Label
var blink_timer: float = 0.0
var auto_timer: float = 0.0

func setup():
	_build_ui()

func _build_ui():
	var bg = ColorRect.new()
	bg.color = Color(0.0, 0.1, 0.2, 0.85)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	level_label = Label.new()
	level_label.text = "LEVEL COMPLETE!"
	level_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	level_label.add_theme_font_size_override("font_size", 28)
	level_label.add_theme_color_override("font_color", Color(0.2, 1.0, 0.2))
	level_label.position = Vector2(160, 110)
	level_label.size = Vector2(320, 40)
	add_child(level_label)

	score_label = Label.new()
	score_label.text = "Score: 0"
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score_label.add_theme_font_size_override("font_size", 18)
	score_label.add_theme_color_override("font_color", Color.WHITE)
	score_label.position = Vector2(220, 170)
	score_label.size = Vector2(200, 30)
	add_child(score_label)

	press_label = Label.new()
	press_label.text = "Press ENTER to Continue"
	press_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	press_label.add_theme_font_size_override("font_size", 14)
	press_label.add_theme_color_override("font_color", Color(0.7, 0.7, 0.8))
	press_label.position = Vector2(190, 230)
	press_label.size = Vector2(260, 25)
	add_child(press_label)

func show_screen(level_num: int, score: int):
	level_label.text = "LEVEL " + str(level_num) + " COMPLETE!"
	score_label.text = "Score: " + str(score)
	blink_timer = 0.0
	auto_timer = 0.0

func _process(delta: float):
	if not visible:
		return
	blink_timer += delta
	auto_timer += delta
	if press_label:
		press_label.visible = fmod(blink_timer, 1.0) < 0.7
	# Auto-advance after 4 seconds
	if auto_timer >= 4.0:
		continue_pressed.emit()
		auto_timer = -999  # prevent re-emit

func _input(event: InputEvent):
	if not visible:
		return
	if event.is_action_pressed("confirm"):
		continue_pressed.emit()
