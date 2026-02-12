extends Control

signal restart_pressed()

var score_label: Label
var blink_timer: float = 0.0
var press_label: Label

func setup():
	_build_ui()

func _build_ui():
	var bg = ColorRect.new()
	bg.color = Color(0.1, 0.02, 0.02, 0.9)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var title = Label.new()
	title.text = "GAME OVER"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 36)
	title.add_theme_color_override("font_color", Color(0.9, 0.15, 0.15))
	title.position = Vector2(180, 100)
	title.size = Vector2(280, 50)
	add_child(title)

	score_label = Label.new()
	score_label.text = "Final Score: 0"
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score_label.add_theme_font_size_override("font_size", 18)
	score_label.add_theme_color_override("font_color", Color.WHITE)
	score_label.position = Vector2(200, 170)
	score_label.size = Vector2(240, 30)
	add_child(score_label)

	press_label = Label.new()
	press_label.text = "Press ENTER to Restart"
	press_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	press_label.add_theme_font_size_override("font_size", 16)
	press_label.add_theme_color_override("font_color", Color.WHITE)
	press_label.position = Vector2(190, 240)
	press_label.size = Vector2(260, 30)
	add_child(press_label)

func show_screen(final_score: int):
	score_label.text = "Final Score: " + str(final_score)
	blink_timer = 0.0

func _process(delta: float):
	if not visible:
		return
	blink_timer += delta
	if press_label:
		press_label.visible = fmod(blink_timer, 1.0) < 0.7

func _input(event: InputEvent):
	if not visible:
		return
	if event.is_action_pressed("confirm"):
		restart_pressed.emit()
