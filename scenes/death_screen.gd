extends Panel
class_name DeathScreen
@export var text: Label
@export var buttons: HBoxContainer
@export var salir_button: Button

func _ready() -> void:
	text.self_modulate.a = 0
	buttons.modulate.a = 0  # modulate (not self_modulate) so the child buttons fade too
	salir_button.gui_input.connect(salir)
	
func salir(event) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT and not event.pressed:
			get_tree().quit()

func appear() -> void:
# Wait one frame so the VBoxContainer has placed its children
	# before we read their positions.
	await get_tree().process_frame


	var origin = text.position.y
	text.position.y = origin + 70
	var appear_tween = create_tween()
	appear_tween.tween_property(text, "self_modulate:a", 1, 0.5)
	appear_tween.parallel().tween_property(text, "position:y", origin, 0.5)

	var origin_buttons = buttons.position.y
	buttons.position.y = origin_buttons + 20
	appear_tween.tween_property(buttons, "modulate:a", 1, 0.5)
	appear_tween.parallel().tween_property(buttons, "position:y", origin_buttons, 0.5)

	await appear_tween.finished

	# Floating: move the buttons up and down around their resting spot, forever.
	var float_distance := 6.0
	var float_time := 1.2
	var floating_tween = create_tween().set_loops()
	floating_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	floating_tween.tween_property(buttons, "position:y", origin_buttons - float_distance, float_time)
	floating_tween.tween_property(buttons, "position:y", origin_buttons + float_distance, float_time * 2)
	floating_tween.tween_property(buttons, "position:y", origin_buttons, float_time)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
