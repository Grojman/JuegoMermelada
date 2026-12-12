extends CanvasLayer

@export var text: RichTextLabel
@export var chars_per_second: float = 30.0
@export var image: TextureRect

var lines: Array[String] = [
	"Arise, machine",
	"Humanity's greatest sin",
	"You have come here to destroy the kind that shares the very flesh you own",
	"The very little we've manage to rip them off",
	"Unholy creatures of unholy nature. Their bodies bound to no limitations",
	"But so does yours",
	"Come forth, machine. Bring yourself to the verge of destruction and find strength in there"
]

var i: int = 0
var a_tween: Tween

func _ready() -> void:
	text.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_load_next_line()

var t: Tween

func _load_next_line() -> void:
	if i >= lines.size():
		get_tree().change_scene_to_file("res://scenes/test.tscn")
		return
	
	if i == 1:
		t = create_tween()
		t.tween_property(image, "position:y", image.position.y - 150, 1.5)
		await t.finished

	var line := lines[i]
	text.text = line
	text.visible_ratio = 0.0

	if a_tween:
		a_tween.kill()
	a_tween = create_tween()
	a_tween.tween_property(text, "visible_ratio", 1.0, line.length() / chars_per_second)
	i += 1

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE:
		if a_tween and a_tween.is_running():
			# First press: finish the current line instantly
			a_tween.kill()
			text.visible_ratio = 1.0
		else:
			if t == null or not t.is_running():
				_load_next_line()
