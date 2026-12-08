
extends Control
class_name FloatingNumbers


@export var vida: Vida
@export var duration: float = 1.0
@export var size_value_ratio: float = 1.5
@export var height_mov: float = 20.0
@export var wave_amplitude: float = 10.0
@export var wave_frequency: float = 2.0

func _ready():
	vida.dañoRecibido.connect(crear_numero)

func crear_numero(valor: float) -> void:
	var numero: Label = _fabricar_numero(valor)

	add_child(numero)

	var initial_position = numero.position

	var floating_tween = create_tween()

	floating_tween.tween_method(
		func(progress: float):
			update_effect(numero, initial_position, progress),
		0.0,
		1.0,
		duration
	)

	floating_tween.tween_callback(numero.queue_free)


func update_effect(numero: Label, initial_position: Vector2, progress: float) -> void:
	numero.position.y = initial_position.y - height_mov * progress

	numero.position.x = initial_position.x + sin(
		progress * wave_frequency * TAU
	) * wave_amplitude

	numero.modulate.a = 1.0 - progress


func _fabricar_numero(valor: float) -> Label:
	var numero: Label = Label.new()

	numero.text = str(valor)
	numero.add_theme_font_size_override("font_size", int(valor * size_value_ratio))

	return numero
