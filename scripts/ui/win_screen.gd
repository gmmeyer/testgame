extends Control

signal restart_pressed()

var score_label: Label
var coins_label: Label
var press_label: Label
var blink_timer: float = 0.0

func setup():
	_build_ui()

func _build_ui():
	var bg = ColorRect.new()
	bg.color = Color(0.02, 0.02, 0.08, 0.95)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var title = Label.new()
	title.text = "CONGRATULATIONS!"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color(1.0, 0.85, 0.0))
	title.position = Vector2(140, 60)
	title.size = Vector2(360, 40)
	add_child(title)

	var sub = Label.new()
	sub.text = "You defeated the boss!"
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.add_theme_font_size_override("font_size", 16)
	sub.add_theme_color_override("font_color", Color(0.8, 0.8, 0.9))
	sub.position = Vector2(200, 110)
	sub.size = Vector2(240, 25)
	add_child(sub)

	score_label = Label.new()
	score_label.text = "Final Score: 0"
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score_label.add_theme_font_size_override("font_size", 20)
	score_label.add_theme_color_override("font_color", Color.WHITE)
	score_label.position = Vector2(200, 160)
	score_label.size = Vector2(240, 30)
	add_child(score_label)

	coins_label = Label.new()
	coins_label.text = "Coins Collected: 0"
	coins_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	coins_label.add_theme_font_size_override("font_size", 16)
	coins_label.add_theme_color_override("font_color", Color(1.0, 0.85, 0.0))
	coins_label.position = Vector2(210, 200)
	coins_label.size = Vector2(220, 25)
	add_child(coins_label)

	press_label = Label.new()
	press_label.text = "Press ENTER to Return to Title"
	press_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	press_label.add_theme_font_size_override("font_size", 14)
	press_label.add_theme_color_override("font_color", Color(0.7, 0.7, 0.8))
	press_label.position = Vector2(170, 270)
	press_label.size = Vector2(300, 25)
	add_child(press_label)

func show_screen(final_score: int, total_coins: int):
	score_label.text = "Final Score: " + str(final_score)
	coins_label.text = "Coins Collected: " + str(total_coins)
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
